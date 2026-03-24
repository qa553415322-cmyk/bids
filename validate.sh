#!/bin/bash
# =============================================================================
# validate.sh  --  Pre-flight checks before running the pipeline
# Usage: bash validate.sh
# =============================================================================

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "${SCRIPT_DIR}/config.sh"

ERRORS=0
WARNINGS=0

check_fail() { echo "  [FAIL] $1"; ERRORS=$((ERRORS+1)); }
check_warn() { echo "  [WARN] $1"; WARNINGS=$((WARNINGS+1)); }
check_ok()   { echo "  [ OK ] $1"; }

echo "=== Validating pipeline configuration ==="
echo ""

# 1. USER_TAG
echo "-- Identity --"
if [[ "${USER_TAG}" == "CHANGEME" || -z "${USER_TAG}" ]]; then
    check_fail "USER_TAG is not set in config.sh"
else
    check_ok "USER_TAG=${USER_TAG}"
fi

# 2. DATA
echo ""
echo "-- Pipeline root (DATA) --"
if [[ "${DATA}" == *"CHANGEME"* ]]; then
    check_fail "DATA is not set in config.sh"
elif [[ ! -f "${DATA}/config.sh" ]]; then
    check_fail "DATA does not point to pipeline root (no config.sh found): ${DATA}"
else
    check_ok "DATA=${DATA}"
fi

# 3. FreeSurfer license
echo ""
echo "-- FreeSurfer license --"
if [[ "${FS_LICENSE}" == *"CHANGEME"* ]]; then
    check_fail "FS_LICENSE is not set in config.sh"
elif [[ ! -f "${FS_LICENSE}" ]]; then
    check_fail "FS_LICENSE file not found: ${FS_LICENSE}"
else
    check_ok "FS_LICENSE=${FS_LICENSE}"
fi

# 4. Container images
echo ""
echo "-- Container images --"
for var in FMRIPREP_IMG XCP_D_IMG QSIPREP_IMG QSIRECON_IMG; do
    path="${!var}"
    if [[ ! -f "${path}" ]]; then
        check_fail "${var} not found: ${path}  (run: bash install.sh)"
    else
        size=$(du -sh "${path}" | cut -f1)
        check_ok "${var} (${size}): ${path}"
    fi
done

# 5. Atlas files
echo ""
echo "-- Atlas files --"
if [[ ! -f "${ATLAS_ROOT}/dataset_description.json" ]]; then
    check_fail "ATLAS_ROOT missing dataset_description.json: ${ATLAS_ROOT}"
else
    check_ok "ATLAS_ROOT=${ATLAS_ROOT}"
fi

# 6. Temporary directories
echo ""
echo "-- Temporary directories --"
for var in APPTAINER_TMPDIR APPTAINER_CACHEDIR MRTRIX_TMPFILE_DIR; do
    path="${!var}"
    if [[ "${path}" == *"CHANGEME"* ]]; then
        check_fail "${var} is not set in config.sh"
    elif [[ ! -d "${path}" ]]; then
        check_warn "${var} does not exist yet: ${path}  (run: mkdir -p ${path})"
    else
        check_ok "${var}=${path}"
    fi
done

# 7. Required tools
echo ""
echo "-- Required tools --"
for tool in apptainer sbatch; do
    if command -v "${tool}" &>/dev/null; then
        check_ok "${tool}: $(command -v ${tool})"
    else
        check_fail "${tool} not found in PATH"
    fi
done

if command -v "${PYTHON3}" &>/dev/null || [[ -x "${PYTHON3}" ]]; then
    check_ok "PYTHON3=${PYTHON3}"
else
    check_fail "PYTHON3 not executable: ${PYTHON3}"
fi

# 8. Summary
echo ""
echo "======================================="
if [[ ${ERRORS} -eq 0 && ${WARNINGS} -eq 0 ]]; then
    echo "All checks passed. Pipeline is ready."
    echo "Run: bash proc.sh <bids_dir> <process_dir> <sc_fc_dir>"
elif [[ ${ERRORS} -eq 0 ]]; then
    echo "No errors. ${WARNINGS} warning(s). Pipeline may proceed."
    echo "Run: bash proc.sh <bids_dir> <process_dir> <sc_fc_dir>"
else
    echo "FAILED: ${ERRORS} error(s), ${WARNINGS} warning(s). Fix config.sh before running."
    exit 1
fi

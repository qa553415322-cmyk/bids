#!/bin/bash
# run_qsiprep.sh <subject> <output_path> <work_path> <bids_tmp_dir> <freesurfer_path>
set -euo pipefail
set -x

source "$(dirname "$0")/config.sh"

subject="$1"
output_path="$2"
mid_path="$3"
destt="$4"
freesurfer_path="$5"

mkdir -p "${destt}" "${mid_path}"

BIDS_DIR="${destt}/tmp-${subject}"
QSIPREP_DERIV="${output_path}/qsiprep"
mkdir -p "${QSIPREP_DERIV}"

# Link FreeSurfer outputs into BIDS derivatives
FS_SRC_SUB="${freesurfer_path}/sub-${subject}"
FS_DST_ROOT="${BIDS_DIR}/derivatives/freesurfer"
FS_DST_SUB="${FS_DST_ROOT}/sub-${subject}"

if [[ ! -d "$FS_SRC_SUB" ]]; then
  echo "[ERROR] FreeSurfer subject folder not found: $FS_SRC_SUB"
  exit 4
fi
mkdir -p "$FS_DST_ROOT"
ln -sfn "$FS_SRC_SUB" "$FS_DST_SUB"

echo "[INFO] subject=${subject}"
echo "[INFO] BIDS_DIR=${BIDS_DIR}"
echo "[INFO] QSIPREP_DERIV=${QSIPREP_DERIV}"

apptainer run --cleanenv ${APPTAINER_BINDS} \
  "${QSIPREP_IMG}" \
  "${BIDS_DIR}" "${QSIPREP_DERIV}" participant \
  --participant-label "${subject}" \
  --fs-license-file ${FS_LICENSE} \
  -w "${mid_path}/qsiprep_${subject}" \
  --output-resolution 1.2 \
  -vv \
  --skip-bids-validation \
  --nprocs 8 \
  --omp-nthreads 4

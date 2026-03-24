#!/bin/bash
# =============================================================================
# install.sh  --  Download container images for the neuroimaging pipeline
#
# Usage: bash install.sh
# Run this once from the pipeline root directory.
#
# Container sizes (approximate):
#   fmriprep  ~2.9 GB   (nipreps/fmriprep:23.2.3)
#   xcp_d     ~5.4 GB   (pennlinc/xcp_d:0.10.6)
#   qsiprep   ~8.2 GB   (pennlinc/qsiprep:latest)
#   qsirecon  ~7.6 GB   (pennlinc/qsirecon:latest)
#   Total     ~24 GB
#
# To use a specific version, edit the docker:// tags below.
# Check available tags at:
#   https://hub.docker.com/r/nipreps/fmriprep/tags
#   https://hub.docker.com/r/pennlinc/xcp_d/tags
#   https://hub.docker.com/r/pennlinc/qsiprep/tags
#   https://hub.docker.com/r/pennlinc/qsirecon/tags
# =============================================================================

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONTAINERS_DIR="${SCRIPT_DIR}/containers"
mkdir -p "${CONTAINERS_DIR}"

echo "==> Downloading container images to: ${CONTAINERS_DIR}"
echo "    This may take a long time on first run (~24 GB total)."
echo "    Safe to re-run — existing images are skipped."
echo ""

# fmriprep
if [[ -f "${CONTAINERS_DIR}/fmriprep.sif" ]]; then
    echo "[SKIP] fmriprep.sif already exists ($(du -sh "${CONTAINERS_DIR}/fmriprep.sif" | cut -f1))"
else
    echo "[PULL] fmriprep 23.2.3 (~2.9 GB)..."
    apptainer pull "${CONTAINERS_DIR}/fmriprep.sif" docker://nipreps/fmriprep:23.2.3
    echo "[DONE] fmriprep.sif"
fi

# xcp_d
if [[ -f "${CONTAINERS_DIR}/xcp_d.sif" ]]; then
    echo "[SKIP] xcp_d.sif already exists ($(du -sh "${CONTAINERS_DIR}/xcp_d.sif" | cut -f1))"
else
    echo "[PULL] xcp_d 0.10.6 (~5.4 GB)..."
    apptainer pull "${CONTAINERS_DIR}/xcp_d.sif" docker://pennlinc/xcp_d:0.10.6
    echo "[DONE] xcp_d.sif"
fi

# qsiprep
if [[ -f "${CONTAINERS_DIR}/qsiprep.sif" ]]; then
    echo "[SKIP] qsiprep.sif already exists ($(du -sh "${CONTAINERS_DIR}/qsiprep.sif" | cut -f1))"
else
    echo "[PULL] qsiprep latest (~8.2 GB)..."
    apptainer pull "${CONTAINERS_DIR}/qsiprep.sif" docker://pennlinc/qsiprep:latest
    echo "[DONE] qsiprep.sif"
fi

# qsirecon
if [[ -f "${CONTAINERS_DIR}/qsirecon.sif" ]]; then
    echo "[SKIP] qsirecon.sif already exists ($(du -sh "${CONTAINERS_DIR}/qsirecon.sif" | cut -f1))"
else
    echo "[PULL] qsirecon latest (~7.6 GB)..."
    apptainer pull "${CONTAINERS_DIR}/qsirecon.sif" docker://pennlinc/qsirecon:latest
    echo "[DONE] qsirecon.sif"
fi

echo ""
echo "==> All containers ready in ${CONTAINERS_DIR}/"
echo "    Next: edit config.sh, then run: bash validate.sh"

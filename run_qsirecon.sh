#!/bin/bash
# run_qsirecon.sh <subject> <output_path> <work_path> <bids_tmp_dir> <freesurfer_path>
set -euo pipefail
set -x

source "$(dirname "$0")/config.sh"

subject="$1"
output_path="$2"
mid_path="$3"
destt="$4"
freesurfer_path="$5"

mkdir -p "${destt}" "${mid_path}"

QSIPREP_DERIV="${output_path}/qsiprep"
OUTPUT_DIR="${output_path}/qsirecon2"
mkdir -p "${OUTPUT_DIR}"

# Ensure DatasetType in dataset_description.json
ds_json="${QSIPREP_DERIV}/dataset_description.json"
python3 - <<PY
import json
p="${ds_json}"
with open(p,"r") as f:
    d=json.load(f)
if "DatasetType" not in d:
    d["DatasetType"]="derivative"
    with open(p,"w") as f:
        json.dump(d,f,indent=4)
    print(f"[INFO] Added DatasetType=derivative to {p}")
else:
    print(f"[INFO] DatasetType={d['DatasetType']} already present.")
PY

[[ -d "${QSIPREP_DERIV}/sub-${subject}" ]] || { echo "[ERROR] QSIPrep output missing for ${subject}"; exit 2; }
[[ -f "${ATLAS_ROOT}/dataset_description.json" ]] || { echo "[ERROR] ATLAS_ROOT missing: ${ATLAS_ROOT}"; exit 3; }

echo "[INFO] subject=${subject}"
echo "[INFO] OUTPUT_DIR=${OUTPUT_DIR}"

apptainer run -e --cleanenv ${APPTAINER_BINDS} \
  "${QSIRECON_IMG}" \
  "${QSIPREP_DERIV}" "${OUTPUT_DIR}" participant \
  --participant-label "${subject}" \
  --fs-license-file ${FS_LICENSE} \
  -w "${mid_path}/qsirecon_${subject}" \
  --fs-subjects-dir "${freesurfer_path}" \
  --nprocs 8 \
  --omp-nthreads 8 \
  --recon-spec mrtrix_multishell_msmt_ACT-hsvs \
  --skip-odf-reports \
  --write-graph \
  --stop-on-first-crash \
  --atlases 4S156Parcels 4S256Parcels 4S456Parcels Brainnetome246Ext AICHA384Ext Gordon333Ext AAL116 Destrieux160 Glasser HCP Tian Shen268 Schaefer117 Schaefer217 Schaefer317 Schaefer417 Schaefer517 Schaefer617 Schaefer717 Schaefer817 Schaefer917 Schaefer1017 \
  --datasets custom_atlases_root=${ATLAS_ROOT} \
  -v

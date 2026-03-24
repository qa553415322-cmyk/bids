#!/bin/bash
# run_fmriprep.sh <subject> <output_path> <work_path> <bids_tmp_dir>
# Input BIDS data is expected at <bids_tmp_dir>/tmp-<subject>

source "$(dirname "$0")/config.sh"

subject="$1"
output_path="$2"
mid_path="$3"
destt="$4"

mkdir -p "${destt}/tmp-${subject}" "${mid_path}"
cp "${destt}/../dataset_description.json" "${destt}/tmp-${subject}/" 2>/dev/null || true
cp "${destt}/../participants.tsv"         "${destt}/tmp-${subject}/" 2>/dev/null || true
ln -sfn "$(dirname "$destt")/sub-${subject}" "${destt}/tmp-${subject}/sub-${subject}" 2>/dev/null || true

echo "start running fmriprep"
apptainer run --cleanenv ${APPTAINER_BINDS} \
    ${FMRIPREP_IMG} \
    ${destt}/tmp-${subject} ${output_path} \
    participant \
    --participant-label ${subject} \
    --fs-license-file ${FS_LICENSE} \
    -w ${mid_path} \
    --skip-bids-validation \
    -vv \
    --mem-mb 64000 \
    --nprocs 8 \
    --omp-nthreads 4

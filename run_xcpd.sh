#!/bin/bash
# run_xcpd.sh <subject> <input_path> <output_path> <work_path>

source "$(dirname "$0")/config.sh"

subject="$1"
input_path="$2"
output_path="$3"
mid_path="$4"

echo "start running xcpd"
apptainer run --cleanenv ${APPTAINER_BINDS} \
    ${XCP_D_IMG} \
    ${input_path} ${output_path} \
    participant \
    --participant-label ${subject} \
    --fs-license-file ${FS_LICENSE} \
    -w ${mid_path} \
    -v \
    --dcan-qc \
    --min-coverage 0.35 \
    --nthreads 8 \
    --omp-nthreads 2 \
    --mem_gb 64

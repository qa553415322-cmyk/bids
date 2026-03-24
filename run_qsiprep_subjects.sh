#!/bin/bash
# Non-SLURM: run QSIPrep sequentially for all subjects
set -uo pipefail
source "$(dirname "$0")/config.sh"

user="$1"
process_dir="$2"

BASE_PATH="${DATA}/${process_dir}/fmri_bid_out_${user}/sourcedata/freesurfer/"
folders=($(ls -d "${BASE_PATH}"*/))

monitor_path="${DATA}/${process_dir}/abcd_monitor_dwi/${user}"
mkdir -p "$monitor_path"

dwi_out_path="${DATA}/${process_dir}/dwi_out_${user}"
dwi_work_path="${DATA}/${process_dir}/dwi_work_${user}"
temp_bid_path="${DATA}/${process_dir}/abcd_tmp_bids/${user}"

echo "Total folders: ${#folders[@]}"
interval=500
done_num=0

for ((i=0; i<${#folders[@]}; i+=interval)); do
    batch=("${folders[@]:i:interval}")

    for participant_folder in "${batch[@]}"; do
        participant_label=$(basename "${participant_folder}" | cut -c 5-19)

        out_file="${monitor_path}/${participant_label}.qsiprep.out"
        err_file="${monitor_path}/${participant_label}.qsiprep.err"

        if [[ -f "$out_file" ]] && tail -n 30 "$out_file" | grep -q "QSIPrep finished successfully!"; then
            echo "✅ ${participant_label} QSIPrep done. Skipping."
            continue
        fi
        if [[ -f "$err_file" ]] && grep -q -E "No dwi images found for participant|No DWI images found" "$err_file"; then
            echo "✅ ${participant_label} No DWI. Skipping."
            continue
        fi

        echo "Running QSIPrep for ${participant_label}"
        ${DATA}/run_qsiprep.sh ${participant_label} ${dwi_out_path} ${dwi_work_path}/${participant_label} ${temp_bid_path} ${BASE_PATH} \
            > ${out_file} 2> ${err_file}

        done_num=$((done_num + 1))
    done

    echo "Processed ${#batch[@]} folders, ${done_num} QSIPrep jobs done"
    break
done

#!/bin/bash
# Non-SLURM: run QSIRecon sequentially for all subjects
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

        out_file="${monitor_path}/${participant_label}.qsirecon.out"
        err_file="${monitor_path}/${participant_label}.qsirecon.err"

        if [[ -f "$out_file" ]] && tail -n 60 "$out_file" | grep -q 'QSIRecon finished successfully!'; then
            echo "✅ ${participant_label} QSIRecon done. Skipping."
            continue
        fi
        if [[ ! -d "${dwi_out_path}/qsiprep/sub-${participant_label}" ]]; then
            echo "⏸️ ${participant_label} QSIPrep outputs missing. Skipping."
            continue
        fi

        echo "Running QSIRecon for ${participant_label}"
        ${DATA}/run_qsirecon.sh ${participant_label} ${dwi_out_path} ${dwi_work_path}/${participant_label} ${temp_bid_path} ${BASE_PATH} \
            > ${out_file} 2> ${err_file}

        done_num=$((done_num + 1))
    done

    echo "Processed ${#batch[@]} folders, ${done_num} QSIRecon jobs done"
    break
done

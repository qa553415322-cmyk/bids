#!/bin/bash
# Non-SLURM: run fMRIPrep sequentially for all subjects in bids_dir
source "$(dirname "$0")/config.sh"

user="$1"
start_id=$2
bids_dir="$3"
process_dir="$4"

folders=($(ls -d ${bids_dir}/sub-*/))
monitor_path="${DATA}/${process_dir}/abcd_monitor/${user}"
fmri_out_path="${DATA}/${process_dir}/fmri_bid_out_${user}"
fmri_work_path="${DATA}/${process_dir}/fmri_bid_work_${user}"
temp_bid_path="${DATA}/${process_dir}/abcd_tmp_bids/${user}"

interval=500
subject_num=0

echo "Total folders: ${#folders[@]}"

for ((i=start_id; i<${#folders[@]}; i+=interval))
do
    batch=("${folders[@]:i:interval}")

    for participant_folder in "${batch[@]}"
    do
        participant_label=$(basename "${participant_folder}" | cut -c 5-19)
        out_file="${monitor_path}/${participant_label}.out"
        err_file="${monitor_path}/${participant_label}.err"

        if [[ -f "$out_file" ]]; then
            if tail -n 20 "$out_file" | grep -q "fMRIPrep finished successfully!"; then
                continue
            else
                if grep -q "No T1w images found for participant" "$err_file" || \
                    grep -q "No BOLD images found for participant" "$err_file"; then
                    echo "⚠️ ${participant_label} No T1w/BOLD images found. Skipping"
                    continue
                else
                    echo "⚠️ ${participant_label} out file exists but not finished. Re-running"
                    for fname in IsRunning.rh IsRunning.lh IsRunning.lh+rh; do
                        rm -f "${fmri_out_path}/sourcedata/freesurfer/sub-${participant_label}/scripts/${fname}" 2>/dev/null
                    done
                fi
            fi
        else
            echo "${participant_label} no out file. Running"
        fi

        ${DATA}/run_fmriprep.sh ${participant_label} ${fmri_out_path} ${fmri_work_path} ${temp_bid_path} \
            > ${out_file} 2> ${err_file}

        subject_num=$((subject_num + 1))
    done
    echo "Processed ${#batch[@]} folders from: $start_id, ${subject_num} subjects done"
    break
done

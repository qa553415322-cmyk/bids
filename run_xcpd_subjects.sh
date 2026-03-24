#!/bin/bash
# Non-SLURM: run XCP-D sequentially for all subjects
source "$(dirname "$0")/config.sh"

user="$1"
process_dir="$2"

folders=($(ls -d ${DATA}/${process_dir}/fmri_bid_out_${user}/*/))
input_path="${DATA}/${process_dir}/fmri_bid_out_${user}"
output_path="${DATA}/${process_dir}/fc_out_${user}"
mid_path="${DATA}/${process_dir}/fc_work_${user}"
monitor_dir="${DATA}/${process_dir}/abcd_monitor_fc1/${user}"

interval=500
done_num=0

for ((i=0; i<${#folders[@]}; i+=interval))
do
    batch=("${folders[@]:i:interval}")

    for participant_folder in "${batch[@]}"
    do
        participant_label=$(basename "${participant_folder}" | cut -c 5-19)
        out_file="${monitor_dir}/${participant_label}.out"
        err_file="${monitor_dir}/${participant_label}.err"

        if [[ -f "$out_file" ]]; then
            if tail -n 20 "$out_file" | grep -q "Reports generated successfully"; then
                continue
            else
                echo "⚠️ ${participant_label} out file exists but not finished. Re-running"
            fi
        else
            echo "${participant_label} no out file. Running"
        fi

        ${DATA}/run_xcpd.sh ${participant_label} ${input_path} ${output_path} ${mid_path} \
            > ${out_file} 2> ${err_file}

        done_num=$((done_num + 1))
    done
    echo "Processed ${#batch[@]} folders, ${done_num} subjects done"
    break
done

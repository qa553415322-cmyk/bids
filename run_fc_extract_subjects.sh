#!/bin/bash
# Non-SLURM: run FC matrix extraction sequentially for all subjects
source "$(dirname "$0")/config.sh"

user="$1"
process_dir="$2"

directory="${DATA}/${process_dir}/fc_out_${user}"
folders=($(ls -d "$directory"/xcp_d/*/))
monitor_dir="${DATA}/${process_dir}/abcd_monitor_fc2/${user}"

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
            if grep -q "All subjects are processed" "$out_file"; then
                continue
            else
                echo "⚠️ ${participant_label} out file exists but not finished. Re-running"
            fi
        else
            echo "${participant_label} no out file. Running"
        fi

        ${PYTHON3} ${DATA}/Gen-FC_tdan2_add_destrieux.py \
            --subject ${participant_label} \
            --path "$directory"/xcp_d \
            > ${out_file} 2> ${err_file}

        done_num=$((done_num + 1))
    done
    echo "Processed ${#batch[@]} folders, ${done_num} subjects done"
    break
done

#!/bin/bash
# =============================================================================
# proc.sh (non-SLURM)  --  10-step pipeline, runs subjects sequentially
# Usage: ./proc.sh <bids_dir> <process_dir> <sc_fc_dir>
# Example: ./proc.sh /data/myproject/bids MyProject_process MyProject-SC-FC
# =============================================================================

source "$(dirname "$0")/config.sh"

BIDS_DIR=$1
PROCESS_DIR=$2
SC_FC_DIR=${DATA}/$3

# Create monitor log directories
mkdir -p ${DATA}/${PROCESS_DIR}/abcd_monitor/${USER_TAG}
mkdir -p ${DATA}/${PROCESS_DIR}/abcd_monitor_fc1/${USER_TAG}
mkdir -p ${DATA}/${PROCESS_DIR}/abcd_monitor_fc2/${USER_TAG}
mkdir -p ${DATA}/${PROCESS_DIR}/abcd_monitor_dwi/${USER_TAG}

# Step 1: fMRIPrep
echo "==> Step 1: fMRIPrep"
bash ${DATA}/run_fmriprep_subjects.sh ${USER_TAG} 0 ${BIDS_DIR} ${PROCESS_DIR}

# Step 2: XCP-D
echo "==> Step 2: XCP-D"
bash ${DATA}/run_xcpd_subjects.sh ${USER_TAG} ${PROCESS_DIR}

# Step 3: FC matrix extraction (per subject)
echo "==> Step 3: FC matrix extraction"
bash ${DATA}/run_fc_extract_subjects.sh ${USER_TAG} ${PROCESS_DIR}

# Step 4: QSIPrep
echo "==> Step 4: QSIPrep"
bash ${DATA}/run_qsiprep_subjects.sh ${USER_TAG} ${PROCESS_DIR}

# Step 5: QSIRecon
echo "==> Step 5: QSIRecon"
bash ${DATA}/run_qsirecon_subjects.sh ${USER_TAG} ${PROCESS_DIR}

# Step 6: Collect FC files
echo "==> Step 6: Collect FC files"
${PYTHON3} ${DATA}/FC_exact.py --bids_dir ${BIDS_DIR} --sc_fc_dir ${SC_FC_DIR}

# Step 7: Check SC .mat files
echo "==> Step 7: Check SC .mat files"
${PYTHON3} ${DATA}/check_sc.py --process_dir ${PROCESS_DIR} --user ${USER_TAG} --sc_fc_dir ${SC_FC_DIR} --data ${DATA}

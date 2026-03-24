#!/bin/bash
# =============================================================================
# config.sh  --  Pipeline configuration
# Edit this file before running proc.sh
# =============================================================================

# =============================================================================
# SECTION 1: USER MUST FILL IN (required before first run)
# =============================================================================

# Your username or short identifier used to name working directories.
USER_TAG=CHANGEME

# Absolute path to the root of this pipeline repo (where proc.sh lives).
DATA=/CHANGEME/path/to/this/repo

# Absolute path to your FreeSurfer license file.
# Free registration at: https://surfer.nmr.mgh.harvard.edu/registration.html
FS_LICENSE=/CHANGEME/path/to/freesurfer/license.txt

# Temporary directories for Apptainer and MRtrix scratch space.
# Use fast, high-quota storage (not home dir). Create them first:
#   mkdir -p /scratch/yourname/{singularity_tmp,singularity_cache,mrtrix_tmp}
export APPTAINER_TMPDIR=/CHANGEME/scratch/singularity_tmp
export APPTAINER_CACHEDIR=/CHANGEME/scratch/singularity_cache
export APPTAINERENV_MRTRIX_TMPFILE_DIR=/CHANGEME/scratch/mrtrix_tmp
export MRTRIX_TMPFILE_DIR=/CHANGEME/scratch/mrtrix_tmp

# =============================================================================
# SECTION 2: ADJUST IF NEEDED (HPC-specific, sensible defaults)
# =============================================================================

# Container image paths — populated by install.sh into containers/
# Only change if you want to use pre-existing images elsewhere.
FMRIPREP_IMG=${DATA}/containers/fmriprep.sif
XCP_D_IMG=${DATA}/containers/xcp_d.sif
QSIPREP_IMG=${DATA}/containers/qsiprep.sif
QSIRECON_IMG=${DATA}/containers/qsirecon.sif

# Atlas files bundled with this repo.
ATLAS_ROOT=${DATA}/atlases

# Apptainer bind mounts: list all filesystem paths containers need to access.
# At minimum, include the path to your BIDS data and output directories.
# Example for other HPCs: APPTAINER_BINDS="-B /scratch -B /home"
APPTAINER_BINDS="-B /work -B /proj -B /users -B /nas"

# Python 3 interpreter. Use 'python3' if on PATH, or give full path.
PYTHON3=python3

# =============================================================================
# SECTION 3: DO NOT CHANGE
# =============================================================================
export APPTAINERENV_FS_LICENSE=${FS_LICENSE}
export DATA  # ensure background subshells (delete daemons) inherit DATA

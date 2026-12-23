#!/bin/bash
## NB. Assumes Python 3.10 or later
#

PYTHON=/home/peterlauren/miniconda3/envs/py39_afni2/bin/python
PHYSIO_CALC=/home/peterlauren/abin/physio_calc.py

# Check version
$PYTHON $PHYSIO_CALC -ver

BASE_DIR=APMULTI_Demo1_rest
SUB5=sub-005
SES1=ses-01
INPUT_FILE_NAME=physio_physio_regress_old_slibase.1D
TARGET_FILE_NAME=sub-005_ses-01_task-rest_run-1_physio.slibase.1D

# Define function to make afni_proc.py source directory and place the
# output regression there.
CopyToProcDirectory() {

    # Record input arguments
    BASE_DIR=$1
    OUTPUT_DIR=$2
    SUB5=$3
    SES1=$4
    INPUT_FILE_NAME=$5

    DEST_DIR="${BASE_DIR}/${OUTPUT_DIR}"
    if [[ ! -d "$DEST_DIR" ]]; then
        mkdir -p "$DEST_DIR"
        mkdir -p "${DEST_DIR}/${SUB5}"
        mkdir -p "${DEST_DIR}/${SUB5}/${SES1}"
    fi

    cp "$OUTPUT_DIR/${INPUT_FILE_NAME}" \
       "${DEST_DIR}/${SUB5}/${SES1}/${TARGET_FILE_NAME}"
}

# RVT[0] (No temporal shifts)
OUTPUT_DIR=RVT_Unshifted
if [[ ! -d "$OUTPUT_DIR" ]]; then 
    rm -rf "$OUTPUT_DIR"
fi
$PYTHON $PHYSIO_CALC \
    -resp_file sub-005_ses-01_task-rest_run-1_physio-Resp.txt \
    -card_file sub-005_ses-01_task-rest_run-1_physio-ECG.txt \
    -dset_tr 2.2 \
    -dset_nt 220 \
    -dset_nslice 33 \
    -dset_slice_pattern alt+z \
    -freq 50 \
    -do_fix_nan 1 \
    -save_proc_peaks \
    -save_proc_troughs \
    -do_slibase_out 1 \
    -regress_types_resp  rvt \
    -out_dir $OUTPUT_DIR
CopyToProcDirectory $BASE_DIR \
                    $OUTPUT_DIR \
                    $SUB5 \
                    $SES1 \
                    $INPUT_FILE_NAME

# RVT with temporal steps [0,20]s in increments of 5s 
OUTPUT_DIR=RVTshift0_20_5
if [[ ! -d "$DIR" ]]; then
    rm -rf $OUTPUT_DIR
fi
$PYTHON $PHYSIO_CALC \
    -resp_file sub-005_ses-01_task-rest_run-1_physio-Resp.txt \
    -card_file sub-005_ses-01_task-rest_run-1_physio-ECG.txt \
    -dset_tr 2.2 \
    -dset_nt 220 \
    -dset_nslice 33 \
    -dset_slice_pattern  alt+z \
    -freq 50 \
    -do_fix_nan 1 \
    -save_proc_peaks \
    -save_proc_troughs \
    -do_slibase_out 1 \
    -regress_types_resp  rvt \
    -rvt_shift_linspace 0 20 5 \
    -out_dir $OUTPUT_DIR
CopyToProcDirectory $BASE_DIR \
                    $OUTPUT_DIR \
                    $SUB5 \
                    $SES1 \
                    $INPUT_FILE_NAME

# RVT with temporal steps [-10,10]s in increments of 5s 
OUTPUT_DIR=RVTshiftm10_10_5
if [[ ! -d "$DIR" ]]; then
    rm -rf $OUTPUT_DIR
fi
$PYTHON $PHYSIO_CALC \
    -resp_file sub-005_ses-01_task-rest_run-1_physio-Resp.txt \
    -card_file sub-005_ses-01_task-rest_run-1_physio-ECG.txt \
    -dset_tr 2.2 \
    -dset_nt 220 \
    -dset_nslice 33 \
    -dset_slice_pattern  alt+z \
    -freq 50 \
    -do_fix_nan 1 \
    -save_proc_peaks \
    -save_proc_troughs \
    -do_slibase_out 1 \
    -regress_types_resp  rvt \
    -rvt_shift_linspace -10 10 5 \
    -out_dir $OUTPUT_DIR
CopyToProcDirectory $BASE_DIR \
                    $OUTPUT_DIR \
                    $SUB5 \
                    $SES1 \
                    $INPUT_FILE_NAME

# RVTRRF[0] (No temporal shifts)
OUTPUT_DIR=RVTRRF_Unshifted
if [[ ! -d "$OUTPUT_DIR" ]]; then 
    rm -rf "$OUTPUT_DIR"
fi
$PYTHON $PHYSIO_CALC \
    -resp_file sub-005_ses-01_task-rest_run-1_physio-Resp.txt \
    -card_file sub-005_ses-01_task-rest_run-1_physio-ECG.txt \
    -dset_tr 2.2 \
    -dset_nt 220 \
    -dset_nslice 33 \
    -dset_slice_pattern alt+z \
    -freq 50 \
    -do_fix_nan 1 \
    -save_proc_peaks \
    -save_proc_troughs \
    -do_slibase_out 1 \
    -regress_types_resp  rvtrrf \
    -out_dir $OUTPUT_DIR
CopyToProcDirectory $BASE_DIR \
                    $OUTPUT_DIR \
                    $SUB5 \
                    $SES1 \
                    $INPUT_FILE_NAME

# RVTRRF with temporal steps [0,20]s in increments of 5s 
OUTPUT_DIR=RVTRRFshift0_20_5
if [[ ! -d "$DIR" ]]; then
    rm -rf $OUTPUT_DIR
fi
$PYTHON $PHYSIO_CALC \
    -resp_file sub-005_ses-01_task-rest_run-1_physio-Resp.txt \
    -card_file sub-005_ses-01_task-rest_run-1_physio-ECG.txt \
    -dset_tr 2.2 \
    -dset_nt 220 \
    -dset_nslice 33 \
    -dset_slice_pattern  alt+z \
    -freq 50 \
    -do_fix_nan 1 \
    -save_proc_peaks \
    -save_proc_troughs \
    -do_slibase_out 1 \
    -regress_types_resp  rvtrrf \
    -rvtrrf_shift_linspace 0 20 5 \
    -out_dir $OUTPUT_DIR
CopyToProcDirectory $BASE_DIR \
                    $OUTPUT_DIR \
                    $SUB5 \
                    $SES1 \
                    $INPUT_FILE_NAME

# RVTRRF with temporal steps [-10,10]s in increments of 5s 
OUTPUT_DIR=RVTRRFshiftm10_10_5
if [[ ! -d "$DIR" ]]; then
    rm -rf $OUTPUT_DIR
fi
$PYTHON $PHYSIO_CALC \
    -resp_file sub-005_ses-01_task-rest_run-1_physio-Resp.txt \
    -card_file sub-005_ses-01_task-rest_run-1_physio-ECG.txt \
    -dset_tr 2.2 \
    -dset_nt 220 \
    -dset_nslice 33 \
    -dset_slice_pattern  alt+z \
    -freq 50 \
    -do_fix_nan 1 \
    -save_proc_peaks \
    -save_proc_troughs \
    -do_slibase_out 1 \
    -regress_types_resp  rvtrrf \
    -rvtrrf_shift_linspace -10 10 5 \
    -out_dir $OUTPUT_DIR
CopyToProcDirectory $BASE_DIR \
                    $OUTPUT_DIR \
                    $SUB5 \
                    $SES1 \
                    $INPUT_FILE_NAME


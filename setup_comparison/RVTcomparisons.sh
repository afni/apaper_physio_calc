DIR="$HOME/retroicor/RVT_ShiftAnalysis/RVTcomparisons"
if [ ! -d "$DIR" ]; then
  mkdir "$DIR"
fi

3dcalc -a ~/retroicor/APMULTI_Demo1_rest/data_250_RVTshift0_20_5_ap_me_br/sub-005/ses-01/sub-005.results/pb02.sub-005.r01.e02.ricor+orig -b ~/retroicor/APMULTI_Demo1_rest/data_250_RVT_Unshifted_ap_me_br/sub-005/ses-01/sub-005.results/pb02.sub-005.r01.e02.ricor+orig -expr '(a-b)' -prefix RVTcomparisons/RVT_0_20_5vUnshifted -overwrite
3dcalc -a ~/retroicor/APMULTI_Demo1_rest/data_250_RVTshiftm10_10_5_ap_me_br/sub-005/ses-01/sub-005.results/pb02.sub-005.r01.e02.ricor+orig -b ~/retroicor/APMULTI_Demo1_rest/data_250_RVT_Unshifted_ap_me_br/sub-005/ses-01/sub-005.results/pb02.sub-005.r01.e02.ricor+orig -expr '(a-b)' -prefix RVTcomparisons/RVT_m10_10_5vUnshifted -overwrite
3dcalc -a ~/retroicor/APMULTI_Demo1_rest/data_250_RVTshift0_20_5_ap_me_br/sub-005/ses-01/sub-005.results/pb02.sub-005.r01.e02.ricor+orig -b ~/retroicor/APMULTI_Demo1_rest/data_250_RVTshiftm10_10_5_ap_me_br/sub-005/ses-01/sub-005.results/pb02.sub-005.r01.e02.ricor+orig -expr '(a-b)' -prefix RVTcomparisons/RVT_0_20_5vm10_10_5 -overwrite

DIR="$HOME/retroicor/RVT_ShiftAnalysis/RVTRRFcomparisons"
if [ ! -d "$DIR" ]; then
  mkdir "$DIR"
fi

3dcalc -a ~/retroicor/APMULTI_Demo1_rest/data_250_RVTRRFshift0_20_5_ap_me_br/sub-005/ses-01/sub-005.results/pb02.sub-005.r01.e02.ricor+orig -b ~/retroicor/APMULTI_Demo1_rest/data_250_RVTRRF_Unshifted_ap_me_br/sub-005/ses-01/sub-005.results/pb02.sub-005.r01.e02.ricor+orig -expr '(a-b)' -prefix RVTRRFcomparisons/RVTRRF_0_20_5vUnshifted -overwrite
3dcalc -a ~/retroicor/APMULTI_Demo1_rest/data_250_RVTRRFshiftm10_10_5_ap_me_br/sub-005/ses-01/sub-005.results/pb02.sub-005.r01.e02.ricor+orig -b ~/retroicor/APMULTI_Demo1_rest/data_250_RVTRRF_Unshifted_ap_me_br/sub-005/ses-01/sub-005.results/pb02.sub-005.r01.e02.ricor+orig -expr '(a-b)' -prefix RVTRRFcomparisons/RVTRRF_m10_10_5vUnshifted -overwrite
3dcalc -a ~/retroicor/APMULTI_Demo1_rest/data_250_RVTRRFshift0_20_5_ap_me_br/sub-005/ses-01/sub-005.results/pb02.sub-005.r01.e02.ricor+orig -b ~/retroicor/APMULTI_Demo1_rest/data_250_RVTRRFshiftm10_10_5_ap_me_br/sub-005/ses-01/sub-005.results/pb02.sub-005.r01.e02.ricor+orig -expr '(a-b)' -prefix RVTRRFcomparisons/RVTRRF_0_20_5vm10_10_5 -overwrite


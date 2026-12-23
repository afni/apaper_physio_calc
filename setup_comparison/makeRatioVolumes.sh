# Examine the effects of identifying, and correcting, bad regions, in the cardiac and respiratory time series, using the LECW and Mahalanobis algorithms.

# Compare LECW corrected volumes with uncorrected volumes
rm -f ricor.vratLECW.e02+orig.*
3dcalc -a /home/peterlauren/retroicor/APMULTI_Demo1_rest/data_250_LECW_ap_me_br/sub-005/ses-01/sub-005.results/ricor_QC/ricor.vrat.m1.r01.e02+orig -b /home/peterlauren/retroicor/APMULTI_Demo1_rest/data_250_Uncorrected_ap_me_br/sub-005/ses-01/sub-005.results/ricor_QC/ricor.vrat.m1.r01.e02+orig -expr 'a-b' -prefix ricor.vratLECW.e02+orig

# Compare Mahalanobis corrected volumes with uncorrected volumes
rm -f ricor.vratMahalanobis.e02+orig.*
3dcalc -a /home/peterlauren/retroicor/APMULTI_Demo1_rest/data_250_Mahalanobis_ap_me_br/sub-005/ses-01/sub-005.results/ricor_QC/ricor.vrat.m1.r01.e02+orig -b /home/peterlauren/retroicor/APMULTI_Demo1_rest/data_250_Uncorrected_ap_me_br/sub-005/ses-01/sub-005.results/ricor_QC/ricor.vrat.m1.r01.e02+orig -expr 'a-b' -prefix ricor.vratMahalanobis.e02+orig

# Compare LECW corrected volumes with Mahalanobis corrected volumes
rm -f ricor.vratLECWvMahalanobis.e02+orig.*
3dcalc -a /home/peterlauren/retroicor/APMULTI_Demo1_rest/data_250_LECW_ap_me_br/sub-005/ses-01/sub-005.results/ricor_QC/ricor.vrat.m1.r01.e02+orig -b /home/peterlauren/retroicor/APMULTI_Demo1_rest/data_250_Mahalanobis_ap_me_br/sub-005/ses-01/sub-005.results/ricor_QC/ricor.vrat.m1.r01.e02+orig -expr 'a-b' -prefix ricor.vratLECWvMahalanobis.e02+orig


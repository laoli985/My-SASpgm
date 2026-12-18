options obs=100; /* cap input rows for the captured run */
/* sample rows standing in for the CHARLS extract, which is not part of the repo */
libname charls ".";
data charls.merged;
  length da014s2_11 $ 40 da010_2_s2_11 $ 2;
  input r1agey highbp_11 hypertension_11 bpdrug_11 sbp_11 dbp_11 da049_11 hh1atotb hh1itot da014s2_11 & da010_2_s2_11 $;
  datalines;
34 0 0 0 118 76 4.5 9000 2000 1 Not taking  1
45 1 0 0 142 88 5.5 20000 5000 2 Taking Western morden medicine  2
52 0 1 1 150 95 6.5 60000 16000 1 Not taking  1
58 0 0 0 125 82 7.5 130000 40000 1 Not taking  2
63 1 1 1 160 100 8.0 54138 3400 2 Taking Western morden medicine  1
71 0 0 0 135 85 9.0 14050 15680 1 Not taking  1
75 1 1 0 145 92 7.0 200000 37690 2 Taking Western morden medicine  2
41 0 0 0 110 70 3.0 128375 8000 1 Not taking  1
66 1 1 1 155 98 6.0 30000 20000 1 Not taking  2
49 0 0 0 130 80 5.0 70000 50000 1 Not taking  1
;
run;

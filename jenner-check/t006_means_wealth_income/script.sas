proc means data=charls.hypertensive_clean1 min max p25 p50 p75 p95;var hh1atotb hh1itot;run;
proc means data=charls.hypertensive_clean1 p25 p50 p75 max;var hh1atotb hh1itot;run;

data charls.hypertensive_clean1_ps;set charls.hypertensive_clean1_ps;
   if stroke_incidence=1|heart_incidence=1 then cvd_events=1;
   else cvd_events=0;
run;

proc freq data=charls.hypertensive_clean1_ps;table bpwestdrug_11*stroke_incidence/relrisk;title 'RR=drug(0)/drug(1)';run;
proc freq data=charls.hypertensive_clean1_ps;table bpwestdrug_11*heart_incidence/relrisk;run;
proc freq data=charls.hypertensive_clean1_ps;table bpwestdrug_11*cvd_events/relrisk;run;

proc freq data=charls.hypertensive_clean1_ps;table riskstrata_11_wu*bpwestdrug_11*stroke_incidence/cmh relrisk;title 'RR=drug(0)/drug(1)';run;
proc freq data=charls.hypertensive_clean1_ps;table riskstrata_11_wu*bpwestdrug_11*heart_incidence/cmh relrisk;run;
proc freq data=charls.hypertensive_clean1_ps;table riskstrata_11_wu*bpwestdrug_11*cvd_events/cmh relrisk;run;

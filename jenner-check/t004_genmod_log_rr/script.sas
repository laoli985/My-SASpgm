data charls.hypertensive_clean1_ps;set charls.hypertensive_clean1_ps;
   if stroke_incidence=1|heart_incidence=1 then cvd_events=1;
   else cvd_events=0;
run;

proc genmod data=charls.hypertensive_clean1_ps descending;
    class bpwestdrug_11 riskstrata_11_wu/param=ref ref=first;
    model  cvd_events=bpwestdrug_11  score/dist=bin link=log;
    estimate "Results of heartdisease_incidence comparisons RR （未涉及亚组）" bpwestdrug_11 1/ exp;*当我们更改连接函数为log，且对比系数设置为1，并且加上exp选项，得到的就是therapy效应的RR估计结果;
    run;

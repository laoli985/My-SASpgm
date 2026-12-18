options obs=100; /* cap input rows for the captured run */
/* generated sample rows standing in for the CHARLS extract, which is not part of the repo */
libname charls ".";
data charls.hypertensive_clean1_ps;
  do ID=1 to 90;
    riskstrata_11_wu=1+floor(3*abs(sin(ID*1.7)));
    bpwestdrug_11=(abs(sin(ID*0.83))>0.45);
    score=0.2+0.5*abs(sin(ID*0.41))+0.1*bpwestdrug_11;
    stroke_incidence=(abs(sin(ID*2.9))+0.2*(1-bpwestdrug_11)>0.96);
    heart_incidence=(abs(sin(ID*3.7))+0.2*(1-bpwestdrug_11)>0.97);
    output;
  end;
run;

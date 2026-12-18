proc univariate data=charls.hypertensive_clean1;var r1oophos1y r1tothos1y  r1oopdoc1m r1totdoc1m;run;

proc princomp data=charls.hypertensive_clean1 out=charls.hypertensive_clean1_comp std  prefix=medical_exp noprint;
var r1oophos1y r1tothos1y  r1oopdoc1m r1totdoc1m;
run;

options obs=100; /* cap input rows for the captured run */
/* generated sample rows standing in for the CHARLS extract, which is not part of the repo */
libname charls ".";
data charls.hypertensive_clean1;
  do i=1 to 80;
    r1oophos1y=round(abs(sin(i*0.7))*3000*(1+abs(cos(i*0.3))));
    r1tothos1y=round(r1oophos1y*(1.5+abs(sin(i*1.9))));
    r1oopdoc1m=round(abs(cos(i*0.9))*200*(1+abs(sin(i*0.2))));
    r1totdoc1m=round(r1oopdoc1m*(1.2+abs(cos(i*2.3))));
    output;
  end;
  drop i;
run;

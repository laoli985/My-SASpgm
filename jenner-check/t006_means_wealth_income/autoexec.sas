options obs=100; /* cap input rows for the captured run */
/* generated sample rows standing in for the CHARLS extract, which is not part of the repo */
libname charls ".";
data charls.hypertensive_clean1;
  do i=1 to 80;
    hh1atotb=round(abs(sin(i*0.37))**3*250000+500);
    hh1itot=round(abs(cos(i*0.53))**2*60000+100);
    output;
  end;
  drop i;
run;

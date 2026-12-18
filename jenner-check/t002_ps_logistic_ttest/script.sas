proc logistic data=charls.hypertensive_clean1_comp;
    class  raeducl r1mstath  r1diabe  r1drinkl r1smoken r1higov  r1pubpen h1coresd total_wealth total_income;
    model bpwestdrug_11(event='1')= raeducl r1mstath  r1diabe  r1drinkl r1smoken r1higov  r1pubpen h1coresd total_wealth total_income
    medical_exp1 medical_exp2 medical_use1 medical_use2 r1bmi sbp_11 newglu_11 newtg_11 newcho_11 newhba1c_11 newcrp_11 qm002_11 r1cesd10;
	*新添加了腰围和C-反应蛋白协变量;
    *2019.11.21,增加r1cesd10:基线抑郁得分情况;
	output out=charls.hypertensive_clean1_ps_sub predicted=score;
run;

proc ttest data=charls.hypertensive_clean1_ps_sub;class bpwestdrug_11;var score;run;

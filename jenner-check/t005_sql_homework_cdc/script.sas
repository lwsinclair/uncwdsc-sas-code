/* assignments/sql-homework.sas
 * Michael Suggs - SQL Homework, DSC 512
 * Dietary/nutritional analysis using PROC SQL:
 *   Q1: Average sodium/fat/cholesterol per meal; serum LDL/HDL/glucose by BMI category.
 *   Q2: Fast food meal counts by gender (McDonald's, Burger King, KFC).
 * External CDC libname replaced with inline mock data in autoexec.
 * Source: michael-suggs/uncwdsc-sas-code
 */

ods trace on;

/* Question 1 */
proc format;
	value BMPBMI
		0-<18.5  = "Underweight"
		18.5-<25 = "Normal"
		25-<30	 = "Overweight"
		30-high	 = "Obese"
	;
run;

proc sql;
	title "Average Sodium, Fat, and Cholestrol Levels per Meal";
	select mean(drpisodi) label="Mean Sodium",
		   median(drpisodi) label="Median Sodium",
		   mean(drpitfat) label="Mean Total Fat",
		   median(drpitfat) label="Median Total Fat",
		   mean(drpichol) label="Mean Cholestrol",
		   median(drpichol) label="Median Cholestrol"
	from work.iff
	group by drpmn
	;
quit;

proc sql;
	title "Serum LDL/HDL and Glucose by Person, by BMI";
	select put(bmpbmi,BMPBMI.) as bmi label = "BMI",
		   mean(lcp) label = "Serum LDL",
		   mean(hdp) label = "Serum HDL",
		   mean(sgp) label = "Glucose"
	from work.lab_results as lr
	inner join work.exam_results as er
	on lr.seqn eq er.seqn
	group by calculated bmi
	order by case calculated bmi
		when 'Underweight' then 1
		when 'Normal' then 2
		when 'Overweight' then 3
		when 'Obese' then 4
		else 5
	end
	;
quit;

/* Question 2 */
proc format;
	value SEX
		1 = "Male"
		2 = "Female"
	;
run;

/* Question 2: Fast food meal counts by gender (McD/BK/KFC) */
proc sql;
	create table mcdiff as
		select * from work.iff where drpcomm between 10296 and 10363;
	create table bgkiff as
		select * from work.iff where drpcomm between 10030 and 10080;
	create table kfciff as
		select * from work.iff where drpcomm between 10243 and 10269;
quit;

proc sql;
	create table totSex as
		select put(hssex,SEX.) as sex, count(drpmn) as totalMeals
		from work.iff as i
		inner join work.adults_surveyed as a on i.seqn eq a.seqn
		group by calculated sex;
	create table mcdSex as
		select put(hssex,SEX.) as sex, count(drpmn) as mcdTotal
		from work.mcdiff as m
		inner join work.adults_surveyed as a on m.seqn eq a.seqn
		group by calculated sex;
	create table bgkSex as
		select put(hssex,SEX.) as sex, count(drpmn) as bgkTotal
		from work.bgkiff as b
		inner join work.adults_surveyed as a on b.seqn eq a.seqn
		group by calculated sex;
	create table kfcSex as
		select put(hssex,SEX.) as sex, count(drpmn) as kfcTotal
		from work.kfciff as k
		inner join work.adults_surveyed as a on k.seqn eq a.seqn
		group by calculated sex;
quit;

proc sql;
	title "Fast Food Meals by Gender";
	create table fastFoodGender as
	select t.sex as tsex label="Sex",
		   totalMeals label="Total Meals",
		   mcdTotal   label="McDonald's Meals",
		   bgkTotal   label="Burger King Meals",
		   kfcTotal   label="KFC Meals"
	from work.totSex as t
		inner join work.mcdSex as m on t.sex eq m.sex
		inner join work.bgkSex as b on t.sex eq b.sex
		inner join work.kfcSex as k on t.sex eq k.sex
	order by tsex;
quit;

proc print data=work.fastFoodGender;
run;
title;

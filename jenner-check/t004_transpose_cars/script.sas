/* sas-basics/Transpose Examples.sas
 * PROC TRANSPOSE on sashelp.cars: wide-to-long MPG columns,
 * then PROC MEANS on the transposed data grouped by origin and label.
 * Source: michael-suggs/uncwdsc-sas-code
 */

proc transpose data=sashelp.cars out=try1 prefix=Car;
 var mpg_city mpg_highway;
run;

proc sort data=sashelp.cars out=sorted nodupkey;
 by make model drivetrain;
run;

proc transpose data=sorted out=try3;
 var mpg_city mpg_highway;
 by make model drivetrain origin;
run;

proc means data=sashelp.cars;
 var mpg_city mpg_highway;
 class origin;
run;

proc transpose data=sorted out=transposed(rename=(col1=MPG _name_=type _label_=category));
 var mpg_city mpg_highway;
 by make model drivetrain origin;
run;

proc means data=transposed;
 var MPG;
 class origin category;
run;

/* logistic-regression/Logistic Intro.sas
 * Demonstrates GLM as a linear probability model, then transitions
 * to PROC LOGISTIC on sashelp.heart and sashelp.cars.
 * Source: michael-suggs/uncwdsc-sas-code
 */

data heart;
 set sashelp.heart;
 if sex='Female' then female=1;
  else if sex='Male' then female=0;
   else female=.;
run;

proc glm data=heart;
 model female = weight|height;
 output out=results predicted=pFemale;
 ods select ParameterEstimates;
run;

data classify;
 set results;
 if pFemale ge 0.5 then predict='Female';
  else predict='Male';
run;

proc freq data=classify;
 table sex*predict/nopercent nocol;
run;

proc logistic data=sashelp.heart;
 model sex = weight height;
 ods select ModelInfo FitStatistics ParameterEstimates;
run;

proc genmod data=sashelp.heart;
  model sex = weight|height / dist=binomial link=logit;
  ods select ModelInfo ParameterEstimates;
run;

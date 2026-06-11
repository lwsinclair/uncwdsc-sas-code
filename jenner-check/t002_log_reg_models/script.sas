/* logistic-regression/log-reg-models.sas
 * Binary and multi-category logistic regression models using
 * sashelp.cars (Car vs Truck) and sashelp.heart (BP/cholesterol status).
 * Source: michael-suggs/uncwdsc-sas-code
 */

/* Binary Logistic GLM */
/* Modeling Car/Truck categories */
proc format;
	value $type
		'Sedan','Wagon'='Car'
		'Truck','SUV'='Truck'
	;
run;

proc logistic data=sashelp.cars;
	where type not in ('Sports','Hybrid');
	model type = weight enginesize;
	format type $type.;
	ods select ModelInfo FitStatistics ParameterEstimates;
run;

/* Categorical predictor in logistic */
proc logistic data = sashelp.cars;
	where type not in ('Sports','Hybrid');
	class origin;
	model type = origin weight enginesize;
	format type $type.;
	ods select ParameterEstimates CumulativeModelTest;
run;

/* Multi-Category: Blood pressure status */
proc logistic data=sashelp.heart;
	model bp_status = AgeAtStart Weight
		/ link=logit;
	ods select ResponseProfile
			   FitStatistics
			   ParameterEstimates;
run;

/* Modeling cholesterol status with custom format */
proc format;
	value $CholReOrder
		'Desirable'='1. Desirable'
		'Borderline'='2. Borderline'
		'High'='3. High'
	;
run;

proc logistic data=sashelp.heart;
	format chol_status $CholReOrder.;
	model chol_status = AgeAtStart Weight
		/ link=logit;
	ods select ResponseProfile
			   ParameterEstimates;
run;

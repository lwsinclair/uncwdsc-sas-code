options obs=100;

/* Mock CDC datasets to stand in for cdc.iff, cdc.lab_results,
   cdc.exam_results, and cdc.adults_surveyed from the SQL homework. */

/* Individual Food Files (iff): dietary intake records */
data work.iff;
  infile datalines dlm=',' dsd firstobs=1;
  input seqn drpmn drpcomm drpisodi drpitfat drpichol;
datalines;
1001,1,10300,2400,35.2,210
1001,2,10310,1800,28.5,180
1002,1,10050,1500,22.1,145
1002,2,10060,2100,30.0,195
1003,1,10250,3200,45.0,320
1003,2,10260,2800,38.5,280
1004,1,10300,2200,31.0,220
1004,2,10305,1900,27.0,175
1005,1,10030,1600,19.5,130
1005,2,10040,1700,21.0,155
1006,1,10050,2000,29.5,200
1006,2,10070,2300,33.0,250
1007,1,10300,2500,36.0,230
1007,2,10315,2100,30.5,195
1008,1,10245,2900,42.0,290
1008,2,10255,2600,37.5,260
1009,1,10031,1800,23.5,165
1009,2,10045,1900,25.0,175
1010,1,10300,2700,39.0,240
;
run;

/* Lab results: serum lipid panel */
data work.lab_results;
  infile datalines dlm=',' dsd firstobs=1;
  input seqn lcp hdp sgp;
datalines;
1001,120,45,95
1002,105,52,88
1003,145,38,110
1004,130,41,102
1005,98,60,85
1006,115,48,92
1007,140,36,115
1008,155,33,125
1009,100,58,87
1010,135,42,105
;
run;

/* Exam results: BMI measurements */
data work.exam_results;
  infile datalines dlm=',' dsd firstobs=1;
  input seqn bmpbmi;
datalines;
1001,27.3
1002,22.1
1003,31.8
1004,24.5
1005,19.2
1006,26.0
1007,29.7
1008,33.5
1009,21.4
1010,28.9
;
run;

/* Adults surveyed: demographic info */
data work.adults_surveyed;
  infile datalines dlm=',' dsd firstobs=1;
  input seqn hssex;
datalines;
1001,1
1002,2
1003,1
1004,2
1005,1
1006,2
1007,1
1008,2
1009,1
1010,2
;
run;

/* Note: cdc library points to work library via dataset renaming */
/* We use work.iff, work.lab_results etc. directly in the script */

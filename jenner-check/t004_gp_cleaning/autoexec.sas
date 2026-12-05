/* cap input rows for the captured run */
options obs=100;

options dlcreatedir;
libname Assign2A "./Assign2A";

/* stand-in for the project's assignmt2a_formats.sas, which the script %includes */
filename fmts "./Assign2A/assignmt2a_formats.sas";
data _null_;
  file fmts;
  put 'proc format;';
  put '  value sexf 1 = "Male" 2 = "Female";';
  put '  value ynf 1 = "Yes" 0 = "No";';
  put 'run;';
run;

/* small stand-in for assignmt2a_gp_data */
data Assign2A.assignmt2a_gp_data;
  length sex $ 1;
  input id adverse_reaction age age_start age_stop cob diast_bp drinks_day ever_smoked GP_last healthcare_card height reason sex $ smoke_now syst_bp weight;
  datalines;
1 0 45 18 30 1 80 2 1 2021 1 170 1 M 0 120 70
2 1 52 20 999 2 85 0 1 2022 1 160 2 F 0 130 62
3 0 33 . . 1 75 1 0 2020 0 175 1 1 0 118 80
3 0 33 . . 1 75 1 0 2020 0 175 1 1 0 118 80
4 0 61 17 40 1 90 3 1 2022 1 168 3 2 0 140 75
4 0 61 . 40 1 90 3 1 2022 1 168 3 2 0 140 75
5 1 29 . . 2 70 999 0 2021 1 180 2 M 0 110 85
152 0 40 . . 1 80 1 0 2019 1 165 1 F 0 120 60
152 1 40 . . 1 82 1 0 2019 1 165 1 F 0 121 61
6 0 55 25 45 1 88 2 1 2022 1 172 1 . 1 135 78
;
run;

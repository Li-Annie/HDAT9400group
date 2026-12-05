/* cap input rows for the captured run */
options obs=100;

options dlcreatedir;
libname a2data "./a2data";
data a2data.assignmt2a_ed_data;
  length dx1-dx5 $ 6;
  input id age_ed cob_ed ed_admission : date9. ed_separation : date9. health_insurance interpreter separation_mode sex_ed triage_category dx1 $ dx2 $ dx3 $ dx4 $ dx5 $;
  format ed_admission ed_separation date9.;
  datalines;
1 34 1 03JAN2019 03JAN2019 1 0 1 1 3 A01 . . . .
2 56 2 15FEB2019 16FEB2019 0 1 2 2 4 B02 C03 . . .
3 71 1 20MAR2019 20MAR2019 1 0 1 2 2 D04 . . . .
3 71 1 20MAR2019 20MAR2019 1 0 1 2 2 D04 . . . .
4 23 . 02APR2019 02APR2019 . 0 2 1 5 E05 . . . .
4 23 1 02APR2019 02APR2019 1 0 2 1 5 E05 . . . .
5 45 99 11MAY2019 12MAY2019 0 1 1 2 3 F06 G07 . . .
6 62 2 25JUN2019 25JUN2019 1 0 3 1 1 H08 . . . .
7 29 1 14JUL2019 14JUL2019 1 0 2 . 4 I09 . . . .
8 80 1 30AUG2019 31AUG2019 0 0 1 2 2 J10 K11 L12 . .
;
run;

libname a2code "./a2code";
libname a2clean "./a2clean";
options nofmterr;

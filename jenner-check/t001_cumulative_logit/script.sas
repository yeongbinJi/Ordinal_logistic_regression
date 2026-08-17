/* Adapted from "누적 로짓 코드.sas" (cumulative logit / ordinal logistic
   regression code) in yeongbinJi/Ordinal_logistic_regression.
   The original script runs PROC LOGISTIC directly against a dataset
   imported from an SPSS .sav survey file that isn't part of the repo
   (the CLASS/MODEL variable names A-K and Q1-Q4/Q29 are the survey's
   item codes). This bundle supplies a small mock survey dataset with
   the same variable shape (binary indicators A-K, four-point Likert
   items Q1-Q4/Q29, ordinal outcome Y) so the two PROC LOGISTIC calls
   and the closing PROC PRINT run exactly as the author wrote them. */

data survey;
  input Y A B C D E F G H I J K Q29 Q3 Q2 Q1 Q4;
  datalines;
1 0 1 0 1 1 0 0 1 0 1 2 3 2 3 2
2 1 0 1 0 1 1 1 0 1 0 3 2 3 1 4
3 1 1 1 0 0 0 1 1 0 1 4 4 2 4 3
1 0 0 0 1 0 0 0 1 1 0 1 1 1 2 1
2 1 1 0 1 1 1 0 1 0 1 3 3 4 3 2
3 0 1 1 1 0 1 1 0 1 1 4 2 3 2 4
1 1 0 1 0 0 0 1 0 0 0 2 1 2 1 1
2 0 1 0 1 1 0 0 1 1 0 3 4 1 3 3
3 1 1 1 1 1 1 1 1 1 1 4 4 4 4 4
1 0 0 0 0 0 0 0 0 0 0 1 1 1 1 1
2 1 0 1 1 0 1 0 1 0 1 2 3 3 2 3
3 0 1 0 1 1 0 1 0 1 0 4 3 2 4 2
1 1 1 0 0 1 0 1 1 0 0 1 2 1 1 2
2 0 0 1 1 0 1 0 0 1 1 3 3 4 2 3
3 1 0 1 0 1 1 1 1 0 1 4 4 3 4 4
1 0 1 1 0 0 0 0 1 1 0 2 1 1 2 1
2 1 1 0 1 1 0 1 0 0 1 3 2 4 3 2
3 0 0 1 1 0 1 0 1 1 0 4 4 2 3 4
1 1 0 0 0 1 1 0 0 1 1 1 1 3 1 1
2 0 1 1 1 0 0 1 1 0 0 3 3 1 2 3
;
run;

PROC LOGISTIC data=survey;
  CLASS A B C D E F G H I J K Q29 Q3 Q2 Q1 Q4;
  MODEL Y=A B C D E F G H I J K Q29 Q3 Q2 Q1 Q4/SCALE=NONE AGGREGATE;
  OUTPUT OUT=prob pred=p;
RUN;

PROC LOGISTIC data=survey;
  CLASS A B C D  G I  K Q29 ;
  MODEL Y=A B C D  G  I  K Q29 /SCALE=NONE AGGREGATE;
  OUTPUT OUT=prob pred=p;
RUN;
PROC PRINT data=prob;
RUN;

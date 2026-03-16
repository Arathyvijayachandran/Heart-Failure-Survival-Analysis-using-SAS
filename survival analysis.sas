
PROC IMPORT DATAFILE="/home/u64088873/survival analysis/heart_failure_clinical_records_dataset.csv"
OUT=heart_data
DBMS=CSV
REPLACE;
GETNAMES=YES;
RUN;

PROC CONTENTS DATA=heart_data;
RUN;

PROC PRINT DATA=heart_data (OBS=10);
RUN;

PROC MEANS DATA=heart_data;
VAR age creatinine_phosphokinase ejection_fraction platelets serum_creatinine serum_sodium time;
RUN;

PROC FREQ DATA=heart_data;
TABLES anaemia diabetes smoking high_blood_pressure sex DEATH_EVENT;
RUN;

PROC TTEST DATA=heart_data;
CLASS DEATH_EVENT;
VAR age ejection_fraction serum_creatinine serum_sodium;
RUN;

PROC LIFETEST DATA=heart_data PLOTS=SURVIVAL;
TIME time*DEATH_EVENT(0);
RUN;


PROC LIFETEST DATA=heart_data PLOTS=SURVIVAL;
TIME time*DEATH_EVENT(0);
STRATA diabetes;
RUN;

PROC PHREG DATA=heart_data;
MODEL time*DEATH_EVENT(0) =
age
diabetes
smoking
ejection_fraction
serum_creatinine
high_blood_pressure;
RUN;













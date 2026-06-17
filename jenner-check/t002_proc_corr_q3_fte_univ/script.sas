/* Research Question 3 of 3 (from STAT697-01_s20-team-2_data_analysis_by_YX.sas):
   is there a relationship between average Estimated FTE and the average rate of
   students meeting UC/CSU entrance requirements? PROC SQL assembles q3 by joining
   the per-county FTE and university-rate columns, then PROC CORR reports both
   Pearson and Spearman coefficients. The analytic_file_raw_checked dataset
   (49 California counties) is supplied by autoexec.sas. */

/* derive q1 (FTE by county) and q2 (univ rate by county) from the analytic file */
proc sql;
    create table q1 as
        select Avg_Estimated_FTE, County
        from analytic_file_raw_checked;
    create table q2 as
        select Avg_Rate_of_Univ, County
        from analytic_file_raw_checked;
    create table q3 as
        select
             Avg_Rate_of_Univ
            ,q2.County
            ,Avg_Estimated_FTE
        from
             q1
            ,q2
        where
            q1.County = q2.County
        ;
quit;

title1 justify=left
'Correlation analysis between Avg_Estimated_FTE and Avg_Rate_of_Univ'
;

proc corr data=q3 noprob nosimple PEARSON SPEARMAN;
   var Avg_Estimated_FTE Avg_Rate_of_Univ;
run;

title;

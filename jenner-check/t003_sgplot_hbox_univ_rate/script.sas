/* Research Question 2 plot (from STAT697-01_s20-team-2_data_analysis_by_YX.sas):
   a horizontal box plot of Avg_Rate_of_Univ across all counties, illustrating the
   distribution and the Sierra outlier. PROC SQL builds q2 sorted by the rate, then
   PROC SGPLOT draws an HBOX categorized by County. The analytic_file_raw_checked
   dataset (49 California counties) is supplied by autoexec.sas. */

proc sql;
    create table q2 as
        select
            Avg_Rate_of_Univ
            ,County
        from
            analytic_file_raw_checked
        order by
            Avg_Rate_of_Univ desc
        ;
quit;

title1 justify=left
'Plots illustrating distribution of the value of Avg_Rate_of_Univ for all the counties'
;

footnote1 justify=left
"In the plot above, apart from the Sierra county, which is a suspicious outlier, most of the counties have the value of Avg_Rate_of_Univ between 0.2 and 0.6."
;

proc sgplot data=q2;
    hbox Avg_Rate_of_Univ / category=County;
run;

title;
footnote;

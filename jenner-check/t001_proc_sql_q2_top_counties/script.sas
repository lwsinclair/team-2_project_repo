/* Research Question 2 of 3 (from STAT697-01_s20-team-2_data_analysis_by_YX.sas):
   the top ten counties by average rate of students meeting UC/CSU entrance
   requirements. PROC SQL builds q2 sorted by Avg_Rate_of_Univ descending, then a
   second PROC SQL with OUTOBS=10 prints the leaders. The analytic_file_raw_checked
   dataset (49 California counties) is supplied by autoexec.sas. */

title1 justify=left
'Research Question 2 of 3: What are the top ten counties that have the highest percentage of graduates meeting UC/CSU entrance requirement out of all the students enrolled into Grade twelve?'
;

title2 justify=left
'Rationale: This would help identify counties with high percentage of students meeting UC/CSU entrance requirements'
;

/* From the table analytic_file_raw_checked, select the county name and the
   average rate of students meeting UC/CSU university requirement for each
   county, and sort by the value of Avg_Rate_of_Univ */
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

/* output first 10 rows of the above sorted data, addressing research question */
proc sql outobs=10;
    select
        *
    from
        q2
    ;
quit;

title;

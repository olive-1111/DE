SELECT 
    sd.skills,
    ROUND(MEDIAN(jpf.salary_year_avg), 0) AS median_salary,
    COUNT(jpf.salary_year_avg) AS demand_count,
    MEDIAN(jpf.salary_year_avg) * COUNT(jpf.salary_year_avg)
FROM job_postings_fact AS jpf 
INNER JOIN skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim AS sd 
    ON sjd.skill_id = sd.skill_id
WHERE 
    jpf.job_title_short = 'Data Engineer'
    AND jpf.job_work_from_home = True
GROUP BY 
    sd.skills 
HAVING 
    COUNT(jpf.*) > 100
ORDER BY 
    median_salary DESC
LIMIT 25;

(TERMINAL)

┌────────────┬───────────────┬──────────────┬────────────────────────────────────────────────────────────┐
│   skills   │ median_salary │ demand_count │ (median(jpf.salary_year_avg) * count(jpf.salary_year_avg)) │
│  varchar   │    double     │    int64     │                           double                           │
├────────────┼───────────────┼──────────────┼────────────────────────────────────────────────────────────┤
│ rust       │      210000.0 │           23 │                                                  4830000.0 │
│ terraform  │      184000.0 │          193 │                                                 35512000.0 │
│ golang     │      184000.0 │           39 │                                                  7176000.0 │
│ spring     │      175500.0 │           33 │                                                  5791500.0 │
│ neo4j      │      170000.0 │           11 │                                                  1870000.0 │
│ gdpr       │      169616.0 │           22 │                                                  3731541.0 │
│ zoom       │      168438.0 │           12 │                                                  2021250.0 │
│ graphql    │      167500.0 │           28 │                                                  4690000.0 │
│ mongo      │      162250.0 │           14 │                                                  2271500.0 │
│ fastapi    │      157500.0 │            3 │                                                   472500.0 │
│ django     │      155000.0 │            5 │                                                   775000.0 │
│ bitbucket  │      155000.0 │            9 │                                                  1395000.0 │
│ crystal    │      154224.0 │            3 │                                                   462670.5 │
│ c          │      151500.0 │           23 │                                                  3484500.0 │
│ atlassian  │      151500.0 │            9 │                                                  1363500.0 │
│ typescript │      151000.0 │           39 │                                                  5889000.0 │
│ kubernetes │      150500.0 │          147 │                                                 22123500.0 │
│ node       │      150000.0 │           22 │                                                  3300000.0 │
│ airflow    │      150000.0 │          386 │                                                 57900000.0 │
│ css        │      150000.0 │           13 │                                                  1950000.0 │
│ ruby       │      150000.0 │           48 │                                                  7200000.0 │
│ redis      │      149000.0 │           17 │                                                  2533000.0 │
│ vmware     │      148798.0 │            2 │                                                   297596.5 │
│ ansible    │      148798.0 │           14 │                                                  2083175.5 │
│ jupyter    │      147500.0 │           15 │                                                  2212500.0 │
└────────────┴───────────────┴──────────────┴────────────────────────────────────────────────────────────┘
  25 rows                                                                                      4 columns

SELECT 
    sd.skills,
    ROUND(MEDIAN(jpf.salary_year_avg), 0) AS median_salary,
    COUNT(jpf.*) AS demand_count,
    ROUND(LN(COUNT(jpf.*)), 1) AS ln_demand_count,
    ROUND((MEDIAN(jpf.salary_year_avg) * LN(COUNT(jpf.*)))/1_000_000, 2) AS optimal_score,
FROM job_postings_fact AS jpf 
INNER JOIN skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim AS sd 
    ON sjd.skill_id = sd.skill_id
WHERE 
    jpf.job_title_short = 'Data Engineer'
    AND jpf.job_work_from_home = True
GROUP BY 
    sd.skills 
HAVING 
    COUNT(jpf.*) > 100
ORDER BY 
    optimal_score DESC
LIMIT 25;

(TERMINAL)

┌────────────┬───────────────┬──────────────┬─────────────────┬───────────────┐
│   skills   │ median_salary │ demand_count │ ln_demand_count │ optimal_score │
│  varchar   │    double     │    int64     │     double      │    double     │
├────────────┼───────────────┼──────────────┼─────────────────┼───────────────┤
│ terraform  │      184000.0 │         3248 │             8.1 │          1.49 │
│ python     │      135000.0 │        28776 │            10.3 │          1.39 │
│ airflow    │      150000.0 │         9996 │             9.2 │          1.38 │
│ sql        │      130000.0 │        29221 │            10.3 │          1.34 │
│ aws        │      137320.0 │        17823 │             9.8 │          1.34 │
│ spark      │      140000.0 │        12799 │             9.5 │          1.32 │
│ kafka      │      145000.0 │         6415 │             8.8 │          1.27 │
│ kubernetes │      150500.0 │         4202 │             8.3 │          1.26 │
│ golang     │      184000.0 │          912 │             6.8 │          1.25 │
│ snowflake  │      135500.0 │         8639 │             9.1 │          1.23 │
│ azure      │      128000.0 │        14143 │             9.6 │          1.22 │
│ java       │      135000.0 │         7267 │             8.9 │           1.2 │
│ scala      │      137290.0 │         6304 │             8.7 │           1.2 │
│ databricks │      132750.0 │         8183 │             9.0 │           1.2 │
│ pyspark    │      140000.0 │         4898 │             8.5 │          1.19 │
│ gcp        │      136000.0 │         6446 │             8.8 │          1.19 │
│ git        │      140000.0 │         4641 │             8.4 │          1.18 │
│ hadoop     │      135000.0 │         5447 │             8.6 │          1.16 │
│ rust       │      210000.0 │          232 │             5.4 │          1.14 │
│ nosql      │      134415.0 │         4514 │             8.4 │          1.13 │
│ redshift   │      130000.0 │         5737 │             8.7 │          1.13 │
│ docker     │      135000.0 │         4316 │             8.4 │          1.13 │
│ pandas     │      140000.0 │         2929 │             8.0 │          1.12 │
│ mongodb    │      135750.0 │         3512 │             8.2 │          1.11 │
│ bigquery   │      135000.0 │         3523 │             8.2 │           1.1 │
└────────────┴───────────────┴──────────────┴─────────────────┴───────────────┘
  25 rows                                                           5 columns

SELECT 
    sd_skills,
    ROUND(MEDIAN(jpf.salary_year_avg), 0) AS median_salary,
    ROUND(LN(COUNT(jpf.*)) AS ln_demand_count,
    ROUND(MEDIAN(jpf.salary_year_avg) * LN(COUNT(jpf.salary_year_avg) AS optimal_score_double
FROM job_postings_fact AS jpf 
INNER JOIN skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim AS sd 
    ON sjd.skill_id = sd.skill_id
WHERE 
    jpf.job_title_short = 'Data Engineer'
    AND jpf.job_work_from_home = True
    AND jpf.salary_year_avg IS NOT NULL 
GROUP BY 
    sd.skills 
HAVING 
    COUNT(jpf.*) > 100
ORDER BY 
    optimal_score DESC
LIMIT 25;

(TERMINAL)

│   skills   │ median_salary │ ln_demand_count │ optimal_score_double │
│  varchar   │    double     │     double      │        double        │
├────────────┼───────────────┼─────────────────┼──────────────────────┤
│ terraform  │      184000.0 │             5.0 │             968335.0 │
│ python     │      135000.0 │             7.0 │             949404.0 │
│ aws        │      137320.0 │             7.0 │             914983.0 │
│ sql        │      130000.0 │             7.0 │             913666.0 │
│ airflow    │      150000.0 │             6.0 │             893376.0 │
│ spark      │      140000.0 │             6.0 │             870883.0 │
│ snowflake  │      135500.0 │             6.0 │             824141.0 │
│ kafka      │      145000.0 │             6.0 │             823129.0 │
│ azure      │      128000.0 │             6.0 │             788904.0 │
│ java       │      135000.0 │             6.0 │             771354.0 │
│ scala      │      137290.0 │             6.0 │             756387.0 │
│ kubernetes │      150500.0 │             5.0 │             751060.0 │
│ git        │      140000.0 │             5.0 │             747255.0 │
│ databricks │      132750.0 │             6.0 │             741209.0 │
│ redshift   │      130000.0 │             6.0 │             729707.0 │
│ gcp        │      136000.0 │             5.0 │             717824.0 │
│ hadoop     │      135000.0 │             5.0 │             713916.0 │
│ nosql      │      134415.0 │             5.0 │             707385.0 │
│ pyspark    │      140000.0 │             5.0 │             703343.0 │
│ docker     │      135000.0 │             5.0 │             670925.0 │
│ mongodb    │      135750.0 │             5.0 │             666893.0 │
│ go         │      140000.0 │             5.0 │             661834.0 │
│ r          │      134775.0 │             5.0 │             659097.0 │
│ github     │      135000.0 │             5.0 │             653965.0 │
│ bigquery   │      135000.0 │             5.0 │             649645.0 │
└────────────┴───────────────┴─────────────────┴──────────────────────┘
  25 rows                                                   4 columns
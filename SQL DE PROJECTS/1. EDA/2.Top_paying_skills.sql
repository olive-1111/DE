SELECT 
    sd.skills,
    MEDIAN (jpf.salary_year_avg) AS median_salary,
    COUNT(jpf.*) AS demand_count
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
ORDER BY 
    demand_count DESC
LIMIT 25;

(TERMINAL)
┌────────────┬───────────────┬──────────────┐
│   skills   │ median_salary │ demand_count │
│  varchar   │    double     │    int64     │
├────────────┼───────────────┼──────────────┤
│ sql        │      130000.0 │        29221 │
│ python     │      135000.0 │        28776 │
│ aws        │   137320.3125 │        17823 │
│ azure      │      128000.0 │        14143 │
│ spark      │      140000.0 │        12799 │
│ airflow    │      150000.0 │         9996 │
│ snowflake  │      135500.0 │         8639 │
│ databricks │      132750.0 │         8183 │
│ java       │      135000.0 │         7267 │
│ gcp        │      136000.0 │         6446 │
│ kafka      │      145000.0 │         6415 │
│ scala      │ 137290.484375 │         6304 │
│ redshift   │      130000.0 │         5737 │
│ hadoop     │      135000.0 │         5447 │
│ pyspark    │      140000.0 │         4898 │
│ git        │      140000.0 │         4641 │
│ power bi   │      120000.0 │         4600 │
│ nosql      │      134415.0 │         4514 │
│ tableau    │      115000.0 │         4402 │
│ docker     │      135000.0 │         4316 │
│ kubernetes │      150500.0 │         4202 │
│ sql server │      120000.0 │         3931 │
│ bigquery   │      135000.0 │         3523 │
│ mongodb    │      135750.0 │         3512 │
│ postgresql │      122500.0 │         3360 │
└────────────┴───────────────┴──────────────┘
  25 rows                         3 columns

SELECT 
    sd_skills,
    ROUND (MEDIAN(jpf.salary_year_avg), 0) AS median_salary
    COUNT(jpf.*) AS demand_count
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

┌────────────┬───────────────┬──────────────┐
│   skills   │ median_salary │ demand_count │
│  varchar   │    double     │    int64     │
├────────────┼───────────────┼──────────────┤
│ rust       │      210000.0 │          232 │
│ terraform  │      184000.0 │         3248 │
│ golang     │      184000.0 │          912 │
│ spring     │      175500.0 │          364 │
│ neo4j      │      170000.0 │          277 │
│ gdpr       │      169616.0 │          582 │
│ zoom       │      168438.0 │          127 │
│ graphql    │      167500.0 │          445 │
│ mongo      │      162250.0 │          265 │
│ fastapi    │      157500.0 │          204 │
│ bitbucket  │      155000.0 │          478 │
│ django     │      155000.0 │          265 │
│ crystal    │      154224.0 │          129 │
│ atlassian  │      151500.0 │          249 │
│ c          │      151500.0 │          444 │
│ typescript │      151000.0 │          388 │
│ kubernetes │      150500.0 │         4202 │
│ node       │      150000.0 │          179 │
│ css        │      150000.0 │          262 │
│ ruby       │      150000.0 │          736 │
│ airflow    │      150000.0 │         9996 │
│ redis      │      149000.0 │          605 │
│ vmware     │      148798.0 │          136 │
│ ansible    │      148798.0 │          475 │
│ jupyter    │      147500.0 │          400 │
└────────────┴───────────────┴──────────────┘
  25 rows                         3 columns
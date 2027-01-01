SELECT CHAR_LENGTH('SQL');

(TERMINAL)

┌────────────────────┐
│ char_length('SQL') │
│       int64        │
├────────────────────┤
│                  3 │
└────────────────────┘

SELECT LOWER('SQL');

(TERMINAL)

┌──────────────┐
│ lower('SQL') │
│   varchar    │
├──────────────┤
│ sql          │
└──────────────┘

SELECT UPPER('SQL');

(TERMINAL)

┌──────────────┐
│ upper('SQL') │
│   varchar    │
├──────────────┤
│ SQL          │
└──────────────┘

SELECT UPPER('Sql');

(TERMINAL)

┌──────────────┐
│ upper('Sql') │
│   varchar    │
├──────────────┤
│ SQL          │
└──────────────┘

SELECT LEFT('SQL', 2);

(TERMINAL)

┌──────────────────┐
│ "left"('SQL', 2) │
│     varchar      │
├──────────────────┤
│ SQ               │
└──────────────────┘

SELECT RIGHT('SQL', 2);

(TERMINAL)

┌───────────────────┐
│ "right"('SQL', 2) │
│      varchar      │
├───────────────────┤
│ QL                │
└───────────────────┘

SELECT SUBSTRING('SQL', 2, 2); 

(TERMINAL)

┌───────────────────────────────┐
│ main."substring"('SQL', 2, 2) │
│            varchar            │
├───────────────────────────────┤
│ QL                            │
└───────────────────────────────┘

SELECT SUBSTRING('SQL', 2, 1);

(TERMINAL)

┌───────────────────────────────┐
│ main."substring"('SQL', 2, 1) │
│            varchar            │
├───────────────────────────────┤
│ Q                             │

SELECT CONCAT('SQL', '-', 'Functions'); 

(TERMINAL)

┌─────────────────────────────────┐
│ concat('SQL', '-', 'Functions') │
│             varchar             │
├─────────────────────────────────┤
│ SQL-Functions                   │

SELECT 'SQL' || '-' || 'Functions';

(TERMINAL)

┌─────────────────────────────────┐
│ (('SQL' || '-') || 'Functions') │
│             varchar             │
├─────────────────────────────────┤
│ SQL-Functions                   │
└─────────────────────────────────┘

SELECT ' SQL ';  

(TERMINAL)

┌─────────┐
│ ' SQL ' │
│ varchar │
├─────────┤
│  SQL    │
└─────────┘

SELECT TRIM(' SQL ');

(TERMINAL)

┌──────────────────────┐
│ main."trim"(' SQL ') │
│       varchar        │
├──────────────────────┤
│ SQL                  │
└──────────────────────┘

SELECT REPLACE('SQL', 'Q', '_');

(TERMINAL)

┌────────────────────────────┐
│ "replace"('SQL', 'Q', '_') │
│          varchar           │
├────────────────────────────┤
│ S_L                        │
└────────────────────────────┘

SELECT REGEXP_REPLACE('data.nerd@gmail.com', '^.*(@)', '\1');

(TERMINAL)

┌───────────────────────────────────────────────────────┐
│ regexp_replace('data.nerd@gmail.com', '^.*(@)', '\1') │
│                        varchar                        │
├───────────────────────────────────────────────────────┤
│ @gmail.com                                            │
└───────────────────────────────────────────────────────┘

WITH title_lower AS (
    SELECT 
        job_title,
        LOWER(TRIM(job_title)) AS job_title_clean
    FROM    job_postings_fact
)

SELECT
    job_title,
    CASE
      WHEN job_title_clean LIKE '%data%'
       AND job_title_clean LIKE '%analyst%' THEN 'Data Analyst'
      WHEN job_title_clean LIKE '%data%'
       AND job_title_clean LIKE '%scientist%' THEN 'Data Scientist'
      WHEN job_title_clean LIKE '%data%'
       AND job_title_clean LIKE '%engineer%' THEN 'Data Engineer'
      ELSE 'Other'
    END AS job_title_category
FROM title_lower
ORDER BY RANDOM()
LIMIT 30;

(TERMINAL)

───────────────────────────────────────────────────────────────────────────┬────────────────────┐
│                                 job_title                                 │ job_title_category │
│                                  varchar                                  │      varchar       │
├───────────────────────────────────────────────────────────────────────────┼────────────────────┤
│ Transportation Planner Series (Data Analyst-Planning and Performance)     │ Data Analyst       │
│ Data Scientist Principal                                                  │ Data Scientist     │
│ Software Developer and Data Analyst Positions                             │ Data Analyst       │
│ Senior Data Analytics Expert                                              │ Other              │
│ engineer                                                                  │ Other              │
│ Lead Data Engineer                                                        │ Data Engineer      │
│ Big Data/Cloud Software Engineer ll                                       │ Data Engineer      │
│ Mgmt Analyst                                                              │ Other              │
│ Engineer - Goals                                                          │ Other              │
│ Health Care Data Analyst                                                  │ Data Analyst       │
│ Data Engineer | Stockholm/hybrid                                          │ Data Engineer      │
│ Electrical Engineer for Power Management                                  │ Other              │
│ Data Analyst I                                                            │ Data Analyst       │
│ Data Manager                                                              │ Other              │
│ Cloud Data Engineer                                                       │ Data Engineer      │
│ Data Analyst                                                              │ Data Analyst       │
│ Zone It Solutions | Big Data Solution Engineer                            │ Data Engineer      │
│ Data Scientist - Ingénieur en Intelligence Artificielle                   │ Data Scientist     │
│ Senior Manager, Data Platform Engineering - 12-month contract 3 Days Left │ Data Engineer      │
│ Data engineer                                                             │ Data Engineer      │
│ Senior AI Engineer                                                        │ Other              │
│ Regional Planning Data Analyst II                                         │ Data Analyst       │
│ Revenue Operations Analyst                                                │ Other              │
│ Data Science Manager– Digital & Customer Interactions                     │ Other              │
│ Data Analyst                                                              │ Data Analyst       │
│ Data Analyst Supply Chain Specialist                                      │ Data Analyst       │
│ Senior Data Engineer                                                      │ Data Engineer      │
│ Senior Data Analytics Professional                                        │ Other              │
│ Data Analyst Con Tableau                                                  │ Data Analyst       │
│ Data Catalog Analyst                                                      │ Data Analyst       │
└───────────────────────────────────────────────────────────────────────────┴────────────────────┘
  30 rows                                                                              2 columns

SELECT NULLIF(10, 10);

(TERMINAL)

┌──────────────────┐
│ "nullif"(10, 10) │
│      int32       │
├──────────────────┤
│             NULL │
└──────────────────┘

SELECT NULLIF(10, 20);

(TERMINAL)

┌──────────────────┐
│ "nullif"(10, 20) │
│      int32       │
├──────────────────┤
│               10 │
└──────────────────┘

SELECT NULLIF(5 + 5, 20);

(TERMINAL)

┌───────────────────────┐
│ "nullif"((5 + 5), 20) │
│         int32         │
├───────────────────────┤
│                    10 │
└───────────────────────┘

SELECT 
    salary_year_avg,
    salary_hour_avg
FROM
    job_postings_fact
WHERE salary_hour_avg IS NOT NULL OR salary_year_avg IS NOT NULL
ORDER BY salary_year_avg
LIMIT 10;

(TERMINAL)

┌─────────────────┬─────────────────┐
│ salary_year_avg │ salary_hour_avg │
│     double      │     double      │
├─────────────────┼─────────────────┤
│         15000.0 │            NULL │
│         15000.0 │            NULL │
│         15000.0 │            NULL │
│         16500.0 │            NULL │
│         16800.0 │            NULL │
│         17772.0 │            NULL │
│         18000.0 │            NULL │
│         18000.0 │            NULL │
│         19000.0 │            NULL │
│         19200.0 │            NULL │
└─────────────────┴─────────────────┘
  10 rows                 2 columns

SELECT COALESCE (0, 1, 2);

(TERMINAL)

┌───────────────────┐
│ COALESCE(0, 1, 2) │
│       int32       │
├───────────────────┤
│                 0 │
└───────────────────┘

SELECT COALESCE (NULL, 1, 2); 

┌──────────────────────┐
│ COALESCE(NULL, 1, 2) │
│        int32         │
├──────────────────────┤
│                    1 │
└──────────────────────┘

SELECT COALESCE (NULL, NULL, 2);

(TERMINAL)

┌─────────────────────────┐
│ COALESCE(NULL, NULL, 2) │
│          int32          │
├─────────────────────────┤
│                       2 │
└─────────────────────────┘

SELECT 
    salary_year_avg,
    salary_hour_avg,
    COALESCE(salary_year_avg, salary_hour_avg * 2080)
FROM
    job_postings_fact
WHERE salary_hour_avg IS NOT NULL OR salary_year_avg IS NOT NULL
ORDER BY salary_year_avg
LIMIT 10;

(TERMINAL)

─────────────────┬─────────────────┬─────────────────────────────────────────────────────┐
│ salary_year_avg │ salary_hour_avg │ COALESCE(salary_year_avg, (salary_hour_avg * 2080)) │
│     double      │     double      │                       double                        │
├─────────────────┼─────────────────┼─────────────────────────────────────────────────────┤
│         15000.0 │            NULL │                                             15000.0 │
│         15000.0 │            NULL │                                             15000.0 │
│         15000.0 │            NULL │                                             15000.0 │
│         16500.0 │            NULL │                                             16500.0 │
│         16800.0 │            NULL │                                             16800.0 │
│         17772.0 │            NULL │                                             17772.0 │
│         18000.0 │            NULL │                                             18000.0 │
│         18000.0 │            NULL │                                             18000.0 │
│         19000.0 │            NULL │                                             19000.0 │
│         19200.0 │            NULL │                                             19200.0 │
└─────────────────┴─────────────────┴─────────────────────────────────────────────────────┘
  10 rows                                                                       3 columns

SELECT 
    job_title_short,
    salary_year_avg,
    salary_hour_avg,
    COALESCE(salary_year_avg, salary_hour_avg * 2080) AS standardized_salary,
    CASE
      WHEN COALESCE(salary_year_avg, salary_hour_avg * 2080) IS NULL THEN 'Missing',
      WHEN COALESCE(salary_year_avg, salary_hour_avg * 2080) < 75000 THEN 'Low',
      WHEN COALESCE(salary_year_avg, salary_hour_avg * 2080) < 150000 THEN 'Mid'
      ELSE 'High'
    END AS salary_bucket
FROM
    job_postings_fact
ORDER BY standardized_salary DESC;

(TERMINAL)

┌───────────────────────────┬─────────────────┬─────────────────┬─────────────────────┬───────────────┐
│      job_title_short      │ salary_year_avg │ salary_hour_avg │ standardized_salary │ salary_bucket │
│          varchar          │     double      │     double      │       double        │    varchar    │
├───────────────────────────┼─────────────────┼─────────────────┼─────────────────────┼───────────────┤
│ Data Scientist            │        960000.0 │            NULL │            960000.0 │ High          │
│ Data Scientist            │        920000.0 │            NULL │            920000.0 │ High          │
│ Senior Data Scientist     │        890000.0 │            NULL │            890000.0 │ High          │
│ Machine Learning Engineer │        875000.0 │            NULL │            875000.0 │ High          │
│ Data Scientist            │        870000.0 │            NULL │            870000.0 │ High          │
│ Data Scientist            │        850000.0 │            NULL │            850000.0 │ High          │
│ Data Analyst              │            NULL │           391.0 │            813280.0 │ High          │
│ Senior Data Engineer      │        800000.0 │            NULL │            800000.0 │ High          │
│ Machine Learning Engineer │        800000.0 │            NULL │            800000.0 │ High          │
│ Data Scientist            │        680000.0 │            NULL │            680000.0 │ High          │
│ Data Analyst              │        650000.0 │            NULL │            650000.0 │ High          │
│ Data Scientist            │        640000.0 │            NULL │            640000.0 │ High          │
│ Data Engineer             │        640000.0 │            NULL │            640000.0 │ High          │
│ Data Scientist            │        585000.0 │            NULL │            585000.0 │ High          │
│ Data Scientist            │        550000.0 │            NULL │            550000.0 │ High          │
│ Data Engineer             │        525000.0 │            NULL │            525000.0 │ High          │
│ Data Scientist            │        525000.0 │            NULL │            525000.0 │ High          │
│ Data Scientist            │            NULL │           250.0 │            520000.0 │ High          │
│ Data Analyst              │            NULL │           242.5 │            504400.0 │ High          │
│ Data Scientist            │            NULL │           237.5 │            494000.0 │ High          │
│       ·                   │              ·  │              ·  │                  ·  │  ·            │
│       ·                   │              ·  │              ·  │                  ·  │  ·            │
│       ·                   │              ·  │              ·  │                  ·  │  ·            │
│ Data Engineer             │            NULL │            NULL │                NULL │ Missing       │
│ Data Analyst              │            NULL │            NULL │                NULL │ Missing       │
│ Data Scientist            │            NULL │            NULL │                NULL │ Missing       │
│ Senior Data Analyst       │            NULL │            NULL │                NULL │ Missing       │
│ Software Engineer         │            NULL │            NULL │                NULL │ Missing       │
│ Data Engineer             │            NULL │            NULL │                NULL │ Missing       │
│ Data Analyst              │            NULL │            NULL │                NULL │ Missing       │
│ Data Scientist            │            NULL │            NULL │                NULL │ Missing       │
│ Data Analyst              │            NULL │            NULL │                NULL │ Missing       │
│ Data Analyst              │            NULL │            NULL │                NULL │ Missing       │
│ Senior Data Engineer      │            NULL │            NULL │                NULL │ Missing       │
│ Data Engineer             │            NULL │            NULL │                NULL │ Missing       │
│ Data Engineer             │            NULL │            NULL │                NULL │ Missing       │
│ Data Engineer             │            NULL │            NULL │                NULL │ Missing       │
│ Senior Data Engineer      │            NULL │            NULL │                NULL │ Missing       │
│ Data Analyst              │            NULL │            NULL │                NULL │ Missing       │
│ Data Scientist            │            NULL │            NULL │                NULL │ Missing       │
│ Data Analyst              │            NULL │            NULL │                NULL │ Missing       │
│ Data Engineer             │            NULL │            NULL │                NULL │ Missing       │
│ Software Engineer         │            NULL │            NULL │                NULL │ Missing       │
└───────────────────────────┴─────────────────┴─────────────────┴─────────────────────┴───────────────┘
  1.62 million rows (40 shown, 1615930 total)        use .last to show entire result        5 columns

-- Subquery
SELECT *
FROM (
    SELECT *
    FROM job_postings_fact
)
LIMIT 10;

(TERMINAL)

┌────────┬────────────┬─────────────────────┬───────────────────────────┬───┬───────────────┬─────────────┬─────────────────┬─────────────────┐
│ job_id │ company_id │   job_title_short   │         job_title         │ … │  job_country  │ salary_rate │ salary_year_avg │ salary_hour_avg │
│ int32  │   int32    │       varchar       │          varchar          │ … │    varchar    │   varchar   │     double      │     double      │
├────────┼────────────┼─────────────────────┼───────────────────────────┼───┼───────────────┼─────────────┼─────────────────┼─────────────────┤
│   4593 │       4593 │ Data Analyst        │ Data Analyst              │ … │ United States │ NULL        │            NULL │            NULL │
│   4594 │       4594 │ Data Analyst        │ Data Analyst              │ … │ United States │ NULL        │            NULL │            NULL │
│   4595 │       4595 │ Data Analyst        │ Data Analyst              │ … │ United States │ NULL        │            NULL │            NULL │
│   4596 │       4596 │ Senior Data Analyst │ Senior Data Analyst / Pl… │ … │ United States │ NULL        │            NULL │            NULL │
│   4597 │       4597 │ Data Analyst        │ Data Analyst              │ … │ United States │ NULL        │            NULL │            NULL │
│   4598 │       4598 │ Data Analyst        │ Jr. Data Analyst          │ … │ United States │ NULL        │            NULL │            NULL │
│   4599 │       4599 │ Data Analyst        │ Data Analyst              │ … │ United States │ NULL        │            NULL │            NULL │
│   4600 │       4600 │ Data Analyst        │ Loyalty Data Analyst III  │ … │ United States │ NULL        │            NULL │            NULL │
│   4601 │       4601 │ Senior Data Analyst │ Senior data analyst       │ … │ United States │ NULL        │            NULL │            NULL │
│   4602 │       4602 │ Business Analyst    │ Business Analyst - Taxon… │ … │ United States │ NULL        │            NULL │            NULL │
└────────┴────────────┴─────────────────────┴───────────────────────────┴───┴───────────────┴─────────────┴─────────────────┴─────────────────┘
  10 rows                                        use .last to show entire result                                         16 columns (8 shown)

SELECT *
FROM (
    SELECT *
    FROM job_postings_fact
    WHERE salary_year_avg IS NOT NULL
    OR salary_hour_avg IS NOT NULL
)
LIMIT 10;

(TERMINAL)

┌────────┬────────────┬──────────────────┬──────────────────────────────┬───┬───────────────┬─────────────┬─────────────────┬─────────────────┐
│ job_id │ company_id │ job_title_short  │          job_title           │ … │  job_country  │ salary_rate │ salary_year_avg │ salary_hour_avg │
│ int32  │   int32    │     varchar      │           varchar            │ … │    varchar    │   varchar   │     double      │     double      │
├────────┼────────────┼──────────────────┼──────────────────────────────┼───┼───────────────┼─────────────┼─────────────────┼─────────────────┤
│   4610 │       4610 │ Data Analyst     │ Data Analyst, Partner Opera… │ … │ United States │ hour        │            NULL │            20.0 │
│   4651 │       4651 │ Data Scientist   │ Data Scientist               │ … │ United States │ year        │        110000.0 │            NULL │
│   4699 │       4699 │ Data Engineer    │ Data Engineer                │ … │ Argentina     │ year        │         65000.0 │            NULL │
│   4804 │       4804 │ Business Analyst │ Hospitality Operations Anal… │ … │ United States │ year        │         90000.0 │            NULL │
│   4810 │       4810 │ Data Analyst     │ Data Analytics Professional  │ … │ United States │ year        │         55000.0 │            NULL │
│   4828 │       4828 │ Data Scientist   │ Data Scientist               │ … │ United States │ hour        │            NULL │            20.0 │
│   4833 │       4833 │ Data Scientist   │ Lead Data Scientist (Hybrid) │ … │ United States │ year        │        120531.0 │            NULL │
│   4846 │       4846 │ Data Engineer    │ Data Engineer - Revenue Pla… │ … │ United States │ year        │        300000.0 │            NULL │
│   5089 │       5089 │ Data Analyst     │ Junior Data Analyst          │ … │ Switzerland   │ year        │         51000.0 │            NULL │
│   5123 │       5123 │ Data Scientist   │ Data Science Manager         │ … │ United States │ year        │        133500.0 │            NULL │
└────────┴────────────┴──────────────────┴──────────────────────────────┴───┴───────────────┴─────────────┴─────────────────┴─────────────────┘
  10 rows                                        use .last to show entire result                                         16 columns (8 shown)

-- CTE
WITH valid_salaries AS (
    SELECT *
    FROM job_postings_fact
    WHERE salary_year_avg IS NOT NULL
      OR salary_hour_avg IS NOT NULL
)
SELECT * 
FROM valid_salaries;

(TERMINAL)

┌─────────┬────────────┬──────────────────────┬──────────────────────┬───┬───────────────┬─────────────┬─────────────────┬────────────────────┐
│ job_id  │ company_id │   job_title_short    │      job_title       │ … │  job_country  │ salary_rate │ salary_year_avg │  salary_hour_avg   │
│  int32  │   int32    │       varchar        │       varchar        │ … │    varchar    │   varchar   │     double      │       double       │
├─────────┼────────────┼──────────────────────┼──────────────────────┼───┼───────────────┼─────────────┼─────────────────┼────────────────────┤
│    4610 │       4610 │ Data Analyst         │ Data Analyst, Partn… │ … │ United States │ hour        │            NULL │               20.0 │
│    4651 │       4651 │ Data Scientist       │ Data Scientist       │ … │ United States │ year        │        110000.0 │               NULL │
│    4699 │       4699 │ Data Engineer        │ Data Engineer        │ … │ Argentina     │ year        │         65000.0 │               NULL │
│    4804 │       4804 │ Business Analyst     │ Hospitality Operati… │ … │ United States │ year        │         90000.0 │               NULL │
│    4810 │       4810 │ Data Analyst         │ Data Analytics Prof… │ … │ United States │ year        │         55000.0 │               NULL │
│    4828 │       4828 │ Data Scientist       │ Data Scientist       │ … │ United States │ hour        │            NULL │               20.0 │
│    4833 │       4833 │ Data Scientist       │ Lead Data Scientist… │ … │ United States │ year        │        120531.0 │               NULL │
│    4846 │       4846 │ Data Engineer        │ Data Engineer - Rev… │ … │ United States │ year        │        300000.0 │               NULL │
│    5089 │       5089 │ Data Analyst         │ Junior Data Analyst  │ … │ Switzerland   │ year        │         51000.0 │               NULL │
│    5123 │       5123 │ Data Scientist       │ Data Science Manager │ … │ United States │ year        │        133500.0 │               NULL │
│    5321 │       5321 │ Data Analyst         │ HR Data Analyst      │ … │ United States │ year        │         77500.0 │               NULL │
│    5325 │       5321 │ Data Scientist       │ Data Scientist       │ … │ United States │ year        │        125000.0 │               NULL │
│    5326 │       5321 │ Data Scientist       │ Staff Data Scientist │ … │ United States │ year        │        202500.0 │               NULL │
│    5330 │       5321 │ Data Engineer        │ Data Engineer        │ … │ United States │ year        │        165000.0 │               NULL │
│    5333 │       5321 │ Senior Data Engineer │ Senior Data Engineer │ … │ United States │ year        │        105000.0 │               NULL │
│    5369 │       5321 │ Data Engineer        │ Data Engineer - Spa… │ … │ United States │ year        │        175000.0 │               NULL │
│    5578 │       5578 │ Data Scientist       │ Director, Data Scie… │ … │ United States │ year        │        175000.0 │               NULL │
│    5720 │       5720 │ Data Analyst         │ Data Analyst         │ … │ United States │ hour        │            NULL │               15.0 │
│    6065 │       6065 │ Data Analyst         │ Retail Process Data… │ … │ United States │ hour        │            NULL │              35.75 │
│    6186 │       6186 │ Data Analyst         │ SHS DATA ANALYST     │ … │ United States │ year        │         81167.0 │               NULL │
│      ·  │         ·  │      ·               │        ·             │ … │ ·             │  ·          │              ·  │                 ·  │
│      ·  │         ·  │      ·               │        ·             │ … │ ·             │  ·          │              ·  │                 ·  │
│      ·  │         ·  │      ·               │        ·             │ … │ ·             │  ·          │              ·  │                 ·  │
│ 1620039 │    1620039 │ Data Analyst         │ Statistical Financi… │ … │ United States │ hour        │            NULL │               25.0 │
│ 1620098 │       4695 │ Data Analyst         │ Data Analyst, Techn… │ … │ United States │ year        │        162000.0 │               NULL │
│ 1620100 │     725432 │ Senior Data Analyst  │ Senior Systems Anal… │ … │ United States │ year        │        133120.0 │               NULL │
│ 1620105 │      20222 │ Data Scientist       │ Data Review Scienti… │ … │ United States │ year        │         45000.0 │               NULL │
│ 1620108 │     725432 │ Data Engineer        │ Sr. Data Engineer    │ … │ United States │ year        │    176938.65625 │               NULL │
│ 1620110 │     725432 │ Data Engineer        │ Sr. Data Engineer    │ … │ United States │ year        │    176938.65625 │               NULL │
│ 1620111 │     725432 │ Data Engineer        │ Sr. Data Engineer    │ … │ United States │ year        │    176938.65625 │               NULL │
│ 1620116 │     725432 │ Senior Data Engineer │ Senior Data Engineer │ … │ United States │ year        │        132704.0 │               NULL │
│ 1620117 │     968262 │ Data Engineer        │ Data Engineer IV     │ … │ United States │ year        │         95000.0 │               NULL │
│ 1620209 │     583107 │ Data Analyst         │ Data Analyst - II (… │ … │ United States │ year        │         92500.0 │               NULL │
│ 1620268 │       8438 │ Senior Data Analyst  │ Senior IT Data Anal… │ … │ United States │ year        │        170000.0 │               NULL │
│ 1620270 │       8809 │ Data Scientist       │ Data Scientist, Aut… │ … │ United States │ year        │        245000.0 │               NULL │
│ 1620309 │       5024 │ Data Engineer        │ Snowflake Data Engi… │ … │ United States │ hour        │            NULL │  47.01000213623047 │
│ 1620321 │    1482620 │ Data Analyst         │ Data Reporting Anal… │ … │ United States │ year        │         50000.0 │               NULL │
│ 1620328 │      12581 │ Data Analyst         │ Sr Marketing Data A… │ … │ United States │ hour        │            NULL │ 36.849998474121094 │
│ 1620330 │     985902 │ Data Engineer        │ Sr. Data Engineer -… │ … │ United States │ year        │        158000.0 │               NULL │
│ 1620383 │       5308 │ Data Scientist       │ Data Scientist III   │ … │ Japan         │ year        │        135000.0 │               NULL │
│ 1620402 │     324715 │ Senior Data Analyst  │ Senior Data Science… │ … │ United States │ year        │        105500.0 │               NULL │
│ 1620403 │     324715 │ Data Analyst         │ Data Reporting Anal… │ … │ United States │ year        │         70700.0 │               NULL │
│ 1620409 │     211679 │ Data Analyst         │ Portfolio Manager, … │ … │ United States │ year        │        108267.0 │               NULL │
└─────────┴────────────┴──────────────────────┴──────────────────────┴───┴───────────────┴─────────────┴─────────────────┴────────────────────┘
  77085 rows (40 shown)                                 use .last to show entire result                                  16 columns (8 shown)

SELECT *
FROM (
    SELECT *
    FROM job_postings_fact
    WHERE salary_year_avg IS NOT NULL
    OR salary_hour_avg IS NOT NULL
) AS valid_salaries
LIMIT 10;

(TERMINAL)

┌────────┬────────────┬──────────────────┬──────────────────────────────┬───┬───────────────┬─────────────┬─────────────────┬─────────────────┐
│ job_id │ company_id │ job_title_short  │          job_title           │ … │  job_country  │ salary_rate │ salary_year_avg │ salary_hour_avg │
│ int32  │   int32    │     varchar      │           varchar            │ … │    varchar    │   varchar   │     double      │     double      │
├────────┼────────────┼──────────────────┼──────────────────────────────┼───┼───────────────┼─────────────┼─────────────────┼─────────────────┤
│   4610 │       4610 │ Data Analyst     │ Data Analyst, Partner Opera… │ … │ United States │ hour        │            NULL │            20.0 │
│   4651 │       4651 │ Data Scientist   │ Data Scientist               │ … │ United States │ year        │        110000.0 │            NULL │
│   4699 │       4699 │ Data Engineer    │ Data Engineer                │ … │ Argentina     │ year        │         65000.0 │            NULL │
│   4804 │       4804 │ Business Analyst │ Hospitality Operations Anal… │ … │ United States │ year        │         90000.0 │            NULL │
│   4810 │       4810 │ Data Analyst     │ Data Analytics Professional  │ … │ United States │ year        │         55000.0 │            NULL │
│   4828 │       4828 │ Data Scientist   │ Data Scientist               │ … │ United States │ hour        │            NULL │            20.0 │
│   4833 │       4833 │ Data Scientist   │ Lead Data Scientist (Hybrid) │ … │ United States │ year        │        120531.0 │            NULL │
│   4846 │       4846 │ Data Engineer    │ Data Engineer - Revenue Pla… │ … │ United States │ year        │        300000.0 │            NULL │
│   5089 │       5089 │ Data Analyst     │ Junior Data Analyst          │ … │ Switzerland   │ year        │         51000.0 │            NULL │
│   5123 │       5123 │ Data Scientist   │ Data Science Manager         │ … │ United States │ year        │        133500.0 │            NULL │
└────────┴────────────┴──────────────────┴──────────────────────────────┴───┴───────────────┴─────────────┴─────────────────┴─────────────────┘
  10 rows                                        use .last to show entire result                                         16 columns (8 shown)

SELECT 
    job_title_short,
    (
        SELECT MEDIAN(salary_year_avg)
        FROM job_postings_fact
    )   AS market_median_salary
FROM job_postings_fact
LIMIT 10;

(TERMINAL)

┌─────────────────────┬──────────────────────┐
│   job_title_short   │ market_median_salary │
│       varchar       │        double        │
├─────────────────────┼──────────────────────┤
│ Data Analyst        │             116950.0 │
│ Data Analyst        │             116950.0 │
│ Data Analyst        │             116950.0 │
│ Senior Data Analyst │             116950.0 │
│ Data Analyst        │             116950.0 │
│ Data Analyst        │             116950.0 │
│ Data Analyst        │             116950.0 │
│ Data Analyst        │             116950.0 │
│ Senior Data Analyst │             116950.0 │
│ Business Analyst    │             116950.0 │
└─────────────────────┴──────────────────────┘
  10 rows                          2 columns

SELECT 
    job_title_short,
    salary_year_avg,
    (
        SELECT MEDIAN(salary_year_avg)
        FROM job_postings_fact
    )   AS market_median_salary
FROM job_postings_fact
WHERE salary_year_avg IS NOT NULL
LIMIT 10;

(TERMINAL)

┌──────────────────┬─────────────────┬──────────────────────┐
│ job_title_short  │ salary_year_avg │ market_median_salary │
│     varchar      │     double      │        double        │
├──────────────────┼─────────────────┼──────────────────────┤
│ Data Scientist   │        110000.0 │             116950.0 │
│ Data Engineer    │         65000.0 │             116950.0 │
│ Business Analyst │         90000.0 │             116950.0 │
│ Data Analyst     │         55000.0 │             116950.0 │
│ Data Scientist   │        120531.0 │             116950.0 │
│ Data Engineer    │        300000.0 │             116950.0 │
│ Data Analyst     │         51000.0 │             116950.0 │
│ Data Scientist   │        133500.0 │             116950.0 │
│ Data Analyst     │         77500.0 │             116950.0 │
│ Data Scientist   │        125000.0 │             116950.0 │
└──────────────────┴─────────────────┴──────────────────────┘
  10 rows                                         3 columns

SELECT 
    job_title_short,
    MEDIAN(salary_year_avg),
    (
        SELECT MEDIAN(salary_year_avg)
        FROM job_postings_fact
    )   AS market_median_salary
FROM job_postings_fact
WHERE salary_year_avg IS NOT NULL
GROUP BY job_title_short
LIMIT 10;

(TERMINAL)

┌───────────────────────────┬─────────────────────────┬──────────────────────┐
│      job_title_short      │ median(salary_year_avg) │ market_median_salary │
│          varchar          │         double          │        double        │
├───────────────────────────┼─────────────────────────┼──────────────────────┤
│ Senior Data Engineer      │                147500.0 │             116950.0 │
│ Machine Learning Engineer │                135000.0 │             116950.0 │
│ Senior Data Analyst       │                110000.0 │             116950.0 │
│ Cloud Engineer            │                120000.0 │             116950.0 │
│ Senior Data Scientist     │                156500.0 │             116950.0 │
│ Data Engineer             │                130000.0 │             116950.0 │
│ Data Scientist            │                125320.0 │             116950.0 │
│ Business Analyst          │                 91575.0 │             116950.0 │
│ Data Analyst              │                 90000.0 │             116950.0 │
│ Software Engineer         │                144000.0 │             116950.0 │
└───────────────────────────┴─────────────────────────┴──────────────────────┘
  10 rows                                                          3 columns

SELECT 
    job_title_short,
    MEDIAN(salary_year_avg) AS median_salary,
    (
        SELECT MEDIAN(salary_year_avg)
        FROM job_postings_fact
    )   AS market_median_salary
FROM (
    SELECT 
     job_title_short,
     salary_year_avg
    FROM job_postings_fact
    WHERE job_work_from_home = TRUE 
) AS clean_jobs
WHERE salary_year_avg IS NOT NULL
GROUP BY job_title_short
LIMIT 10;

(TERMINAL)

┌───────────────────────────┬───────────────┬──────────────────────┐
│      job_title_short      │ median_salary │ market_median_salary │
│          varchar          │    double     │        double        │
├───────────────────────────┼───────────────┼──────────────────────┤
│ Senior Data Scientist     │      160000.0 │             116950.0 │
│ Senior Data Engineer      │      145000.0 │             116950.0 │
│ Senior Data Analyst       │      105000.0 │             116950.0 │
│ Machine Learning Engineer │      138433.5 │             116950.0 │
│ Cloud Engineer            │      132000.0 │             116950.0 │
│ Data Analyst              │       87500.0 │             116950.0 │
│ Software Engineer         │      180000.0 │             116950.0 │
│ Business Analyst          │       90000.0 │             116950.0 │
│ Data Scientist            │      132500.0 │             116950.0 │
│ Data Engineer             │      135000.0 │             116950.0 │
└───────────────────────────┴───────────────┴──────────────────────┘
  10 rows                                                3 columns

SELECT 
    job_title_short,
    MEDIAN(salary_year_avg) AS median_salary,
    (
        SELECT MEDIAN(salary_year_avg)
        FROM job_postings_fact
        WHERE job_work_from_home = TRUE 
    )   AS market_remote_median_salary
FROM (
    SELECT 
     job_title_short,
     salary_year_avg
    FROM job_postings_fact
    WHERE job_work_from_home = TRUE 
) AS clean_jobs
WHERE salary_year_avg IS NOT NULL
GROUP BY job_title_short
HAVING MEDIAN(salary_year_avg) > ( 
    SELECT MEDIAN(salary_year_avg)
    FROM job_postings_fact
    WHERE job_work_from_home = TRUE 
)
LIMIT 10;

(TERMINAL)

┌───────────────────────────┬───────────────┬─────────────────────────────┐
│      job_title_short      │ median_salary │ market_remote_median_salary │
│          varchar          │    double     │           double            │
├───────────────────────────┼───────────────┼─────────────────────────────┤
│ Cloud Engineer            │      132000.0 │                    130000.0 │
│ Machine Learning Engineer │      138433.5 │                    130000.0 │
│ Senior Data Scientist     │      160000.0 │                    130000.0 │
│ Data Engineer             │      135000.0 │                    130000.0 │
│ Senior Data Engineer      │      145000.0 │                    130000.0 │
│ Software Engineer         │      180000.0 │                    130000.0 │
│ Data Scientist            │      132500.0 │                    130000.0 │

SELECT salary_year_avg
FROM job_postings_fact
WHERE job_work_from_home = TRUE;

(TERMINAL)

┌─────────────────┐
│ salary_year_avg │
│     double      │
├─────────────────┤
│            NULL │
│            NULL │
│            NULL │
│            NULL │
│            NULL │
│            NULL │
│            NULL │
│         90000.0 │
│            NULL │
│            NULL │
│            NULL │
│            NULL │
│            NULL │
│            NULL │
│            NULL │
│        202500.0 │
│            NULL │
│            NULL │
│            NULL │
│            NULL │
│              ·  │
│              ·  │
│              ·  │
│        138433.5 │
│            NULL │
│            NULL │
│            NULL │
│            NULL │
│            NULL │
│            NULL │
│        115000.0 │
│            NULL │
│            NULL │
│        102500.0 │
│        179126.5 │
│            NULL │
│            NULL │
│            NULL │
│            NULL │
│            NULL │
│            NULL │
│            NULL │
│            NULL │
└─────────────────┘
    144532 rows  
    (40 shown)   

SELECT 
    job_title_short,
    job_work_from_home,
    MEDIAN(salary_year_avg) AS market_median_salary
FROM job_postings_fact
WHERE job_country = 'United States'
GROUP BY 
    job_title_short,
    job_work_from_home;

(TERMINAL)

┌───────────────────────────┬────────────────────┬──────────────────────┐
│      job_title_short      │ job_work_from_home │ market_median_salary │
│          varchar          │      boolean       │        double        │
├───────────────────────────┼────────────────────┼──────────────────────┤
│ Software Engineer         │ false              │             150000.0 │
│ Data Analyst              │ true               │              90000.0 │
│ Software Engineer         │ true               │             122500.0 │
│ Machine Learning Engineer │ false              │             151250.0 │
│ Senior Data Scientist     │ true               │             160000.0 │
│ Data Scientist            │ true               │             135000.0 │
│ Senior Data Scientist     │ false              │             157500.0 │
│ Machine Learning Engineer │ true               │             168500.0 │
│ Senior Data Engineer      │ true               │             145000.0 │
│ Senior Data Analyst       │ false              │             110400.0 │
│ Business Analyst          │ false              │              95160.0 │
│ Data Engineer             │ true               │             135000.0 │
│ Cloud Engineer            │ false              │             135000.0 │
│ Senior Data Engineer      │ false              │             150000.0 │
│ Senior Data Analyst       │ true               │            107912.75 │
│ Data Engineer             │ false              │             130000.0 │
│ Business Analyst          │ true               │              90000.0 │
│ Cloud Engineer            │ true               │              51250.0 │
│ Data Analyst              │ false              │              90000.0 │
│ Data Scientist            │ false              │       127265.6328125 │
└───────────────────────────┴────────────────────┴──────────────────────┘
  20 rows                                                     3 columns

SELECT 
    job_title_short,
    job_work_from_home,
    MEDIAN(salary_year_avg)::INT AS market_median_salary
FROM job_postings_fact
WHERE job_country = 'United States'
GROUP BY 
    job_title_short,
    job_work_from_home;

(TERMINAL)

┌───────────────────────────┬────────────────────┬──────────────────────┐
│      job_title_short      │ job_work_from_home │ market_median_salary │
│          varchar          │      boolean       │        int32         │
├───────────────────────────┼────────────────────┼──────────────────────┤
│ Software Engineer         │ false              │               150000 │
│ Software Engineer         │ true               │               122500 │
│ Data Analyst              │ true               │                90000 │
│ Senior Data Analyst       │ false              │               110400 │
│ Senior Data Engineer      │ true               │               145000 │
│ Senior Data Scientist     │ false              │               157500 │
│ Machine Learning Engineer │ true               │               168500 │
│ Data Scientist            │ true               │               135000 │
│ Machine Learning Engineer │ false              │               151250 │
│ Senior Data Scientist     │ true               │               160000 │
│ Senior Data Engineer      │ false              │               150000 │
│ Senior Data Analyst       │ true               │               107913 │
│ Data Engineer             │ true               │               135000 │
│ Business Analyst          │ false              │                95160 │
│ Cloud Engineer            │ false              │               135000 │
│ Data Engineer             │ false              │               130000 │
│ Cloud Engineer            │ true               │                51250 │
│ Business Analyst          │ true               │                90000 │
│ Data Scientist            │ false              │               127266 │
│ Data Analyst              │ false              │                90000 │
└───────────────────────────┴────────────────────┴──────────────────────┘
  20 rows                                                     3 columns

WITH title_median AS (
    SELECT 
    job_title_short,
    job_work_from_home,
    MEDIAN(salary_year_avg)::INT AS market_median_salary
    FROM job_postings_fact
    WHERE job_country = 'United States'
    GROUP BY 
    job_title_short,
    job_work_from_home
)
SELECT * 
FROM title_median;

(TERMINAL)

┌───────────────────────────┬────────────────────┬──────────────────────┐
│      job_title_short      │ job_work_from_home │ market_median_salary │
│          varchar          │      boolean       │        int32         │
├───────────────────────────┼────────────────────┼──────────────────────┤
│ Data Analyst              │ true               │                90000 │
│ Software Engineer         │ true               │               122500 │
│ Software Engineer         │ false              │               150000 │
│ Senior Data Scientist     │ false              │               157500 │
│ Machine Learning Engineer │ true               │               168500 │
│ Senior Data Analyst       │ false              │               110400 │
│ Senior Data Engineer      │ true               │               145000 │
│ Data Engineer             │ true               │               135000 │
│ Business Analyst          │ false              │                95160 │
│ Cloud Engineer            │ false              │               135000 │
│ Machine Learning Engineer │ false              │               151250 │
│ Senior Data Scientist     │ true               │               160000 │
│ Data Scientist            │ true               │               135000 │
│ Senior Data Engineer      │ false              │               150000 │
│ Senior Data Analyst       │ true               │               107913 │
│ Data Analyst              │ false              │                90000 │
│ Data Engineer             │ false              │               130000 │
│ Cloud Engineer            │ true               │                51250 │
│ Business Analyst          │ true               │                90000 │
│ Data Scientist            │ false              │               127266 │
└───────────────────────────┴────────────────────┴──────────────────────┘
  20 rows                                                     3 columns

WITH title_median AS (
    SELECT
        job_title_short,
        job_work_from_home,
        MEDIAN(salary_year_avg)::INT AS market_median_salary
    FROM job_postings_fact
    WHERE job_country = 'United States'
    GROUP BY
        job_title_short,
        job_work_from_home
)
SELECT
    r.job_title_short,
    r.market_median_salary
FROM title_median AS r
WHERE r.job_work_from_home = TRUE;

(TERMINAL)

┌───────────────────────────┬──────────────────────┐
│      job_title_short      │ market_median_salary │
│          varchar          │        int32         │
├───────────────────────────┼──────────────────────┤
│ Senior Data Scientist     │               160000 │
│ Machine Learning Engineer │               168500 │
│ Senior Data Engineer      │               145000 │
│ Data Engineer             │               135000 │
│ Senior Data Analyst       │               107913 │
│ Data Analyst              │                90000 │
│ Cloud Engineer            │                51250 │
│ Business Analyst          │                90000 │
│ Software Engineer         │               122500 │
│ Data Scientist            │               135000 │
└───────────────────────────┴──────────────────────┘
  10 rows                                2 columns

WITH title_median AS (
    SELECT
        job_title_short,
        job_work_from_home,
        MEDIAN(salary_year_avg)::INT AS market_median_salary
    FROM job_postings_fact
    WHERE job_country = 'United States'
    GROUP BY
        job_title_short,
        job_work_from_home
)
SELECT
    r.job_title_short,
    r.market_median_salary AS remote_median_salary,
    o.market_median_salary AS onsite_median_salary
FROM title_median AS r
INNER JOIN title_median AS o
    ON r.job_title_short = o.job_title_short
WHERE r.job_work_from_home = TRUE
  AND o.job_work_from_home = FALSE;

(TERMINAL)

┌───────────────────────────┬──────────────────────┬──────────────────────┐
│      job_title_short      │ remote_median_salary │ onsite_median_salary │
│          varchar          │        int32         │        int32         │
├───────────────────────────┼──────────────────────┼──────────────────────┤
│ Data Analyst              │                90000 │                90000 │
│ Senior Data Scientist     │               160000 │               157500 │
│ Machine Learning Engineer │               168500 │               151250 │
│ Senior Data Analyst       │               107913 │               110400 │
│ Data Engineer             │               135000 │               130000 │
│ Software Engineer         │               122500 │               150000 │
│ Data Scientist            │               135000 │               127266 │
│ Senior Data Engineer      │               145000 │               150000 │
│ Cloud Engineer            │                51250 │               135000 │
│ Business Analyst          │                90000 │                95160 │
└───────────────────────────┴──────────────────────┴──────────────────────┘
  10 rows                                                       3 columns

WITH title_median AS (
    SELECT 
    job_title_short,
    job_work_from_home,
    MEDIAN(salary_year_avg)::INT AS median_salary
    FROM job_postings_fact
    WHERE job_country = 'United States'
    GROUP BY 
    job_title_short,
    job_work_from_home
)
SELECT 
    r.job_title_short,
    r.median_salary AS remote_median_salary,
    o.median_salary AS onsite_median_salary,
    (r.median_salary - o.median_salary) AS remote_premium 
FROM title_median AS r 
INNER JOIN title_median AS o 
    ON r.job_title_short = o.job_title_short
WHERE r.job_work_from_home = TRUE
    AND o.job_work_from_home = FALSE
ORDER BY remote_premium DESC;

(TERMINAL)

┌───────────────────────────┬──────────────────────┬──────────────────────┬────────────────┐
│      job_title_short      │ remote_median_salary │ onsite_median_salary │ remote_premium │
│          varchar          │        int32         │        int32         │     int32      │
├───────────────────────────┼──────────────────────┼──────────────────────┼────────────────┤
│ Machine Learning Engineer │               168500 │               151250 │          17250 │
│ Data Scientist            │               135000 │               127266 │           7734 │
│ Data Engineer             │               135000 │               130000 │           5000 │
│ Senior Data Scientist     │               160000 │               157500 │           2500 │
│ Data Analyst              │                90000 │                90000 │              0 │
│ Senior Data Analyst       │               107913 │               110400 │          -2487 │
│ Senior Data Engineer      │               145000 │               150000 │          -5000 │
│ Business Analyst          │                90000 │                95160 │          -5160 │
│ Software Engineer         │               122500 │               150000 │         -27500 │
│ Cloud Engineer            │                51250 │               135000 │         -83750 │
└───────────────────────────┴──────────────────────┴──────────────────────┴────────────────┘
  10 rows                                                                        4 columns

SELECT range(10);

(TERMINAL)

┌────────────────────────────────┐
│          "range"(10)           │
│            int64[]             │
├────────────────────────────────┤
│ [0, 1, 2, 3, 4, 5, 6, 7, 8, 9] │
└────────────────────────────────┘

SELECT range(3);

(TERMINAL)

┌────────────┐
│ "range"(3) │
│  int64[]   │
├────────────┤
│ [0, 1, 2]  │
└────────────┘

SELECT *
FROM range(3) AS src;

(TERMINAL)

┌───────┐
│ range │
│ int64 │
├───────┤
│     0 │
│     1 │
│     2 │
└───────┘

SELECT *
FROM range(3) AS src(key);

(TERMINAL)

┌───────┐
│  key  │
│ int64 │
├───────┤
│     0 │
│     1 │
│     2 │
└───────┘

SELECT *
FROM range(2) AS tgt(key);

(TERMINAL)
┌───────┐
│  key  │
│ int64 │
├───────┤
│     0 │
│     1 │
└───────┘

SELECT *
FROM range(3) AS src(key)
WHERE EXISTS (
    SELECT 1
    FROM range(2) AS tgt(key)
    WHERE tgt.key = src.key
);

(TERMINAL)

┌───────┐
│  key  │
│ int64 │
├───────┤
│     0 │
│     1 │
└───────┘

SELECT *
FROM range(3) AS src(key)
WHERE NOT EXISTS (
    SELECT 'DATA NERD'
    FROM range(2) AS tgt(key)
    WHERE tgt.key = src.key
);

(TERMINAL)

┌───────┐
│  key  │
│ int64 │
├───────┤
│     2 │
└───────┘

SELECT *
FROM job_postings_fact
ORDER BY job_id
LIMIT 10;

(TERMINAL)

┌────────┬────────────┬─────────────────────┬───────────────────────────┬───┬───────────────┬─────────────┬─────────────────┬─────────────────┐
│ job_id │ company_id │   job_title_short   │         job_title         │ … │  job_country  │ salary_rate │ salary_year_avg │ salary_hour_avg │
│ int32  │   int32    │       varchar       │          varchar          │ … │    varchar    │   varchar   │     double      │     double      │
├────────┼────────────┼─────────────────────┼───────────────────────────┼───┼───────────────┼─────────────┼─────────────────┼─────────────────┤
│   4593 │       4593 │ Data Analyst        │ Data Analyst              │ … │ United States │ NULL        │            NULL │            NULL │
│   4594 │       4594 │ Data Analyst        │ Data Analyst              │ … │ United States │ NULL        │            NULL │            NULL │
│   4595 │       4595 │ Data Analyst        │ Data Analyst              │ … │ United States │ NULL        │            NULL │            NULL │
│   4596 │       4596 │ Senior Data Analyst │ Senior Data Analyst / Pl… │ … │ United States │ NULL        │            NULL │            NULL │
│   4597 │       4597 │ Data Analyst        │ Data Analyst              │ … │ United States │ NULL        │            NULL │            NULL │
│   4598 │       4598 │ Data Analyst        │ Jr. Data Analyst          │ … │ United States │ NULL        │            NULL │            NULL │
│   4599 │       4599 │ Data Analyst        │ Data Analyst              │ … │ United States │ NULL        │            NULL │            NULL │
│   4600 │       4600 │ Data Analyst        │ Loyalty Data Analyst III  │ … │ United States │ NULL        │            NULL │            NULL │
│   4601 │       4601 │ Senior Data Analyst │ Senior data analyst       │ … │ United States │ NULL        │            NULL │            NULL │
│   4602 │       4602 │ Business Analyst    │ Business Analyst - Taxon… │ … │ United States │ NULL        │            NULL │            NULL │
└────────┴────────────┴─────────────────────┴───────────────────────────┴───┴───────────────┴─────────────┴─────────────────┴─────────────────┘
  10 rows                                        use .last to show entire result                                         16 columns (8 shown)

SELECT *
FROM skills_job_dim
ORDER BY job_id 
LIMIT 40;

(TERMINAL)

┌──────────┬────────┐
│ skill_id │ job_id │
│  int32   │ int32  │
├──────────┼────────┤
│       73 │   4593 │
│      234 │   4593 │
│      233 │   4593 │
│      182 │   4593 │
│        0 │   4593 │
│       73 │   4594 │
│       74 │   4594 │
│        0 │   4594 │
│        2 │   4594 │
│      184 │   4594 │
│      183 │   4594 │
│        1 │   4594 │
│       75 │   4594 │
│      233 │   4595 │
│        0 │   4595 │
│        0 │   4596 │
│      211 │   4596 │
│      233 │   4596 │
│        0 │   4597 │
│        1 │   4597 │
│      184 │   4598 │
│      183 │   4599 │
│        2 │   4599 │
│        1 │   4599 │
│      185 │   4599 │
│        0 │   4599 │
│      186 │   4600 │
│        2 │   4600 │
│        1 │   4600 │
│        0 │   4600 │
│      187 │   4601 │
│      184 │   4601 │
│      188 │   4603 │
│      184 │   4603 │
│        4 │   4604 │
│        1 │   4604 │
│        3 │   4604 │
│      183 │   4606 │
│      212 │   4606 │
│        0 │   4607 │
└──────────┴────────┘
       40 rows     

SELECT *
FROM job_postings_fact AS tgt
WHERE NOT EXISTS (
    SELECT 1
    FROM skills_job_dim AS src
    WHERE tgt.job_id = src.job_id 
)
ORDER BY job_id;

(TERMINAL)

┌─────────┬────────────┬───────────────────────┬────────────────────────┬───┬───────────────┬─────────────┬─────────────────┬─────────────────┐
│ job_id  │ company_id │    job_title_short    │       job_title        │ … │  job_country  │ salary_rate │ salary_year_avg │ salary_hour_avg │
│  int32  │   int32    │        varchar        │        varchar         │ … │    varchar    │   varchar   │     double      │     double      │
├─────────┼────────────┼───────────────────────┼────────────────────────┼───┼───────────────┼─────────────┼─────────────────┼─────────────────┤
│    4602 │       4602 │ Business Analyst      │ Business Analyst - Ta… │ … │ United States │ NULL        │            NULL │            NULL │
│    4605 │       4605 │ Data Analyst          │ Data Analyst           │ … │ United States │ NULL        │            NULL │            NULL │
│    4608 │       4608 │ Data Analyst          │ Data Analyst for Memb… │ … │ United States │ NULL        │            NULL │            NULL │
│    4611 │       4611 │ Data Analyst          │ Guidewire Policy Data… │ … │ United States │ NULL        │            NULL │            NULL │
│    4614 │       4611 │ Data Analyst          │ Guidewire Claims Cent… │ … │ United States │ NULL        │            NULL │            NULL │
│    4619 │       4619 │ Data Analyst          │ Data Analyst           │ … │ United States │ NULL        │            NULL │            NULL │
│    4620 │       4620 │ Data Analyst          │ Data analyst           │ … │ United States │ NULL        │            NULL │            NULL │
│    4626 │       4626 │ Data Analyst          │ Data Collector Analys… │ … │ United States │ NULL        │            NULL │            NULL │
│    4636 │       4636 │ Data Analyst          │ Data Analyst           │ … │ United States │ NULL        │            NULL │            NULL │
│    4653 │       4618 │ Data Scientist        │ Associate Partner of … │ … │ United States │ NULL        │            NULL │            NULL │
│    4654 │       4618 │ Data Scientist        │ Data Science Consulta… │ … │ United States │ NULL        │            NULL │            NULL │
│    4666 │       4666 │ Data Engineer         │ Stage : Data Engineer… │ … │ France        │ NULL        │            NULL │            NULL │
│    4674 │       4674 │ Data Analyst          │ Sales data Analyst     │ … │ Pakistan      │ NULL        │            NULL │            NULL │
│    4676 │       4676 │ Data Scientist        │ Principal Data Scient… │ … │ United States │ NULL        │            NULL │            NULL │
│    4688 │       4688 │ Data Scientist        │ Field Engineer         │ … │ Singapore     │ NULL        │            NULL │            NULL │
│    4692 │       4692 │ Data Analyst          │ Data Governance Analy… │ … │ Belgium       │ NULL        │            NULL │            NULL │
│    4696 │       4696 │ Data Scientist        │ Senior Data Scientist… │ … │ Sweden        │ NULL        │            NULL │            NULL │
│    4703 │       4703 │ Data Analyst          │ Data Analyst           │ … │ Spain         │ NULL        │            NULL │            NULL │
│    4705 │       4705 │ Data Analyst          │ Data Entry / Operatio… │ … │ Spain         │ NULL        │            NULL │            NULL │
│    4710 │       4703 │ Business Analyst      │ Customer Service Anal… │ … │ Spain         │ NULL        │            NULL │            NULL │
│      ·  │         ·  │        ·              │           ·            │ … │ ·             │  ·          │              ·  │              ·  │
│      ·  │         ·  │        ·              │           ·            │ … │ ·             │  ·          │              ·  │              ·  │
│      ·  │         ·  │        ·              │           ·            │ … │ ·             │  ·          │              ·  │              ·  │
│ 1620374 │     669679 │ Business Analyst      │ Immediate Openings fo… │ … │ Singapore     │ NULL        │            NULL │            NULL │
│ 1620397 │    1219175 │ Senior Data Analyst   │ Sr Business Data Anal… │ … │ United States │ NULL        │            NULL │            NULL │
│ 1620404 │    1365791 │ Senior Data Scientist │ Senior Data Specialist │ … │ United States │ NULL        │            NULL │            NULL │
│ 1620405 │    1365791 │ Data Scientist        │ Data-Driven Industria… │ … │ United States │ NULL        │            NULL │            NULL │
│ 1620408 │    1365762 │ Data Scientist        │ Chief Data Insights L… │ … │ United States │ NULL        │            NULL │            NULL │
│ 1620425 │    1248032 │ Business Analyst      │ Manufacturing Process… │ … │ Azerbaijan    │ NULL        │            NULL │            NULL │
│ 1620432 │    1620432 │ Data Analyst          │ Chief Financial Data … │ … │ United States │ NULL        │            NULL │            NULL │
│ 1620456 │       8243 │ Business Analyst      │ 25061603 Business Ana… │ … │ Yemen         │ NULL        │            NULL │            NULL │
│ 1620458 │       8243 │ Business Analyst      │ ▷ Aplicar En 3 Minuto… │ … │ Yemen         │ NULL        │            NULL │            NULL │
│ 1620459 │       8243 │ Business Analyst      │ Business Analyst It (… │ … │ Yemen         │ NULL        │            NULL │            NULL │
│ 1620463 │    1365791 │ Data Analyst          │ Unlock Growth: Become… │ … │ United States │ NULL        │            NULL │            NULL │
│ 1620471 │    1610307 │ Senior Data Analyst   │ Senior Data Insights … │ … │ Italy         │ NULL        │            NULL │            NULL │
│ 1620478 │       6334 │ Data Scientist        │ Data Science Manager,… │ … │ United States │ NULL        │            NULL │            NULL │
│ 1620484 │    1609846 │ Data Analyst          │ Geospatial Data Analy… │ … │ Italy         │ NULL        │            NULL │            NULL │
│ 1620485 │    1457640 │ Data Scientist        │ Unlock the Power of D… │ … │ Italy         │ NULL        │            NULL │            NULL │
│ 1620491 │     483305 │ Data Scientist        │ DATA SCIENTIST with S… │ … │ United States │ NULL        │            NULL │            NULL │
│ 1620501 │    1457640 │ Data Analyst          │ Advanced Data Analysi… │ … │ Spain         │ NULL        │            NULL │            NULL │
│ 1620510 │     611186 │ Data Engineer         │ Data Engineer          │ … │ Russia        │ NULL        │            NULL │            NULL │
│ 1620515 │    1072204 │ Data Engineer         │ Systems Assurance and… │ … │ Tanzania      │ NULL        │            NULL │            NULL │
│ 1620521 │      55308 │ Data Analyst          │ Junior Data Analyst /… │ … │ Kyrgyzstan    │ NULL        │            NULL │            NULL │
└─────────┴────────────┴───────────────────────┴────────────────────────┴───┴───────────────┴─────────────┴─────────────────┴─────────────────┘
  285375 rows (40 shown)                                 use .last to show entire result                                 16 columns (8 shown)

SELECT *
FROM job_postings_fact AS tgt
WHERE EXISTS (
    SELECT 1
    FROM skills_job_dim AS src
    WHERE tgt.job_id = src.job_id 
)
ORDER BY job_id;

(TERMINAL)

┌─────────┬────────────┬───────────────────────┬─────────────────────────────────────────┬───┬─────────────┬─────────────────┬─────────────────┐
│ job_id  │ company_id │    job_title_short    │                job_title                │ … │ salary_rate │ salary_year_avg │ salary_hour_avg │
│  int32  │   int32    │        varchar        │                 varchar                 │ … │   varchar   │     double      │     double      │
├─────────┼────────────┼───────────────────────┼─────────────────────────────────────────┼───┼─────────────┼─────────────────┼─────────────────┤
│    4593 │       4593 │ Data Analyst          │ Data Analyst                            │ … │ NULL        │            NULL │            NULL │
│    4594 │       4594 │ Data Analyst          │ Data Analyst                            │ … │ NULL        │            NULL │            NULL │
│    4595 │       4595 │ Data Analyst          │ Data Analyst                            │ … │ NULL        │            NULL │            NULL │
│    4596 │       4596 │ Senior Data Analyst   │ Senior Data Analyst / Platform Experie… │ … │ NULL        │            NULL │            NULL │
│    4597 │       4597 │ Data Analyst          │ Data Analyst                            │ … │ NULL        │            NULL │            NULL │
│    4598 │       4598 │ Data Analyst          │ Jr. Data Analyst                        │ … │ NULL        │            NULL │            NULL │
│    4599 │       4599 │ Data Analyst          │ Data Analyst                            │ … │ NULL        │            NULL │            NULL │
│    4600 │       4600 │ Data Analyst          │ Loyalty Data Analyst III                │ … │ NULL        │            NULL │            NULL │
│    4601 │       4601 │ Senior Data Analyst   │ Senior data analyst                     │ … │ NULL        │            NULL │            NULL │
│    4603 │       4603 │ Data Analyst          │ Technical Data Analyst / Designer -- 2… │ … │ NULL        │            NULL │            NULL │
│    4604 │       4604 │ Data Analyst          │ Neuroscience Research Data Analyst      │ … │ NULL        │            NULL │            NULL │
│    4606 │       4606 │ Data Analyst          │ BI Data Analyst                         │ … │ NULL        │            NULL │            NULL │
│    4607 │       4607 │ Data Analyst          │ EDI Data Analyst                        │ … │ NULL        │            NULL │            NULL │
│    4609 │       4609 │ Data Analyst          │ BI Data Analyst                         │ … │ NULL        │            NULL │            NULL │
│    4610 │       4610 │ Data Analyst          │ Data Analyst, Partner Operations (Ecos… │ … │ hour        │            NULL │            20.0 │
│    4612 │       4612 │ Data Analyst          │ Sr. Data Analyst                        │ … │ NULL        │            NULL │            NULL │
│    4613 │       4613 │ Data Analyst          │ Applications Analyst   Data Migration   │ … │ NULL        │            NULL │            NULL │
│    4615 │       4615 │ Business Analyst      │ Business Analyst - III                  │ … │ NULL        │            NULL │            NULL │
│    4616 │       4616 │ Data Analyst          │ SAP Data Analyst                        │ … │ NULL        │            NULL │            NULL │
│    4617 │       4617 │ Data Analyst          │ Data Analyst II                         │ … │ NULL        │            NULL │            NULL │
│      ·  │         ·  │      ·                │        ·                                │ … │ ·           │              ·  │              ·  │
│      ·  │         ·  │      ·                │        ·                                │ … │ ·           │              ·  │              ·  │
│      ·  │         ·  │      ·                │        ·                                │ … │ ·           │              ·  │              ·  │
│ 1620499 │      10462 │ Data Engineer         │ Data Platform Engineer                  │ … │ NULL        │            NULL │            NULL │
│ 1620500 │    1366092 │ Data Scientist        │ Data Scientist for Cloud-Based Projects │ … │ NULL        │            NULL │            NULL │
│ 1620502 │     949292 │ Data Engineer         │ BI & Data Warehouse Data Engineer       │ … │ NULL        │            NULL │            NULL │
│ 1620503 │     426606 │ Software Engineer     │ Full Stack .NET Developer (For MediaSo… │ … │ NULL        │            NULL │            NULL │
│ 1620504 │     994657 │ Data Engineer         │ Knowledge Graph Data Engineer           │ … │ NULL        │            NULL │            NULL │
│ 1620505 │      32572 │ Software Engineer     │ Data Software Engineer                  │ … │ NULL        │            NULL │            NULL │
│ 1620506 │       9224 │ Data Engineer         │ Data Engineer                           │ … │ NULL        │            NULL │            NULL │
│ 1620507 │       4781 │ Data Scientist        │ Data Scientist - QuantumBlack, AI by M… │ … │ NULL        │            NULL │            NULL │
│ 1620508 │    1048741 │ Data Engineer         │ Data Engineer I                         │ … │ NULL        │            NULL │            NULL │
│ 1620509 │       5915 │ Senior Data Scientist │ Senior Data Scientist                   │ … │ NULL        │            NULL │            NULL │
│ 1620511 │     135599 │ Software Engineer     │ Principal Software Engineer             │ … │ NULL        │            NULL │            NULL │
│ 1620512 │       5236 │ Data Analyst          │ Data Analyst                            │ … │ NULL        │            NULL │            NULL │
│ 1620513 │    1276829 │ Data Analyst          │ Data Analyst/ Compliance Analytics & M… │ … │ NULL        │            NULL │            NULL │
│ 1620514 │    1620514 │ Data Analyst          │ Data Analyst                            │ … │ NULL        │            NULL │            NULL │
│ 1620516 │       5018 │ Senior Data Scientist │ Senior Data Scientist                   │ … │ NULL        │            NULL │            NULL │
│ 1620517 │     543452 │ Data Scientist        │ Data Science Manager                    │ … │ NULL        │            NULL │            NULL │
│ 1620518 │     408389 │ Data Scientist        │ Tutor-Reviewer For Data Science Program │ … │ NULL        │            NULL │            NULL │
│ 1620519 │      93285 │ Data Engineer         │ DATA ENGINEER                           │ … │ NULL        │            NULL │            NULL │
│ 1620520 │     819329 │ Data Analyst          │ Data Analyst - Moldova                  │ … │ NULL        │            NULL │            NULL │
│ 1620522 │      34108 │ Data Scientist        │ Principal Data Scientist- Entity/ID Re… │ … │ NULL        │            NULL │            NULL │
└─────────┴────────────┴───────────────────────┴─────────────────────────────────────────┴───┴─────────────┴─────────────────┴─────────────────┘
  1.33 million rows (40 shown, 1330555 total)                       use .last to show entire result                       16 columns (7 shown)


DROP SCHEMA IF EXISTS skills_mart CASCADE;

CREATE SCHEMA skills_mart;

CREATE TABLE skills_mart.dim_skills (
    skill_id    INTEGER     PRIMARY KEY,
    skills      VARCHAR,
    type        VARCHAR
);

INSERT INTO skills_mart.dim_skills (
    skill_id,
    skills,
    type
)
SELECT
    skill_id,
    skills,
    type 
FROM skills_dim;

SELECT
    DATE_TRUNC('month', job_posted_date) AS month_start_date,
    EXTRACT(YEAR FROM job_posted_date) AS year,
    EXTRACT(MONTH FROM job_posted_date) AS month, 
    EXTRACT(QUARTER FROM job_posted_date) AS quarter 
FROM job_postings_fact;

(TERMINAL)

┌─────────────────────┬───────┬───────┬─────────┐
│  month_start_date   │ year  │ month │ quarter │
│      timestamp      │ int64 │ int64 │  int64  │
├─────────────────────┼───────┼───────┼─────────┤
│ 2023-01-01 00:00:00 │  2023 │     1 │       1 │
│ 2023-01-01 00:00:00 │  2023 │     1 │       1 │
│ 2023-01-01 00:00:00 │  2023 │     1 │       1 │
│ 2023-01-01 00:00:00 │  2023 │     1 │       1 │
│ 2023-01-01 00:00:00 │  2023 │     1 │       1 │
│ 2023-01-01 00:00:00 │  2023 │     1 │       1 │
│ 2023-01-01 00:00:00 │  2023 │     1 │       1 │
│ 2023-01-01 00:00:00 │  2023 │     1 │       1 │
│ 2023-01-01 00:00:00 │  2023 │     1 │       1 │
│ 2023-01-01 00:00:00 │  2023 │     1 │       1 │
│ 2023-01-01 00:00:00 │  2023 │     1 │       1 │
│ 2023-01-01 00:00:00 │  2023 │     1 │       1 │
│ 2023-01-01 00:00:00 │  2023 │     1 │       1 │
│ 2023-01-01 00:00:00 │  2023 │     1 │       1 │
│ 2023-01-01 00:00:00 │  2023 │     1 │       1 │
│ 2023-01-01 00:00:00 │  2023 │     1 │       1 │
│ 2023-01-01 00:00:00 │  2023 │     1 │       1 │
│ 2023-01-01 00:00:00 │  2023 │     1 │       1 │
│ 2023-01-01 00:00:00 │  2023 │     1 │       1 │
│ 2023-01-01 00:00:00 │  2023 │     1 │       1 │
│          ·          │    ·  │     · │       · │
│          ·          │    ·  │     · │       · │
│          ·          │    ·  │     · │       · │
│ 2025-06-01 00:00:00 │  2025 │     6 │       2 │
│ 2025-06-01 00:00:00 │  2025 │     6 │       2 │
│ 2025-06-01 00:00:00 │  2025 │     6 │       2 │
│ 2025-06-01 00:00:00 │  2025 │     6 │       2 │
│ 2025-06-01 00:00:00 │  2025 │     6 │       2 │
│ 2025-06-01 00:00:00 │  2025 │     6 │       2 │
│ 2025-06-01 00:00:00 │  2025 │     6 │       2 │
│ 2025-06-01 00:00:00 │  2025 │     6 │       2 │
│ 2025-06-01 00:00:00 │  2025 │     6 │       2 │
│ 2025-06-01 00:00:00 │  2025 │     6 │       2 │
│ 2025-06-01 00:00:00 │  2025 │     6 │       2 │
│ 2025-06-01 00:00:00 │  2025 │     6 │       2 │
│ 2025-06-01 00:00:00 │  2025 │     6 │       2 │
│ 2025-06-01 00:00:00 │  2025 │     6 │       2 │
│ 2025-06-01 00:00:00 │  2025 │     6 │       2 │
│ 2025-06-01 00:00:00 │  2025 │     6 │       2 │
│ 2025-06-01 00:00:00 │  2025 │     6 │       2 │
│ 2025-06-01 00:00:00 │  2025 │     6 │       2 │
│ 2025-06-01 00:00:00 │  2025 │     6 │       2 │
│ 2025-06-01 00:00:00 │  2025 │     6 │       2 │
└─────────────────────┴───────┴───────┴─────────┘
  1.62 million rows                   4 columns
  40 shown                        1615930 total

SELECT DISTINCT 
    DATE_TRUNC('month', job_posted_date) AS month_start_date,
    EXTRACT(YEAR FROM job_posted_date) AS year,
    EXTRACT(MONTH FROM job_posted_date) AS month, 
    EXTRACT(QUARTER FROM job_posted_date) AS quarter 
FROM job_postings_fact
ORDER BY month_start_date;

┌─────────────────────┬───────┬───────┬─────────┐
│  month_start_date   │ year  │ month │ quarter │
│      timestamp      │ int64 │ int64 │  int64  │
├─────────────────────┼───────┼───────┼─────────┤
│ 2023-01-01 00:00:00 │  2023 │     1 │       1 │
│ 2023-02-01 00:00:00 │  2023 │     2 │       1 │
│ 2023-03-01 00:00:00 │  2023 │     3 │       1 │
│ 2023-04-01 00:00:00 │  2023 │     4 │       2 │
│ 2023-05-01 00:00:00 │  2023 │     5 │       2 │
│ 2023-06-01 00:00:00 │  2023 │     6 │       2 │
│ 2023-07-01 00:00:00 │  2023 │     7 │       3 │
│ 2023-08-01 00:00:00 │  2023 │     8 │       3 │
│ 2023-09-01 00:00:00 │  2023 │     9 │       3 │
│ 2023-10-01 00:00:00 │  2023 │    10 │       4 │
│ 2023-11-01 00:00:00 │  2023 │    11 │       4 │
│ 2023-12-01 00:00:00 │  2023 │    12 │       4 │
│ 2024-01-01 00:00:00 │  2024 │     1 │       1 │
│ 2024-02-01 00:00:00 │  2024 │     2 │       1 │
│ 2024-03-01 00:00:00 │  2024 │     3 │       1 │
│ 2024-04-01 00:00:00 │  2024 │     4 │       2 │
│ 2024-05-01 00:00:00 │  2024 │     5 │       2 │
│ 2024-06-01 00:00:00 │  2024 │     6 │       2 │
│ 2024-07-01 00:00:00 │  2024 │     7 │       3 │
│ 2024-08-01 00:00:00 │  2024 │     8 │       3 │
│ 2024-09-01 00:00:00 │  2024 │     9 │       3 │
│ 2024-10-01 00:00:00 │  2024 │    10 │       4 │
│ 2024-11-01 00:00:00 │  2024 │    11 │       4 │
│ 2024-12-01 00:00:00 │  2024 │    12 │       4 │
│ 2025-01-01 00:00:00 │  2025 │     1 │       1 │
│ 2025-02-01 00:00:00 │  2025 │     2 │       1 │
│ 2025-03-01 00:00:00 │  2025 │     3 │       1 │
│ 2025-04-01 00:00:00 │  2025 │     4 │       2 │
│ 2025-05-01 00:00:00 │  2025 │     5 │       2 │
│ 2025-06-01 00:00:00 │  2025 │     6 │       2 │
└─────────────────────┴───────┴───────┴─────────┘
  30 rows                             4 columns


SELECT '=== Loading Date Dim for Skills Mart ===' AS info;

CREATE TABLE skills_mart.dim_date_month (
    month_start_date    DATE        PRIMARY KEY,
    year                INTEGER,
    month               INTEGER,
    quarter             INTEGER,
    quarter_name        VARCHAR,
    year_quarter        VARCHAR
);

INSERT INTO skills_mart.dim_date_month (
    month_start_date,
    year,
    month,
    quarter,
    quarter_name,
    year_quarter
)
SELECT DISTINCT
    DATE_TRUNC('month', jpf.job_posted_date)::DATE                                            AS month_start_date,
    EXTRACT(YEAR FROM jpf.job_posted_date)::INTEGER                                           AS year,
    EXTRACT(MONTH FROM jpf.job_posted_date)::INTEGER                                          AS month,
    EXTRACT(QUARTER FROM jpf.job_posted_date)::INTEGER                                        AS quarter,
    'Q' || EXTRACT(QUARTER FROM jpf.job_posted_date)::VARCHAR                                 AS quarter_name,
    EXTRACT(YEAR FROM jpf.job_posted_date)::VARCHAR || '-Q' || EXTRACT(QUARTER FROM jpf.job_posted_date)::VARCHAR AS year_quarter
FROM job_postings_fact AS jpf
WHERE jpf.job_posted_date IS NOT NULL;

WITH job_postings_prep AS (
    SELECT
        sjd.skill_id,
        DATE_TRUNC('month', jpf.job_posted_date)::DATE AS month_start_date,
        jpf.job_title_short,
        CASE WHEN jpf.job_work_from_home = TRUE THEN 1 ELSE 0 END AS is_remote,
        CASE WHEN jpf.job_health_insurance = TRUE THEN 1 ELSE 0 END AS has_healthy_insurance,
        CASE WHEN jpf.job_no_degree_mention = TRUE THEN 1 ELSE 0 END AS no_degree_required
    FROM
        job_postings_fact AS jpf
    LEFT JOIN
        skills_job_dim AS sjd
        ON sjd.job_id = jpf.job_id
)
SELECT
    skill_id,
    month_start_date,
    job_title_short,
    COUNT(*) AS job_count
FROM
    job_postings_prep
GROUP BY ALL;

(TERMINAL)

┌──────────┬──────────────────┬───────────────────────────┬───────────┐
│ skill_id │ month_start_date │      job_title_short      │ job_count │
│  int64   │       date       │          varchar          │   int64   │
├──────────┼──────────────────┼───────────────────────────┼───────────┤
│       14 │ 2023-01-01       │ Senior Data Scientist     │        62 │
│        2 │ 2023-01-01       │ Senior Data Engineer      │       340 │
│        6 │ 2023-01-01       │ Data Analyst              │       584 │
│       12 │ 2023-01-01       │ Data Engineer             │      4237 │
│       22 │ 2023-01-01       │ Data Analyst              │       855 │
│        3 │ 2023-01-01       │ Machine Learning Engineer │        95 │
│        6 │ 2023-01-01       │ Software Engineer         │       630 │
│       28 │ 2023-01-01       │ Data Scientist            │       280 │
│       16 │ 2023-01-01       │ Data Scientist            │        76 │
│       11 │ 2023-01-01       │ Data Engineer             │       207 │
│       10 │ 2023-01-01       │ Software Engineer         │       134 │
│       27 │ 2023-01-01       │ Data Engineer             │       312 │
│        3 │ 2023-01-01       │ Senior Data Analyst       │       221 │
│       35 │ 2023-01-01       │ Senior Data Scientist     │         7 │
│       13 │ 2023-02-01       │ Data Engineer             │       414 │
│       11 │ 2023-02-01       │ Data Engineer             │       187 │
│       17 │ 2023-02-01       │ Software Engineer         │       146 │
│        1 │ 2023-02-01       │ Machine Learning Engineer │       716 │
│        2 │ 2023-02-01       │ Senior Data Engineer      │       230 │
│        8 │ 2023-02-01       │ Senior Data Analyst       │       322 │
│        · │     ·            │          ·                │         · │
│        · │     ·            │          ·                │         · │
│        · │     ·            │          ·                │         · │
│      230 │ 2024-10-01       │ Machine Learning Engineer │         1 │
│      222 │ 2024-10-01       │ Business Analyst          │         1 │
│      215 │ 2024-11-01       │ Senior Data Scientist     │        25 │
│      217 │ 2024-11-01       │ Senior Data Scientist     │         6 │
│      225 │ 2024-11-01       │ Senior Data Analyst       │         5 │
│      224 │ 2024-11-01       │ Software Engineer         │         3 │
│      224 │ 2024-11-01       │ Data Analyst              │         2 │
│      211 │ 2024-12-01       │ Cloud Engineer            │         2 │
│      223 │ 2024-12-01       │ Data Analyst              │         3 │
│      228 │ 2024-12-01       │ Senior Data Engineer      │         2 │
│     NULL │ 2023-09-01       │ Senior Data Engineer      │       287 │
│     NULL │ 2024-10-01       │ Senior Data Engineer      │        44 │
│     NULL │ 2025-01-01       │ Data Scientist            │      3436 │
│     NULL │ 2025-01-01       │ Business Analyst          │      1682 │
│     NULL │ 2024-04-01       │ Data Scientist            │      1397 │
│     NULL │ 2024-04-01       │ Business Analyst          │       589 │
│     NULL │ 2023-05-01       │ Data Scientist            │      1633 │
│     NULL │ 2023-05-01       │ Business Analyst          │       570 │
│     NULL │ 2023-10-01       │ Senior Data Engineer      │       276 │
│     NULL │ 2025-02-01       │ Senior Data Engineer      │       457 │
└──────────┴──────────────────┴───────────────────────────┴───────────┘
  52820 rows (40 shown)                                     4 columns

WITH job_postings_prep AS (
    SELECT
        sjd.skill_id,
        DATE_TRUNC('month', jpf.job_posted_date)::DATE AS month_start_date,
        jpf.job_title_short,
        -- convert boolean flags (1 or 0)
        CASE WHEN jpf.job_work_from_home = TRUE THEN 1 ELSE 0 END AS is_remote,
        CASE WHEN jpf.job_health_insurance = TRUE THEN 1 ELSE 0 END AS has_healthy_insurance,
        CASE WHEN jpf.job_no_degree_mention = TRUE THEN 1 ELSE 0 END AS no_degree_required
    FROM
        job_postings_fact AS jpf
    INNER JOIN
        skills_job_dim AS sjd
        ON sjd.job_id = jpf.job_id
)
SELECT
    skill_id,
    month_start_date,
    job_title_short,
    COUNT(*) AS job_count
FROM
    job_postings_prep
GROUP BY ALL;

(TERMINAL)

┌──────────┬──────────────────┬───────────────────────────┬───────────┐
│ skill_id │ month_start_date │      job_title_short      │ job_count │
│  int64   │       date       │          varchar          │   int64   │
├──────────┼──────────────────┼───────────────────────────┼───────────┤
│       11 │ 2023-02-01       │ Software Engineer         │        22 │
│       17 │ 2023-02-01       │ Data Engineer             │       726 │
│        0 │ 2023-02-01       │ Data Scientist            │      6542 │
│        0 │ 2023-02-01       │ Business Analyst          │      1339 │
│      194 │ 2023-02-01       │ Senior Data Engineer      │        71 │
│       11 │ 2023-02-01       │ Data Analyst              │        29 │
│       35 │ 2023-02-01       │ Data Scientist            │        26 │
│       13 │ 2023-02-01       │ Data Analyst              │       141 │
│       13 │ 2023-02-01       │ Software Engineer         │       228 │
│       35 │ 2023-02-01       │ Business Analyst          │        14 │
│       15 │ 2023-02-01       │ Senior Data Scientist     │         9 │
│       20 │ 2024-03-01       │ Software Engineer         │        92 │
│        1 │ 2024-03-01       │ Senior Data Engineer      │      1907 │
│        0 │ 2024-03-01       │ Senior Data Engineer      │      1980 │
│       22 │ 2024-03-01       │ Data Scientist            │       106 │
│        3 │ 2024-03-01       │ Senior Data Engineer      │       193 │
│       12 │ 2024-03-01       │ Senior Data Engineer      │       599 │
│       18 │ 2024-03-01       │ Data Analyst              │        35 │
│       33 │ 2024-03-01       │ Data Analyst              │         6 │
│       21 │ 2024-03-01       │ Machine Learning Engineer │         3 │
│        · │     ·            │        ·                  │         · │
│        · │     ·            │        ·                  │         · │
│        · │     ·            │        ·                  │         · │
│      176 │ 2024-02-01       │ Business Analyst          │         1 │
│      219 │ 2023-11-01       │ Cloud Engineer            │        23 │
│      211 │ 2023-11-01       │ Cloud Engineer            │         6 │
│      219 │ 2023-11-01       │ Senior Data Analyst       │        11 │
│      211 │ 2023-11-01       │ Senior Data Analyst       │         5 │
│      230 │ 2023-12-01       │ Data Engineer             │        12 │
│      229 │ 2023-12-01       │ Senior Data Scientist     │         1 │
│      211 │ 2024-01-01       │ Business Analyst          │         5 │
│      228 │ 2024-01-01       │ Senior Data Engineer      │         8 │
│      230 │ 2024-02-01       │ Senior Data Engineer      │         4 │
│      228 │ 2024-02-01       │ Senior Data Scientist     │         3 │
│      223 │ 2024-02-01       │ Data Analyst              │         6 │
│      225 │ 2024-02-01       │ Cloud Engineer            │         3 │
│      220 │ 2024-02-01       │ Senior Data Scientist     │         5 │
│      225 │ 2024-02-01       │ Senior Data Analyst       │         4 │
│      225 │ 2024-02-01       │ Machine Learning Engineer │         1 │
│      229 │ 2024-02-01       │ Machine Learning Engineer │         1 │
│      228 │ 2024-03-01       │ Software Engineer         │         6 │
│      228 │ 2024-03-01       │ Data Analyst              │         3 │
│      229 │ 2024-03-01       │ Senior Data Engineer      │         3 │
└──────────┴──────────────────┴───────────────────────────┴───────────┘
  52520 rows (40 shown)                                     4 columns

WITH job_postings_prep AS (
    SELECT
        sjd.skill_id,
        DATE_TRUNC('month', jpf.job_posted_date)::DATE AS month_start_date,
        jpf.job_title_short,
        -- convert boolean flags (1 or 0)
        CASE WHEN jpf.job_work_from_home = TRUE THEN 1 ELSE 0 END AS is_remote,
        CASE WHEN jpf.job_health_insurance = TRUE THEN 1 ELSE 0 END AS has_healthy_insurance,
        CASE WHEN jpf.job_no_degree_mention = TRUE THEN 1 ELSE 0 END AS no_degree_mentioned
    FROM
        job_postings_fact AS jpf
    LEFT JOIN
        skills_job_dim AS sjd
        ON sjd.job_id = jpf.job_id
)
SELECT
    skill_id,
    month_start_date,
    job_title_short,
    COUNT(*) AS postings_count,
    SUM(is_remote) AS remote_postings_count,
    SUM(has_healthy_insurance) AS health_insurance_postings_count,
    SUM(no_degree_mentioned) AS no_degree_mentioned_postings_count
FROM
    job_postings_prep
GROUP BY ALL;

(TERMINAL)

┌──────────┬──────────────────┬─────────────────────────┬────────────────┬───────────────────────┬─────────────────────────┬─────────────────────────┐
│ skill_id │ month_start_date │     job_title_short     │ postings_count │ remote_postings_count │ health_insurance_posti… │ no_degree_mentioned_po… │
│  int64   │       date       │         varchar         │     int64      │        int128         │         int128          │         int128          │
├──────────┼──────────────────┼─────────────────────────┼────────────────┼───────────────────────┼─────────────────────────┼─────────────────────────┤
│       12 │ 2023-08-01       │ Software Engineer       │           1122 │                    77 │                      17 │                     520 │
│        0 │ 2023-08-01       │ Data Scientist          │           8011 │                   505 │                    1756 │                     399 │
│       35 │ 2023-08-01       │ Software Engineer       │             41 │                     2 │                       0 │                      20 │
│        0 │ 2023-08-01       │ Business Analyst        │           1876 │                    96 │                     181 │                     463 │
│        8 │ 2023-08-01       │ Data Analyst            │           1295 │                    56 │                     262 │                     252 │
│        1 │ 2023-08-01       │ Senior Data Scientist   │           2862 │                   233 │                     713 │                      98 │
│        2 │ 2023-08-01       │ Machine Learning Engin… │            144 │                     9 │                       6 │                       2 │
│        6 │ 2023-08-01       │ Senior Data Scientist   │             82 │                     5 │                      16 │                       6 │
│        2 │ 2023-08-01       │ Senior Data Analyst     │            618 │                    34 │                     138 │                     155 │
│       33 │ 2023-08-01       │ Software Engineer       │              6 │                     0 │                       0 │                       3 │
│       16 │ 2023-08-01       │ Senior Data Engineer    │             93 │                     7 │                      13 │                      48 │
│        8 │ 2023-08-01       │ Software Engineer       │             47 │                     2 │                       6 │                      24 │
│       25 │ 2023-08-01       │ Software Engineer       │            140 │                     4 │                       0 │                      70 │
│       12 │ 2023-08-01       │ Data Analyst            │            468 │                    22 │                      47 │                     117 │
│        4 │ 2023-08-01       │ Data Engineer           │             87 │                     8 │                      30 │                      14 │
│        9 │ 2023-08-01       │ Senior Data Engineer    │            574 │                    67 │                     167 │                     181 │
│       35 │ 2023-08-01       │ Data Analyst            │             23 │                     1 │                       1 │                       8 │
│       59 │ 2023-08-01       │ Machine Learning Engin… │             25 │                     2 │                       0 │                       1 │
│       18 │ 2023-08-01       │ Senior Data Engineer    │             85 │                    14 │                      13 │                      47 │
│        1 │ 2023-09-01       │ Machine Learning Engin… │            837 │                   127 │                      28 │                      13 │
│        · │     ·            │        ·                │              · │                     · │                       · │                       · │
│        · │     ·            │        ·                │              · │                     · │                       · │                       · │
│        · │     ·            │        ·                │              · │                     · │                       · │                       · │
│      226 │ 2024-12-01       │ Business Analyst        │              1 │                     0 │                       0 │                       0 │
│      226 │ 2024-12-01       │ Data Scientist          │              2 │                     0 │                       0 │                       0 │
│      219 │ 2024-12-01       │ Business Analyst        │              1 │                     0 │                       0 │                       1 │
│     NULL │ 2023-03-01       │ Senior Data Engineer    │            201 │                    11 │                       9 │                     117 │
│     NULL │ 2023-04-01       │ Senior Data Analyst     │            313 │                     9 │                      39 │                     157 │
│     NULL │ 2023-04-01       │ Cloud Engineer          │            279 │                     4 │                       4 │                     138 │
│     NULL │ 2023-04-01       │ Machine Learning Engin… │            119 │                     3 │                       1 │                      23 │
│     NULL │ 2023-08-01       │ Data Scientist          │           2590 │                    83 │                     222 │                     283 │
│     NULL │ 2023-08-01       │ Business Analyst        │           1293 │                    45 │                      31 │                     363 │
│     NULL │ 2025-05-01       │ Data Scientist          │           2192 │                    25 │                     143 │                     580 │
│     NULL │ 2025-05-01       │ Business Analyst        │           1094 │                    13 │                      32 │                     479 │
│     NULL │ 2023-12-01       │ Senior Data Analyst     │            298 │                    10 │                      24 │                     158 │
│     NULL │ 2023-12-01       │ Cloud Engineer          │            362 │                     9 │                       4 │                     172 │
│     NULL │ 2023-12-01       │ Machine Learning Engin… │            186 │                     4 │                       4 │                      51 │
│     NULL │ 2024-06-01       │ Cloud Engineer          │            148 │                     8 │                       1 │                      76 │
│     NULL │ 2024-06-01       │ Senior Data Analyst     │            167 │                    20 │                      26 │                      87 │
│     NULL │ 2024-06-01       │ Machine Learning Engin… │            138 │                    17 │                       1 │                      23 │
│     NULL │ 2024-07-01       │ Software Engineer       │            383 │                    19 │                       7 │                     212 │
│     NULL │ 2024-07-01       │ Data Analyst            │           2120 │                   130 │                     150 │                    1196 │
│     NULL │ 2024-08-01       │ Senior Data Engineer    │            105 │                     0 │                       4 │                      77 │
└──────────┴──────────────────┴─────────────────────────┴────────────────┴───────────────────────┴─────────────────────────┴─────────────────────────┘
  52820 rows (40 shown)                                          use .last to show entire result                                           7 columns

WITH job_postings_prep AS (
    SELECT
        sjd.skill_id,
        DATE_TRUNC('month', jpf.job_posted_date)::DATE AS month_start_date,
        jpf.job_title_short,
        -- convert boolean flags (1 or 0)
        CASE WHEN jpf.job_work_from_home = TRUE THEN 1 ELSE 0 END AS is_remote,
        CASE WHEN jpf.job_health_insurance = TRUE THEN 1 ELSE 0 END AS has_healthy_insurance,
        CASE WHEN jpf.job_no_degree_mention = TRUE THEN 1 ELSE 0 END AS no_degree_mentioned
    FROM
        job_postings_fact AS jpf
    LEFT JOIN
        skills_job_dim AS sjd
        ON sjd.job_id = jpf.job_id
)
SELECT
    skill_id,
    month_start_date,
    job_title_short,
    COUNT(*) AS postings_count,
    SUM(is_remote) AS remote_postings_count,
    SUM(has_healthy_insurance) AS health_insurance_postings_count,
    SUM(no_degree_mentioned) AS no_degree_mention_postings_count
FROM
    job_postings_prep
GROUP BY ALL
ORDER BY
    skill_id,
    month_start_date,
    job_title_short;

(TERMINAL)

┌──────────┬──────────────────┬─────────────────────────┬────────────────┬───────────────────────┬─────────────────────────┬─────────────────────────┐
│ skill_id │ month_start_date │     job_title_short     │ postings_count │ remote_postings_count │ health_insurance_posti… │ no_degree_mention_post… │
│  int64   │       date       │         varchar         │     int64      │        int128         │         int128          │         int128          │
├──────────┼──────────────────┼─────────────────────────┼────────────────┼───────────────────────┼─────────────────────────┼─────────────────────────┤
│        0 │ 2023-01-01       │ Business Analyst        │           1782 │                   120 │                     128 │                     437 │
│        0 │ 2023-01-01       │ Cloud Engineer          │            234 │                    15 │                       5 │                     117 │
│        0 │ 2023-01-01       │ Data Analyst            │          11309 │                   895 │                    1725 │                    3912 │
│        0 │ 2023-01-01       │ Data Engineer           │          12973 │                  1314 │                     703 │                    5331 │
│        0 │ 2023-01-01       │ Data Scientist          │           9867 │                   942 │                    1873 │                     443 │
│        0 │ 2023-01-01       │ Machine Learning Engin… │            368 │                    30 │                      13 │                      23 │
│        0 │ 2023-01-01       │ Senior Data Analyst     │           2260 │                   253 │                     420 │                     737 │
│        0 │ 2023-01-01       │ Senior Data Engineer    │           3211 │                   450 │                     303 │                    1280 │
│        0 │ 2023-01-01       │ Senior Data Scientist   │           2417 │                   359 │                     466 │                      84 │
│        0 │ 2023-01-01       │ Software Engineer       │           1371 │                   118 │                      26 │                     638 │
│        0 │ 2023-02-01       │ Business Analyst        │           1339 │                    92 │                     114 │                     328 │
│        0 │ 2023-02-01       │ Cloud Engineer          │            152 │                    12 │                       4 │                      70 │
│        0 │ 2023-02-01       │ Data Analyst            │           7902 │                   567 │                    1291 │                    2718 │
│        0 │ 2023-02-01       │ Data Engineer           │           9780 │                  1067 │                     975 │                    3726 │
│        0 │ 2023-02-01       │ Data Scientist          │           6542 │                   581 │                    1352 │                     253 │
│        0 │ 2023-02-01       │ Machine Learning Engin… │            286 │                    25 │                       9 │                      16 │
│        0 │ 2023-02-01       │ Senior Data Analyst     │           1755 │                   145 │                     487 │                     559 │
│        0 │ 2023-02-01       │ Senior Data Engineer    │           2330 │                   354 │                     348 │                     833 │
│        0 │ 2023-02-01       │ Senior Data Scientist   │           1537 │                   160 │                     358 │                      57 │
│        0 │ 2023-02-01       │ Software Engineer       │            959 │                    61 │                      13 │                     393 │
│        · │     ·            │        ·                │             ·  │                     · │                       · │                      ·  │
│        · │     ·            │        ·                │             ·  │                     · │                       · │                      ·  │
│        · │     ·            │        ·                │             ·  │                     · │                       · │                      ·  │
│     NULL │ 2025-05-01       │ Business Analyst        │           1094 │                    13 │                      32 │                     479 │
│     NULL │ 2025-05-01       │ Cloud Engineer          │            448 │                     2 │                       9 │                     228 │
│     NULL │ 2025-05-01       │ Data Analyst            │           4072 │                    28 │                     328 │                    2555 │
│     NULL │ 2025-05-01       │ Data Engineer           │           1232 │                    26 │                      63 │                     830 │
│     NULL │ 2025-05-01       │ Data Scientist          │           2192 │                    25 │                     143 │                     580 │
│     NULL │ 2025-05-01       │ Machine Learning Engin… │            525 │                     7 │                      18 │                      42 │
│     NULL │ 2025-05-01       │ Senior Data Analyst     │            472 │                     6 │                      31 │                     307 │
│     NULL │ 2025-05-01       │ Senior Data Engineer    │            254 │                     2 │                      10 │                     178 │
│     NULL │ 2025-05-01       │ Senior Data Scientist   │            415 │                     6 │                      27 │                     126 │
│     NULL │ 2025-05-01       │ Software Engineer       │            674 │                     6 │                      18 │                     382 │
│     NULL │ 2025-06-01       │ Business Analyst        │            968 │                    64 │                      74 │                     397 │
│     NULL │ 2025-06-01       │ Cloud Engineer          │            271 │                     9 │                       9 │                     127 │
│     NULL │ 2025-06-01       │ Data Analyst            │           2039 │                    36 │                     241 │                    1065 │
│     NULL │ 2025-06-01       │ Data Engineer           │            839 │                    20 │                      52 │                     517 │
│     NULL │ 2025-06-01       │ Data Scientist          │           1230 │                    19 │                     107 │                     262 │
│     NULL │ 2025-06-01       │ Machine Learning Engin… │            217 │                    13 │                      23 │                      18 │
│     NULL │ 2025-06-01       │ Senior Data Analyst     │            286 │                     3 │                      45 │                     141 │
│     NULL │ 2025-06-01       │ Senior Data Engineer    │            124 │                     2 │                       8 │                      85 │
│     NULL │ 2025-06-01       │ Senior Data Scientist   │            241 │                     6 │                      26 │                      47 │
│     NULL │ 2025-06-01       │ Software Engineer       │            336 │                    18 │                      22 │                     169 │
└──────────┴──────────────────┴─────────────────────────┴────────────────┴───────────────────────┴─────────────────────────┴─────────────────────────┘
  52820 rows (40 shown)                                          use .last to show entire result                                           7 columns

CREATE TABLE IF NOT EXISTS skills_mart.fact_skills_demand_monthly (
             skill_id                           INTEGER,
             month_start_date                   DATE,
             job_title_short                    VARCHAR,
             postings_count                     INTEGER,
             remote_postings_count              INTEGER,
             health_insurance_postings_count    INTEGER,
             no_degree_mention_postings_count   INTEGER,
             PRIMARY KEY (skill_id, month_start_date, job_title_short)
         );

INSERT INTO skills_mart.fact_skills_demand_monthly (
    skill_id,
    month_start_date,
    job_title_short,
    postings_count,
    remote_postings_count,
    health_insurance_postings_count,
    no_degree_mention_postings_count
);

SELECT 'Skill Dimension' AS table_name, COUNT(*) as record_count FROM skills_mart.dim_skill
UNION ALL
SELECT 'Date Month Dimension', COUNT(*) FROM skills_mart.dim_date_month
UNION ALL
SELECT 'Skill Demand Fact', COUNT(*) FROM skills_mart.fact_skills_demand_monthly;

(TERMINAL) 

┌──────────────────────┬──────────────┐
│      table_name      │ record_count │
│       varchar        │    int64     │
├──────────────────────┼──────────────┤
│ Skill Dimension      │          262 │
│ Date Month Dimension │           30 │
│ Skill Demand Fact    │            0 │
└──────────────────────┴──────────────┘

SELECT '=== Skills Dimension Sample ===' AS info;
SELECT * FROM skills_mart.dim_skills LIMIT 5;

(TERMINAL)

┌──────────┬─────────┬─────────────┐
│ skill_id │ skills  │    type     │
│  int32   │ varchar │   varchar   │
├──────────┼─────────┼─────────────┤
│        0 │ sql     │ programming │
│        1 │ python  │ programming │
│        2 │ r       │ programming │
│        3 │ go      │ programming │
│        4 │ matlab  │ programming │
└──────────┴─────────┴─────────────┘

SELECT '=== Date Month Dimension Sample ===' AS info;
SELECT * FROM skills_mart.dim_date_month LIMIT 5;

(TERMINAL)

┌──────────────────┬───────┬───────┬─────────┬──────────────┬──────────────┐
│ month_start_date │ year  │ month │ quarter │ quarter_name │ year_quarter │
│       date       │ int32 │ int32 │  int32  │   varchar    │   varchar    │
├──────────────────┼───────┼───────┼─────────┼──────────────┼──────────────┤
│ 2023-11-01       │  2023 │    11 │       4 │ Q4           │ 2023-Q4      │
│ 2023-12-01       │  2023 │    12 │       4 │ Q4           │ 2023-Q4      │
│ 2025-04-01       │  2025 │     4 │       2 │ Q2           │ 2025-Q2      │
│ 2023-01-01       │  2023 │     1 │       1 │ Q1           │ 2023-Q1      │
│ 2024-01-01       │  2024 │     1 │       1 │ Q1           │ 2024-Q1      │
└──────────────────┴───────┴───────┴─────────┴──────────────┴──────────────┘

SELECT '=== Skill Demand Fact Sample ===' AS info;
SELECT * FROM skills_mart.fact_skills_demand_monthly LIMIT 5;

(TERMINAL)

┌──────────┬──────────────────┬─────────────────┬────────────────┬───────────────────────┬─────────────────────────────┬─────────────────────────────┐
│ skill_id │ month_start_date │ job_title_short │ postings_count │ remote_postings_count │ health_insurance_postings_… │ no_degree_mention_postings… │
│  int32   │       date       │     varchar     │     int32      │         int32         │            int32            │            int32            │
└──────────┴──────────────────┴─────────────────┴────────────────┴───────────────────────┴─────────────────────────────┴─────────────────────────────┘
                                                                        0 rows                                                                      


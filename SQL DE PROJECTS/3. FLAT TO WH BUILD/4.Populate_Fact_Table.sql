INSERT INTO job_postings_fact (
    job_id,
    company_id,
    job_title_short,
    job_title,
    job_location,
    job_via,
    job_schedule_type,
    job_work_from_home,
    search_location,
    job_posted_date,
    job_no_degree_mention,
    job_health_insurance,
    job_country,
    salary_rate,
    salary_year_avg,
    salary_hour_avg
)
SELECT
    COALESCE((SELECT MAX(job_id) FROM job_postings_fact), 0)
        + ROW_NUMBER() OVER (
            ORDER BY jp.job_posted_date, jp.job_title, jp.job_location
        ) AS job_id,
    cd.company_id,
    jp.job_title_short,
    jp.job_title,
    jp.job_location,
    jp.job_via,
    jp.job_schedule_type,
    jp.job_work_from_home,
    jp.search_location,
    jp.job_posted_date,
    jp.job_no_degree_mention,
    jp.job_health_insurance,
    jp.job_country,
    jp.salary_rate,
    jp.salary_year_avg,
    jp.salary_hour_avg
FROM job_postings AS jp
LEFT JOIN company_dim AS cd
    ON jp.company_name = cd.name;

SELECT COUNT(*) as job_count FROM job_postings_fact;

(TERMINAL)

┌────────────────┐
│   job_count    │
│     int64      │
├────────────────┤
│    3241760     │
│ (3.24 million) │

SELECT * FROM job_postings_fact LIMIT 5;

(TERMINAL)

┌────────┬────────────┬─────────────────────┬──────────────────────────────────┬───┬───────────────┬─────────────┬─────────────────┬─────────────────┐
│ job_id │ company_id │   job_title_short   │            job_title             │ … │  job_country  │ salary_rate │ salary_year_avg │ salary_hour_avg │
│ int64  │   int64    │       varchar       │             varchar              │ … │    varchar    │   varchar   │     double      │     double      │
├────────┼────────────┼─────────────────────┼──────────────────────────────────┼───┼───────────────┼─────────────┼─────────────────┼─────────────────┤
│   4593 │       4593 │ Data Analyst        │ Data Analyst                     │ … │ United States │ NULL        │            NULL │            NULL │
│   4594 │       4594 │ Data Analyst        │ Data Analyst                     │ … │ United States │ NULL        │            NULL │            NULL │
│   4595 │       4595 │ Data Analyst        │ Data Analyst                     │ … │ United States │ NULL        │            NULL │            NULL │
│   4596 │       4596 │ Senior Data Analyst │ Senior Data Analyst / Platform … │ … │ United States │ NULL        │            NULL │            NULL │
│   4597 │       4597 │ Data Analyst        │ Data Analyst                     │ … │ United States │ NULL        │            NULL │            NULL │
└────────┴────────────┴─────────────────────┴──────────────────────────────────┴───┴───────────────┴─────────────┴─────────────────┴─────────────────┘
  5 rows                                            use .last to show entire result                                             16 columns (8 shown)
SELECT 
    job_id,
    job_title_short,
    salary_hour_avg,
    AVG(salary_hour_avg) OVER()
FROM 
    job_postings_fact;

(TERMINAL)

┌─────────┬───────────────────────┬─────────────────┬──────────────────────────────┐
│ job_id  │    job_title_short    │ salary_hour_avg │ avg(salary_hour_avg) OVER () │
│  int32  │        varchar        │     double      │            double            │
├─────────┼───────────────────────┼─────────────────┼──────────────────────────────┤
│    4593 │ Data Analyst          │            NULL │            47.39431388497357 │
│    4594 │ Data Analyst          │            NULL │            47.39431388497357 │
│    4595 │ Data Analyst          │            NULL │            47.39431388497357 │
│    4596 │ Senior Data Analyst   │            NULL │            47.39431388497357 │
│    4597 │ Data Analyst          │            NULL │            47.39431388497357 │
│    4598 │ Data Analyst          │            NULL │            47.39431388497357 │
│    4599 │ Data Analyst          │            NULL │            47.39431388497357 │
│    4600 │ Data Analyst          │            NULL │            47.39431388497357 │
│    4601 │ Senior Data Analyst   │            NULL │            47.39431388497357 │
│    4602 │ Business Analyst      │            NULL │            47.39431388497357 │
│    4603 │ Data Analyst          │            NULL │            47.39431388497357 │
│    4604 │ Data Analyst          │            NULL │            47.39431388497357 │
│    4605 │ Data Analyst          │            NULL │            47.39431388497357 │
│    4606 │ Data Analyst          │            NULL │            47.39431388497357 │
│    4607 │ Data Analyst          │            NULL │            47.39431388497357 │
│    4608 │ Data Analyst          │            NULL │            47.39431388497357 │
│    4609 │ Data Analyst          │            NULL │            47.39431388497357 │
│    4610 │ Data Analyst          │            20.0 │            47.39431388497357 │
│    4611 │ Data Analyst          │            NULL │            47.39431388497357 │
│    4612 │ Data Analyst          │            NULL │            47.39431388497357 │
│      ·  │      ·                │              ·  │                    ·         │
│      ·  │      ·                │              ·  │                    ·         │
│      ·  │      ·                │              ·  │                    ·         │
│ 1620503 │ Software Engineer     │            NULL │            47.39431388497357 │
│ 1620504 │ Data Engineer         │            NULL │            47.39431388497357 │
│ 1620505 │ Software Engineer     │            NULL │            47.39431388497357 │
│ 1620506 │ Data Engineer         │            NULL │            47.39431388497357 │
│ 1620507 │ Data Scientist        │            NULL │            47.39431388497357 │
│ 1620508 │ Data Engineer         │            NULL │            47.39431388497357 │
│ 1620509 │ Senior Data Scientist │            NULL │            47.39431388497357 │
│ 1620510 │ Data Engineer         │            NULL │            47.39431388497357 │
│ 1620511 │ Software Engineer     │            NULL │            47.39431388497357 │
│ 1620512 │ Data Analyst          │            NULL │            47.39431388497357 │
│ 1620513 │ Data Analyst          │            NULL │            47.39431388497357 │
│ 1620514 │ Data Analyst          │            NULL │            47.39431388497357 │
│ 1620515 │ Data Engineer         │            NULL │            47.39431388497357 │
│ 1620516 │ Senior Data Scientist │            NULL │            47.39431388497357 │
│ 1620517 │ Data Scientist        │            NULL │            47.39431388497357 │
│ 1620518 │ Data Scientist        │            NULL │            47.39431388497357 │
│ 1620519 │ Data Engineer         │            NULL │            47.39431388497357 │
│ 1620520 │ Data Analyst          │            NULL │            47.39431388497357 │
│ 1620521 │ Data Analyst          │            NULL │            47.39431388497357 │
│ 1620522 │ Data Scientist        │            NULL │            47.39431388497357 │
└─────────┴───────────────────────┴─────────────────┴──────────────────────────────┘
  1.62 million rows (40 shown, 1615930 total)                            4 columns

SELECT
    AVG(salary_hour_avg)
FROM 
    job_postings_fact;

(TERMINAL)

┌──────────────────────┐
│ avg(salary_hour_avg) │
│        double        │
├──────────────────────┤
│    47.39431388497357 │
└──────────────────────┘

SELECT 
    job_id,
    job_title_short,
    salary_hour_avg,
    AVG(salary_hour_avg) OVER (
        PARTITION BY job_title_short
    )
FROM 
    job_postings_fact;

(TERMINAL)

┌─────────┬───────────────────────────┬─────────────────┬──────────────────────────────────────────────────────────┐
│ job_id  │      job_title_short      │ salary_hour_avg │ avg(salary_hour_avg) OVER (PARTITION BY job_title_short) │
│  int32  │          varchar          │     double      │                          double                          │
├─────────┼───────────────────────────┼─────────────────┼──────────────────────────────────────────────────────────┤
│  127473 │ Senior Data Scientist     │            NULL │                                        56.96220155410907 │
│  127474 │ Data Analyst              │            67.5 │                                        37.28122352950212 │
│  127475 │ Data Scientist            │            NULL │                                        49.80564666039103 │
│  127476 │ Data Scientist            │            NULL │                                        49.80564666039103 │
│  127477 │ Data Scientist            │            NULL │                                        49.80564666039103 │
│  127478 │ Data Scientist            │            NULL │                                        49.80564666039103 │
│  127479 │ Data Engineer             │            NULL │                                        56.68925185621045 │
│  127480 │ Data Engineer             │            NULL │                                        56.68925185621045 │
│  127481 │ Data Engineer             │            NULL │                                        56.68925185621045 │
│  127482 │ Data Engineer             │            NULL │                                        56.68925185621045 │
│  127483 │ Senior Data Scientist     │            NULL │                                        56.96220155410907 │
│  127484 │ Data Engineer             │            NULL │                                        56.68925185621045 │
│  127485 │ Data Engineer             │            NULL │                                        56.68925185621045 │
│  127486 │ Data Scientist            │            NULL │                                        49.80564666039103 │
│  127487 │ Data Scientist            │            NULL │                                        49.80564666039103 │
│  127488 │ Business Analyst          │            NULL │                                        44.04438655556833 │
│  127489 │ Data Analyst              │            NULL │                                        37.28122352950212 │
│  127490 │ Data Analyst              │            NULL │                                        37.28122352950212 │
│  127491 │ Data Scientist            │            NULL │                                        49.80564666039103 │
│  127492 │ Data Scientist            │            NULL │                                        49.80564666039103 │
│     ·   │       ·                   │              ·  │                                                ·         │
│     ·   │       ·                   │              ·  │                                                ·         │
│     ·   │       ·                   │              ·  │                                                ·         │
│ 1161022 │ Senior Data Engineer      │            NULL │                                        60.28611724573148 │
│ 1161023 │ Data Engineer             │            NULL │                                        56.68925185621045 │
│ 1161024 │ Data Engineer             │            NULL │                                        56.68925185621045 │
│ 1161025 │ Data Scientist            │            NULL │                                        49.80564666039103 │
│ 1161026 │ Cloud Engineer            │            NULL │                                       56.325284177606754 │
│ 1161027 │ Data Scientist            │            NULL │                                        49.80564666039103 │
│ 1161028 │ Data Engineer             │            NULL │                                        56.68925185621045 │
│ 1161029 │ Data Engineer             │            NULL │                                        56.68925185621045 │
│ 1161030 │ Data Engineer             │            NULL │                                        56.68925185621045 │
│ 1161031 │ Data Engineer             │            NULL │                                        56.68925185621045 │
│ 1161032 │ Business Analyst          │            NULL │                                        44.04438655556833 │
│ 1161033 │ Data Engineer             │            NULL │                                        56.68925185621045 │
│ 1161034 │ Data Scientist            │            NULL │                                        49.80564666039103 │
│ 1161035 │ Business Analyst          │            NULL │                                        44.04438655556833 │
│ 1161036 │ Data Engineer             │            NULL │                                        56.68925185621045 │
│ 1161037 │ Data Engineer             │            NULL │                                        56.68925185621045 │
│ 1161038 │ Data Engineer             │            NULL │                                        56.68925185621045 │
│ 1161039 │ Senior Data Engineer      │            NULL │                                        60.28611724573148 │
│ 1161040 │ Data Engineer             │            NULL │                                        56.68925185621045 │
│ 1161041 │ Machine Learning Engineer │            NULL │                                       55.297408856843646 │
└─────────┴───────────────────────────┴─────────────────┴──────────────────────────────────────────────────────────┘
  1.62 million rows (40 shown, 1615930 total)              use .last to show entire result               4 columns

SELECT 
    job_id,
    job_title_short,
    salary_hour_avg,
    AVG(salary_hour_avg) OVER (
        PARTITION BY job_title_short
    )
FROM 
    job_postings_fact
ORDER BY 
    RANDOM()
LIMIT 10;

(TERMINAL)

┌─────────┬───────────────────────────┬─────────────────┬──────────────────────────────────────────────────────────┐
│ job_id  │      job_title_short      │ salary_hour_avg │ avg(salary_hour_avg) OVER (PARTITION BY job_title_short) │
│  int32  │          varchar          │     double      │                          double                          │
├─────────┼───────────────────────────┼─────────────────┼──────────────────────────────────────────────────────────┤
│ 1606328 │ Software Engineer         │            NULL │                                       51.179024824859404 │
│  949501 │ Data Engineer             │            NULL │                                        56.68925185621045 │
│  424732 │ Data Scientist            │            NULL │                                        49.80564666039103 │
│ 1044100 │ Machine Learning Engineer │            NULL │                                       55.297408856843646 │
│ 1034547 │ Data Scientist            │            NULL │                                        49.80564666039103 │
│ 1250845 │ Business Analyst          │            NULL │                                        44.04438655556833 │
│  549082 │ Senior Data Scientist     │            NULL │                                        56.96220155410907 │
│  212842 │ Data Analyst              │            NULL │                                        37.28122352950212 │
│ 1532958 │ Business Analyst          │            NULL │                                        44.04438655556833 │
│ 1529833 │ Data Scientist            │            NULL │                                        49.80564666039103 │
└─────────┴───────────────────────────┴─────────────────┴──────────────────────────────────────────────────────────┘
  10 rows                                                                                                4 columns

SELECT 
    job_id,
    job_title_short,
    company_id,
    salary_hour_avg,
    AVG(salary_hour_avg) OVER (
        PARTITION BY job_title_short, company_id
    )
FROM 
    job_postings_fact
WHERE 
    salary_hour_avg IS NOT NULL 
ORDER BY 
    salary_hour_avg DESC 
LIMIT 10;

(TERMINAL)

┌─────────┬───────────────────────────┬────────────┬─────────────────┬──────────────────────────────────────────────────────────────────────┐
│ job_id  │      job_title_short      │ company_id │ salary_hour_avg │ avg(salary_hour_avg) OVER (PARTITION BY job_title_short, company_id) │
│  int32  │          varchar          │   int32    │     double      │                                double                                │
├─────────┼───────────────────────────┼────────────┼─────────────────┼──────────────────────────────────────────────────────────────────────┤
│  256566 │ Data Analyst              │       9904 │           391.0 │                                                   243.66666666666666 │
│ 1004296 │ Data Scientist            │    1004296 │           250.0 │                                                                250.0 │
│  110897 │ Data Analyst              │       6366 │           242.5 │                                                    50.76218181956898 │
│  646328 │ Data Scientist            │      11544 │           237.5 │                                                              114.875 │
│  210821 │ Data Scientist            │     193180 │           225.0 │                                                                225.0 │
│ 1203880 │ Data Engineer             │      29626 │           221.0 │                                                              106.375 │
│ 1056728 │ Machine Learning Engineer │     749833 │           220.0 │                                                                220.0 │
│  193693 │ Data Analyst              │      67889 │           210.0 │                                                    79.33333333333333 │
│  835655 │ Data Scientist            │       6150 │           200.0 │                                                   145.77272727272728 │
│  835545 │ Senior Data Scientist     │       6150 │           200.0 │                                                   125.50561797752809 │
└─────────┴───────────────────────────┴────────────┴─────────────────┴──────────────────────────────────────────────────────────────────────┘
  10 rows                                                                                                                         5 columns

SELECT 
    job_id,
    job_title_short,
    company_id,
    salary_hour_avg,
    RANK() OVER (
        ORDER BY salary_hour_avg DESC
    ) AS rank_hourly_salary
FROM 
    job_postings_fact
WHERE 
    salary_hour_avg IS NOT NULL 
ORDER BY 
    salary_hour_avg DESC 
LIMIT 10;

(TERMINAL)

┌─────────┬───────────────────────────┬────────────┬─────────────────┬────────────────────┐
│ job_id  │      job_title_short      │ company_id │ salary_hour_avg │ rank_hourly_salary │
│  int32  │          varchar          │   int32    │     double      │       int64        │
├─────────┼───────────────────────────┼────────────┼─────────────────┼────────────────────┤
│  256566 │ Data Analyst              │       9904 │           391.0 │                  1 │
│ 1004296 │ Data Scientist            │    1004296 │           250.0 │                  2 │
│  110897 │ Data Analyst              │       6366 │           242.5 │                  3 │
│  646328 │ Data Scientist            │      11544 │           237.5 │                  4 │
│  210821 │ Data Scientist            │     193180 │           225.0 │                  5 │
│ 1203880 │ Data Engineer             │      29626 │           221.0 │                  6 │
│ 1056728 │ Machine Learning Engineer │     749833 │           220.0 │                  7 │
│  193693 │ Data Analyst              │      67889 │           210.0 │                  8 │
│  833111 │ Data Scientist            │       6150 │           200.0 │                  9 │
│  878774 │ Data Scientist            │       6150 │           200.0 │                  9 │
└─────────┴───────────────────────────┴────────────┴─────────────────┴────────────────────┘
  10 rows                                                                       5 columns

SELECT 
    job_id,
    job_title_short,
    company_id,
    salary_hour_avg,
    RANK() OVER (
        ORDER BY salary_hour_avg DESC
    ) AS rank_hourly_salary
FROM 
    job_postings_fact
WHERE 
    salary_hour_avg IS NOT NULL 
LIMIT 10;

(TERMINAL)

┌─────────┬───────────────────────────┬────────────┬─────────────────┬────────────────────┐
│ job_id  │      job_title_short      │ company_id │ salary_hour_avg │ rank_hourly_salary │
│  int32  │          varchar          │   int32    │     double      │       int64        │
├─────────┼───────────────────────────┼────────────┼─────────────────┼────────────────────┤
│  256566 │ Data Analyst              │       9904 │           391.0 │                  1 │
│ 1004296 │ Data Scientist            │    1004296 │           250.0 │                  2 │
│  110897 │ Data Analyst              │       6366 │           242.5 │                  3 │
│  646328 │ Data Scientist            │      11544 │           237.5 │                  4 │
│  210821 │ Data Scientist            │     193180 │           225.0 │                  5 │
│ 1203880 │ Data Engineer             │      29626 │           221.0 │                  6 │
│ 1056728 │ Machine Learning Engineer │     749833 │           220.0 │                  7 │
│  193693 │ Data Analyst              │      67889 │           210.0 │                  8 │
│  833111 │ Data Scientist            │       6150 │           200.0 │                  9 │
│  878774 │ Data Scientist            │       6150 │           200.0 │                  9 │
└─────────┴───────────────────────────┴────────────┴─────────────────┴────────────────────┘
  10 rows                                                                       5 columns

SELECT 
    job_posted_date,
    job_title_short,
    salary_hour_avg,
    AVG(salary_hour_avg) OVER (
        PARTITION BY job_title_short
        ORDER BY job_posted_date
    ) AS running_avg_hourly_by_title
FROM 
    job_postings_fact
WHERE 
    salary_hour_avg IS NOT NULL 
ORDER BY 
    job_title_short,
    job_posted_date
LIMIT 10;

(TERMINAL)

┌─────────────────────┬──────────────────┬───────────────────┬─────────────────────────────┐
│   job_posted_date   │ job_title_short  │  salary_hour_avg  │ running_avg_hourly_by_title │
│      timestamp      │     varchar      │      double       │           double            │
├─────────────────────┼──────────────────┼───────────────────┼─────────────────────────────┤
│ 2023-01-04 22:57:02 │ Business Analyst │              17.0 │                        17.0 │
│ 2023-01-04 23:44:05 │ Business Analyst │              20.0 │                        18.5 │
│ 2023-01-05 21:02:18 │ Business Analyst │              35.0 │                        24.0 │
│ 2023-01-06 19:02:18 │ Business Analyst │              26.0 │                        24.5 │
│ 2023-01-06 20:03:13 │ Business Analyst │              20.0 │                        23.6 │
│ 2023-01-09 22:02:50 │ Business Analyst │              30.0 │          24.666666666666668 │
│ 2023-01-10 23:19:18 │ Business Analyst │              30.0 │          25.428571428571427 │
│ 2023-01-12 17:01:24 │ Business Analyst │              70.0 │                        31.0 │
│ 2023-01-13 17:04:10 │ Business Analyst │ 25.98500061035156 │           30.44277784559462 │
│ 2023-01-15 19:00:18 │ Business Analyst │              27.0 │          30.098500061035157 │
└─────────────────────┴──────────────────┴───────────────────┴─────────────────────────────┘
  10 rows                                                                        4 columns

-- PARTITION BY & ORDER BY -- Running Average Hourly Salary
SELECT 
    job_posted_date,
    job_title_short,
    salary_hour_avg,
    AVG(salary_hour_avg) OVER (
        PARTITION BY job_title_short
        ORDER BY job_posted_date
    ) AS running_avg_hourly_by_title
FROM 
    job_postings_fact
WHERE 
    salary_hour_avg IS NOT NULL AND
    job_title_short = 'Data Engineer'
ORDER BY 
    job_title_short,
    job_posted_date
LIMIT 10;

(TERMINAL)

┌─────────────────────┬─────────────────┬─────────────────┬─────────────────────────────┐
│   job_posted_date   │ job_title_short │ salary_hour_avg │ running_avg_hourly_by_title │
│      timestamp      │     varchar     │     double      │           double            │
├─────────────────────┼─────────────────┼─────────────────┼─────────────────────────────┤
│ 2023-01-01 23:06:55 │ Data Engineer   │            64.5 │                        64.5 │
│ 2023-01-02 13:08:25 │ Data Engineer   │            25.5 │                        45.0 │
│ 2023-01-02 14:08:27 │ Data Engineer   │            70.0 │          53.333333333333336 │
│ 2023-01-02 14:49:19 │ Data Engineer   │            28.5 │                      47.125 │
│ 2023-01-02 15:07:38 │ Data Engineer   │            62.5 │                        50.2 │
│ 2023-01-03 16:38:29 │ Data Engineer   │            62.5 │                       52.25 │
│ 2023-01-03 16:38:52 │ Data Engineer   │            65.0 │           54.07142857142857 │
│ 2023-01-03 23:33:27 │ Data Engineer   │            24.0 │                     50.3125 │
│ 2023-01-03 23:39:47 │ Data Engineer   │            24.0 │          47.388888888888886 │
│ 2023-01-03 23:51:05 │ Data Engineer   │            20.0 │                       44.65 │
└─────────────────────┴─────────────────┴─────────────────┴─────────────────────────────┘
  10 rows                                                                     4 columns

SELECT 
    job_id,
    job_title_short,
    salary_hour_avg,
    RANK() OVER (
        ORDER BY salary_hour_avg DESC
    ) AS rank_hourly_salary
FROM 
    job_postings_fact
WHERE 
    salary_hour_avg IS NOT NULL 
LIMIT 10;

(TERMINAL)

┌─────────┬───────────────────────────┬─────────────────┬────────────────────┐
│ job_id  │      job_title_short      │ salary_hour_avg │ rank_hourly_salary │
│  int32  │          varchar          │     double      │       int64        │
├─────────┼───────────────────────────┼─────────────────┼────────────────────┤
│  256566 │ Data Analyst              │           391.0 │                  1 │
│ 1004296 │ Data Scientist            │           250.0 │                  2 │
│  110897 │ Data Analyst              │           242.5 │                  3 │
│  646328 │ Data Scientist            │           237.5 │                  4 │
│  210821 │ Data Scientist            │           225.0 │                  5 │
│ 1203880 │ Data Engineer             │           221.0 │                  6 │
│ 1056728 │ Machine Learning Engineer │           220.0 │                  7 │
│  193693 │ Data Analyst              │           210.0 │                  8 │
│  833111 │ Data Scientist            │           200.0 │                  9 │
│  878774 │ Data Scientist            │           200.0 │                  9 │
└─────────┴───────────────────────────┴─────────────────┴────────────────────┘
  10 rows                                                          4 columns

SELECT 
    job_id,
    job_title_short,
    salary_hour_avg,
    RANK() OVER (
        PARTITION BY job_title_short
        ORDER BY salary_hour_avg DESC
    ) AS rank_hourly_salary
FROM 
    job_postings_fact
WHERE 
    salary_hour_avg IS NOT NULL 
ORDER BY 
    job_title_short,
    salary_hour_avg DESC 
LIMIT 10;

(TERMINAL)

┌─────────┬──────────────────┬────────────────────┬────────────────────┐
│ job_id  │ job_title_short  │  salary_hour_avg   │ rank_hourly_salary │
│  int32  │     varchar      │       double       │       int64        │
├─────────┼──────────────────┼────────────────────┼────────────────────┤
│  386534 │ Business Analyst │              132.5 │                  1 │
│ 1566443 │ Business Analyst │              120.0 │                  2 │
│  883923 │ Business Analyst │ 105.63999938964844 │                  3 │
│ 1594378 │ Business Analyst │              105.0 │                  4 │
│  684707 │ Business Analyst │              105.0 │                  4 │
│ 1512193 │ Business Analyst │              100.0 │                  6 │
│  560754 │ Business Analyst │               95.0 │                  7 │
│ 1014166 │ Business Analyst │  93.44499969482422 │                  8 │
│ 1039322 │ Business Analyst │  93.44499969482422 │                  8 │
│  849803 │ Business Analyst │   92.8499984741211 │                 10 │
└─────────┴──────────────────┴────────────────────┴────────────────────┘
  10 rows                                                    4 columns

SELECT 
    job_id,
    job_title_short,
    salary_hour_avg,
    RANK() OVER (
        PARTITION BY job_title_short
        ORDER BY salary_hour_avg DESC
    ) AS rank_hourly_salary
FROM 
    job_postings_fact
WHERE 
    salary_hour_avg IS NOT NULL 
ORDER BY 
    salary_hour_avg DESC,
    job_title_short
LIMIT 10;

(TERMINAL) 

┌─────────┬───────────────────────────┬─────────────────┬────────────────────┐
│ job_id  │      job_title_short      │ salary_hour_avg │ rank_hourly_salary │
│  int32  │          varchar          │     double      │       int64        │
├─────────┼───────────────────────────┼─────────────────┼────────────────────┤
│  256566 │ Data Analyst              │           391.0 │                  1 │
│ 1004296 │ Data Scientist            │           250.0 │                  1 │
│  110897 │ Data Analyst              │           242.5 │                  2 │
│  646328 │ Data Scientist            │           237.5 │                  2 │
│  210821 │ Data Scientist            │           225.0 │                  3 │
│ 1203880 │ Data Engineer             │           221.0 │                  1 │
│ 1056728 │ Machine Learning Engineer │           220.0 │                  1 │
│  193693 │ Data Analyst              │           210.0 │                  3 │
│  452720 │ Data Analyst              │           200.0 │                  4 │
│ 1131796 │ Data Scientist            │           200.0 │                  4 │
└─────────┴───────────────────────────┴─────────────────┴────────────────────┘
  10 rows                                                          4 columns

SELECT 
    job_posted_date,
    job_title_short,
    salary_hour_avg,
    AVG(salary_hour_avg) OVER (
        PARTITION BY job_title_short
    ) AS running_avg_hourly_by_title
FROM 
    job_postings_fact
WHERE 
    salary_hour_avg IS NOT NULL AND
    job_title_short = 'Data Engineer'
ORDER BY 
    job_title_short,
    job_posted_date
LIMIT 10;

(TERMINAL)

┌─────────────────────┬─────────────────┬─────────────────┬─────────────────────────────┐
│   job_posted_date   │ job_title_short │ salary_hour_avg │ running_avg_hourly_by_title │
│      timestamp      │     varchar     │     double      │           double            │
├─────────────────────┼─────────────────┼─────────────────┼─────────────────────────────┤
│ 2023-01-01 23:06:55 │ Data Engineer   │            64.5 │           56.68925185621045 │
│ 2023-01-02 13:08:25 │ Data Engineer   │            25.5 │           56.68925185621045 │
│ 2023-01-02 14:08:27 │ Data Engineer   │            70.0 │           56.68925185621045 │
│ 2023-01-02 14:49:19 │ Data Engineer   │            28.5 │           56.68925185621045 │
│ 2023-01-02 15:07:38 │ Data Engineer   │            62.5 │           56.68925185621045 │
│ 2023-01-03 16:38:29 │ Data Engineer   │            62.5 │           56.68925185621045 │
│ 2023-01-03 16:38:52 │ Data Engineer   │            65.0 │           56.68925185621045 │
│ 2023-01-03 23:33:27 │ Data Engineer   │            24.0 │           56.68925185621045 │
│ 2023-01-03 23:39:47 │ Data Engineer   │            24.0 │           56.68925185621045 │
│ 2023-01-03 23:51:05 │ Data Engineer   │            20.0 │           56.68925185621045 │
└─────────────────────┴─────────────────┴─────────────────┴─────────────────────────────┘
  10 rows                                                                     4 columns

SELECT 
    job_posted_date,
    job_title_short,
    salary_hour_avg,
    MIN(salary_hour_avg) OVER (
        PARTITION BY job_title_short
    ) AS running_avg_hourly_by_title
FROM 
    job_postings_fact
WHERE 
    salary_hour_avg IS NOT NULL AND
    job_title_short = 'Data Engineer'
ORDER BY 
    job_title_short,
    job_posted_date
LIMIT 10;

(TERMINAL)

┌─────────────────────┬─────────────────┬─────────────────┬─────────────────────────────┐
│   job_posted_date   │ job_title_short │ salary_hour_avg │ running_avg_hourly_by_title │
│      timestamp      │     varchar     │     double      │           double            │
├─────────────────────┼─────────────────┼─────────────────┼─────────────────────────────┤
│ 2023-01-01 23:06:55 │ Data Engineer   │            64.5 │                         8.0 │
│ 2023-01-02 13:08:25 │ Data Engineer   │            25.5 │                         8.0 │
│ 2023-01-02 14:08:27 │ Data Engineer   │            70.0 │                         8.0 │
│ 2023-01-02 14:49:19 │ Data Engineer   │            28.5 │                         8.0 │
│ 2023-01-02 15:07:38 │ Data Engineer   │            62.5 │                         8.0 │
│ 2023-01-03 16:38:29 │ Data Engineer   │            62.5 │                         8.0 │
│ 2023-01-03 16:38:52 │ Data Engineer   │            65.0 │                         8.0 │
│ 2023-01-03 23:33:27 │ Data Engineer   │            24.0 │                         8.0 │
│ 2023-01-03 23:39:47 │ Data Engineer   │            24.0 │                         8.0 │
│ 2023-01-03 23:51:05 │ Data Engineer   │            20.0 │                         8.0 │
└─────────────────────┴─────────────────┴─────────────────┴─────────────────────────────┘
  10 rows                                                                     4 columns

SELECT 
    job_posted_date,
    job_title_short,
    salary_hour_avg,
    MAX(salary_hour_avg) OVER (
        PARTITION BY job_title_short
    ) AS running_avg_hourly_by_title
FROM 
    job_postings_fact
WHERE 
    salary_hour_avg IS NOT NULL AND
    job_title_short = 'Data Engineer'
ORDER BY 
    job_title_short,
    job_posted_date
LIMIT 10;

(TERMINAL)

┌─────────────────────┬─────────────────┬─────────────────┬─────────────────────────────┐
│   job_posted_date   │ job_title_short │ salary_hour_avg │ running_avg_hourly_by_title │
│      timestamp      │     varchar     │     double      │           double            │
├─────────────────────┼─────────────────┼─────────────────┼─────────────────────────────┤
│ 2023-01-01 23:06:55 │ Data Engineer   │            64.5 │                       221.0 │
│ 2023-01-02 13:08:25 │ Data Engineer   │            25.5 │                       221.0 │
│ 2023-01-02 14:08:27 │ Data Engineer   │            70.0 │                       221.0 │
│ 2023-01-02 14:49:19 │ Data Engineer   │            28.5 │                       221.0 │
│ 2023-01-02 15:07:38 │ Data Engineer   │            62.5 │                       221.0 │
│ 2023-01-03 16:38:29 │ Data Engineer   │            62.5 │                       221.0 │
│ 2023-01-03 16:38:52 │ Data Engineer   │            65.0 │                       221.0 │
│ 2023-01-03 23:33:27 │ Data Engineer   │            24.0 │                       221.0 │
│ 2023-01-03 23:39:47 │ Data Engineer   │            24.0 │                       221.0 │
│ 2023-01-03 23:51:05 │ Data Engineer   │            20.0 │                       221.0 │
└─────────────────────┴─────────────────┴─────────────────┴─────────────────────────────┘
  10 rows                                                                     4 columns

SELECT 
    job_posted_date,
    job_title_short,
    salary_hour_avg,
    SUM(salary_hour_avg) OVER (
        PARTITION BY job_title_short
    ) AS running_avg_hourly_by_title
FROM 
    job_postings_fact
WHERE 
    salary_hour_avg IS NOT NULL AND
    job_title_short = 'Data Engineer'
ORDER BY 
    job_title_short,
    job_posted_date
LIMIT 10;

(TERMINAL)

┌─────────────────────┬─────────────────┬─────────────────┬─────────────────────────────┐
│   job_posted_date   │ job_title_short │ salary_hour_avg │ running_avg_hourly_by_title │
│      timestamp      │     varchar     │     double      │           double            │
├─────────────────────┼─────────────────┼─────────────────┼─────────────────────────────┤
│ 2023-01-01 23:06:55 │ Data Engineer   │            64.5 │           337981.3195667267 │
│ 2023-01-02 13:08:25 │ Data Engineer   │            25.5 │           337981.3195667267 │
│ 2023-01-02 14:08:27 │ Data Engineer   │            70.0 │           337981.3195667267 │
│ 2023-01-02 14:49:19 │ Data Engineer   │            28.5 │           337981.3195667267 │
│ 2023-01-02 15:07:38 │ Data Engineer   │            62.5 │           337981.3195667267 │
│ 2023-01-03 16:38:29 │ Data Engineer   │            62.5 │           337981.3195667267 │
│ 2023-01-03 16:38:52 │ Data Engineer   │            65.0 │           337981.3195667267 │
│ 2023-01-03 23:33:27 │ Data Engineer   │            24.0 │           337981.3195667267 │
│ 2023-01-03 23:39:47 │ Data Engineer   │            24.0 │           337981.3195667267 │
│ 2023-01-03 23:51:05 │ Data Engineer   │            20.0 │           337981.3195667267 │
└─────────────────────┴─────────────────┴─────────────────┴─────────────────────────────┘
  10 rows                                                                     4 columns

SELECT 
    job_posted_date,
    job_title_short,
    salary_hour_avg,
    SUM(salary_hour_avg) OVER (
        PARTITION BY job_title_short
        ORDER BY job_posted_date
    ) AS running_avg_hourly_by_title
FROM 
    job_postings_fact
WHERE 
    salary_hour_avg IS NOT NULL AND
    job_title_short = 'Data Engineer'
ORDER BY 
    job_title_short,
    job_posted_date
LIMIT 10;

(TERMINAL)

┌─────────────────────┬─────────────────┬─────────────────┬─────────────────────────────┐
│   job_posted_date   │ job_title_short │ salary_hour_avg │ running_avg_hourly_by_title │
│      timestamp      │     varchar     │     double      │           double            │
├─────────────────────┼─────────────────┼─────────────────┼─────────────────────────────┤
│ 2023-01-01 23:06:55 │ Data Engineer   │            64.5 │           337981.3195667267 │
│ 2023-01-02 13:08:25 │ Data Engineer   │            25.5 │           337981.3195667267 │
│ 2023-01-02 14:08:27 │ Data Engineer   │            70.0 │           337981.3195667267 │
│ 2023-01-02 14:49:19 │ Data Engineer   │            28.5 │           337981.3195667267 │
│ 2023-01-02 15:07:38 │ Data Engineer   │            62.5 │           337981.3195667267 │
│ 2023-01-03 16:38:29 │ Data Engineer   │            62.5 │           337981.3195667267 │
│ 2023-01-03 16:38:52 │ Data Engineer   │            65.0 │           337981.3195667267 │
│ 2023-01-03 23:33:27 │ Data Engineer   │            24.0 │           337981.3195667267 │
│ 2023-01-03 23:39:47 │ Data Engineer   │            24.0 │           337981.3195667267 │
│ 2023-01-03 23:51:05 │ Data Engineer   │            20.0 │           337981.3195667267 │
└─────────────────────┴─────────────────┴─────────────────┴─────────────────────────────┘
  10 rows                                                                     4 columns

SELECT 
    job_posted_date,
    job_title_short,
    salary_hour_avg,
    MAX(salary_hour_avg) OVER (
        PARTITION BY job_title_short
        ORDER BY job_posted_date
    ) AS running_avg_hourly_by_title
FROM 
    job_postings_fact
WHERE 
    salary_hour_avg IS NOT NULL AND
    job_title_short = 'Data Engineer'
ORDER BY 
    job_title_short,
    job_posted_date
LIMIT 10;

(TERMINAL)

│   job_posted_date   │ job_title_short │ salary_hour_avg │ running_avg_hourly_by_title │
│      timestamp      │     varchar     │     double      │           double            │
├─────────────────────┼─────────────────┼─────────────────┼─────────────────────────────┤
│ 2023-01-01 23:06:55 │ Data Engineer   │            64.5 │                        64.5 │
│ 2023-01-02 13:08:25 │ Data Engineer   │            25.5 │                        64.5 │
│ 2023-01-02 14:08:27 │ Data Engineer   │            70.0 │                        70.0 │
│ 2023-01-02 14:49:19 │ Data Engineer   │            28.5 │                        70.0 │
│ 2023-01-02 15:07:38 │ Data Engineer   │            62.5 │                        70.0 │
│ 2023-01-03 16:38:29 │ Data Engineer   │            62.5 │                        70.0 │
│ 2023-01-03 16:38:52 │ Data Engineer   │            65.0 │                        70.0 │
│ 2023-01-03 23:33:27 │ Data Engineer   │            24.0 │                        70.0 │
│ 2023-01-03 23:39:47 │ Data Engineer   │            24.0 │                        70.0 │
│ 2023-01-03 23:51:05 │ Data Engineer   │            20.0 │                        70.0 │
└─────────────────────┴─────────────────┴─────────────────┴─────────────────────────────┘
  10 rows                                                                     4 columns

-- Ranking Functions - RANK() VS DENSE_RANK 

SELECT
    job_id,
    job_title_short,
    salary_hour_avg,
    RANK() OVER (
        ORDER BY salary_hour_avg DESC 
    ) AS rank_hourly_salary
FROM 
    job_postings_fact
WHERE 
    salary_hour_avg IS NOT NULL
LIMIT 10; 

(TERMINAL)

┌─────────┬───────────────────────────┬─────────────────┬────────────────────┐
│ job_id  │      job_title_short      │ salary_hour_avg │ rank_hourly_salary │
│  int32  │          varchar          │     double      │       int64        │
├─────────┼───────────────────────────┼─────────────────┼────────────────────┤
│  256566 │ Data Analyst              │           391.0 │                  1 │
│ 1004296 │ Data Scientist            │           250.0 │                  2 │
│  110897 │ Data Analyst              │           242.5 │                  3 │
│  646328 │ Data Scientist            │           237.5 │                  4 │
│  210821 │ Data Scientist            │           225.0 │                  5 │
│ 1203880 │ Data Engineer             │           221.0 │                  6 │
│ 1056728 │ Machine Learning Engineer │           220.0 │                  7 │
│  193693 │ Data Analyst              │           210.0 │                  8 │
│  833111 │ Data Scientist            │           200.0 │                  9 │
│  878774 │ Data Scientist            │           200.0 │                  9 │
└─────────┴───────────────────────────┴─────────────────┴────────────────────┘
  10 rows                                                          4 columns

SELECT
    job_id,
    job_title_short,
    salary_hour_avg,
    RANK() OVER (
        ORDER BY salary_hour_avg DESC 
    ) AS rank_hourly_salary
FROM 
    job_postings_fact
WHERE 
    salary_hour_avg IS NOT NULL
ORDER BY 
    salary_hour_avg DESC
LIMIT 140; 

(TERMINAL)

┌─────────┬───────────────────────────┬─────────────────┬────────────────────┐
│ job_id  │      job_title_short      │ salary_hour_avg │ rank_hourly_salary │
│  int32  │          varchar          │     double      │       int64        │
├─────────┼───────────────────────────┼─────────────────┼────────────────────┤
│  256566 │ Data Analyst              │           391.0 │                  1 │
│ 1004296 │ Data Scientist            │           250.0 │                  2 │
│  110897 │ Data Analyst              │           242.5 │                  3 │
│  646328 │ Data Scientist            │           237.5 │                  4 │
│  210821 │ Data Scientist            │           225.0 │                  5 │
│ 1203880 │ Data Engineer             │           221.0 │                  6 │
│ 1056728 │ Machine Learning Engineer │           220.0 │                  7 │
│  193693 │ Data Analyst              │           210.0 │                  8 │
│  847692 │ Data Scientist            │           200.0 │                  9 │
│  865570 │ Data Scientist            │           200.0 │                  9 │
│  887790 │ Data Scientist            │           200.0 │                  9 │
│  848264 │ Data Scientist            │           200.0 │                  9 │
│  882364 │ Senior Data Scientist     │           200.0 │                  9 │
│  835827 │ Data Scientist            │           200.0 │                  9 │
│ 1143799 │ Data Scientist            │           200.0 │                  9 │
│ 1131796 │ Data Scientist            │           200.0 │                  9 │
│  835635 │ Data Scientist            │           200.0 │                  9 │
│ 1151299 │ Data Scientist            │           200.0 │                  9 │
│  852280 │ Senior Data Scientist     │           200.0 │                  9 │
│  873956 │ Senior Data Scientist     │           200.0 │                  9 │
│     ·   │       ·                   │             ·   │                  · │
│     ·   │       ·                   │             ·   │                  · │
│     ·   │       ·                   │             ·   │                  · │
│ 1139796 │ Data Scientist            │           200.0 │                  9 │
│  833111 │ Data Scientist            │           200.0 │                  9 │
│  879148 │ Data Scientist            │           200.0 │                  9 │
│  839416 │ Data Scientist            │           200.0 │                  9 │
│  887533 │ Senior Data Scientist     │           200.0 │                  9 │
│ 1118775 │ Data Scientist            │           200.0 │                  9 │
│  843071 │ Senior Data Scientist     │           200.0 │                  9 │
│ 1141823 │ Data Scientist            │           200.0 │                  9 │
│  861495 │ Data Scientist            │           200.0 │                  9 │
│ 1125269 │ Data Scientist            │           200.0 │                  9 │
│  839214 │ Senior Data Scientist     │           200.0 │                  9 │
│  835545 │ Senior Data Scientist     │           200.0 │                  9 │
│  865851 │ Senior Data Scientist     │           200.0 │                  9 │
│  852240 │ Data Scientist            │           200.0 │                  9 │
│  873934 │ Senior Data Scientist     │           200.0 │                  9 │
│  879072 │ Machine Learning Engineer │           200.0 │                  9 │
│  873992 │ Senior Data Scientist     │           200.0 │                  9 │
│  852183 │ Senior Data Scientist     │           200.0 │                  9 │
│ 1240360 │ Data Engineer             │           195.0 │                139 │
│  307062 │ Data Scientist            │           187.5 │                140 │
└─────────┴───────────────────────────┴─────────────────┴────────────────────┘
  140 rows (40 shown)       use .last to show entire result        4 columns

SELECT
    job_id,
    job_title_short,
    salary_hour_avg,
    DENSE_RANK() OVER (
        ORDER BY salary_hour_avg DESC 
    ) AS rank_hourly_salary
FROM 
    job_postings_fact
WHERE 
    salary_hour_avg IS NOT NULL
ORDER BY 
    salary_hour_avg DESC
LIMIT 140; 

(TERMINAL)

┌─────────┬───────────────────────────┬─────────────────┬────────────────────┐
│ job_id  │      job_title_short      │ salary_hour_avg │ rank_hourly_salary │
│  int32  │          varchar          │     double      │       int64        │
├─────────┼───────────────────────────┼─────────────────┼────────────────────┤
│  256566 │ Data Analyst              │           391.0 │                  1 │
│ 1004296 │ Data Scientist            │           250.0 │                  2 │
│  110897 │ Data Analyst              │           242.5 │                  3 │
│  646328 │ Data Scientist            │           237.5 │                  4 │
│  210821 │ Data Scientist            │           225.0 │                  5 │
│ 1203880 │ Data Engineer             │           221.0 │                  6 │
│ 1056728 │ Machine Learning Engineer │           220.0 │                  7 │
│  193693 │ Data Analyst              │           210.0 │                  8 │
│  835489 │ Data Scientist            │           200.0 │                  9 │
│  835652 │ Senior Data Scientist     │           200.0 │                  9 │
│  835671 │ Data Scientist            │           200.0 │                  9 │
│  835678 │ Senior Data Scientist     │           200.0 │                  9 │
│  878774 │ Data Scientist            │           200.0 │                  9 │
│  865553 │ Senior Data Scientist     │           200.0 │                  9 │
│  839247 │ Data Scientist            │           200.0 │                  9 │
│  839506 │ Data Scientist            │           200.0 │                  9 │
│  835655 │ Data Scientist            │           200.0 │                  9 │
│  848211 │ Data Scientist            │           200.0 │                  9 │
│  848264 │ Data Scientist            │           200.0 │                  9 │
│  852185 │ Data Scientist            │           200.0 │                  9 │
│     ·   │       ·                   │             ·   │                  · │
│     ·   │       ·                   │             ·   │                  · │
│     ·   │       ·                   │             ·   │                  · │
│  865694 │ Data Scientist            │           200.0 │                  9 │
│  839416 │ Data Scientist            │           200.0 │                  9 │
│  835827 │ Data Scientist            │           200.0 │                  9 │
│  847692 │ Data Scientist            │           200.0 │                  9 │
│ 1143799 │ Data Scientist            │           200.0 │                  9 │
│  839232 │ Data Scientist            │           200.0 │                  9 │
│ 1133917 │ Data Scientist            │           200.0 │                  9 │
│ 1141823 │ Data Scientist            │           200.0 │                  9 │
│ 1149517 │ Data Scientist            │           200.0 │                  9 │
│  887804 │ Senior Data Scientist     │           200.0 │                  9 │
│ 1129597 │ Data Scientist            │           200.0 │                  9 │
│ 1118775 │ Data Scientist            │           200.0 │                  9 │
│ 1131796 │ Data Scientist            │           200.0 │                  9 │
│  839217 │ Senior Data Scientist     │           200.0 │                  9 │
│ 1156892 │ Data Scientist            │           200.0 │                  9 │
│ 1115709 │ Data Scientist            │           200.0 │                  9 │
│ 1139796 │ Data Scientist            │           200.0 │                  9 │
│  887678 │ Senior Data Scientist     │           200.0 │                  9 │
│ 1240360 │ Data Engineer             │           195.0 │                 10 │
│  307062 │ Data Scientist            │           187.5 │                 11 │
└─────────┴───────────────────────────┴─────────────────┴────────────────────┘
  140 rows (40 shown)       use .last to show entire result        4 columns

-- ROW NUMBER() - Providing a new job_id

SELECT *
FROM 
    job_postings_fact
ORDER BY 
    job_posted_date
LIMIT 20;

(TERMINAL)

┌────────┬────────────┬─────────────────────┬──────────────────────────────────────┬───┬───────────────┬─────────────┬─────────────────┬─────────────────┐
│ job_id │ company_id │   job_title_short   │              job_title               │ … │  job_country  │ salary_rate │ salary_year_avg │ salary_hour_avg │
│ int32  │   int32    │       varchar       │               varchar                │ … │    varchar    │   varchar   │     double      │     double      │
├────────┼────────────┼─────────────────────┼──────────────────────────────────────┼───┼───────────────┼─────────────┼─────────────────┼─────────────────┤
│   4593 │       4593 │ Data Analyst        │ Data Analyst                         │ … │ United States │ NULL        │            NULL │            NULL │
│   4594 │       4594 │ Data Analyst        │ Data Analyst                         │ … │ United States │ NULL        │            NULL │            NULL │
│   4595 │       4595 │ Data Analyst        │ Data Analyst                         │ … │ United States │ NULL        │            NULL │            NULL │
│   4596 │       4596 │ Senior Data Analyst │ Senior Data Analyst / Platform Expe… │ … │ United States │ NULL        │            NULL │            NULL │
│   4597 │       4597 │ Data Analyst        │ Data Analyst                         │ … │ United States │ NULL        │            NULL │            NULL │
│   4598 │       4598 │ Data Analyst        │ Jr. Data Analyst                     │ … │ United States │ NULL        │            NULL │            NULL │
│   4599 │       4599 │ Data Analyst        │ Data Analyst                         │ … │ United States │ NULL        │            NULL │            NULL │
│   4600 │       4600 │ Data Analyst        │ Loyalty Data Analyst III             │ … │ United States │ NULL        │            NULL │            NULL │
│   4601 │       4601 │ Senior Data Analyst │ Senior data analyst                  │ … │ United States │ NULL        │            NULL │            NULL │
│   4602 │       4602 │ Business Analyst    │ Business Analyst - Taxonomy/Ontology │ … │ United States │ NULL        │            NULL │            NULL │
│   4603 │       4603 │ Data Analyst        │ Technical Data Analyst / Designer -… │ … │ United States │ NULL        │            NULL │            NULL │
│   4604 │       4604 │ Data Analyst        │ Neuroscience Research Data Analyst   │ … │ United States │ NULL        │            NULL │            NULL │
│   4605 │       4605 │ Data Analyst        │ Data Analyst                         │ … │ United States │ NULL        │            NULL │            NULL │
│   4606 │       4606 │ Data Analyst        │ BI Data Analyst                      │ … │ United States │ NULL        │            NULL │            NULL │
│   4607 │       4607 │ Data Analyst        │ EDI Data Analyst                     │ … │ United States │ NULL        │            NULL │            NULL │
│   4608 │       4608 │ Data Analyst        │ Data Analyst for Member Contact Cen… │ … │ United States │ NULL        │            NULL │            NULL │
│   4609 │       4609 │ Data Analyst        │ BI Data Analyst                      │ … │ United States │ NULL        │            NULL │            NULL │
│   4610 │       4610 │ Data Analyst        │ Data Analyst, Partner Operations (E… │ … │ United States │ hour        │            NULL │            20.0 │
│   4611 │       4611 │ Data Analyst        │ Guidewire Policy Data Analyst        │ … │ United States │ NULL        │            NULL │            NULL │
│   4612 │       4612 │ Data Analyst        │ Sr. Data Analyst                     │ … │ United States │ NULL        │            NULL │            NULL │
└────────┴────────────┴─────────────────────┴──────────────────────────────────────┴───┴───────────────┴─────────────┴─────────────────┴─────────────────┘
  20 rows                                              use .last to show entire result                                              16 columns (8 shown)

SELECT 
    *,
    ROW_NUMBER() OVER (
        ORDER BY job_posted_date
    )
FROM 
    job_postings_fact
ORDER BY 
    job_posted_date
LIMIT 20;

(TERMINAL)

┌────────┬────────────┬─────────────────────┬───────────────────────────────┬───┬─────────────┬─────────────────┬─────────────────┬──────────────────────┐
│ job_id │ company_id │   job_title_short   │           job_title           │ … │ salary_rate │ salary_year_avg │ salary_hour_avg │ row_number() OVER (… │
│ int32  │   int32    │       varchar       │            varchar            │ … │   varchar   │     double      │     double      │        int64         │
├────────┼────────────┼─────────────────────┼───────────────────────────────┼───┼─────────────┼─────────────────┼─────────────────┼──────────────────────┤
│   4593 │       4593 │ Data Analyst        │ Data Analyst                  │ … │ NULL        │            NULL │            NULL │                    1 │
│   4594 │       4594 │ Data Analyst        │ Data Analyst                  │ … │ NULL        │            NULL │            NULL │                    2 │
│   4595 │       4595 │ Data Analyst        │ Data Analyst                  │ … │ NULL        │            NULL │            NULL │                    3 │
│   4596 │       4596 │ Senior Data Analyst │ Senior Data Analyst / Platfo… │ … │ NULL        │            NULL │            NULL │                    4 │
│   4597 │       4597 │ Data Analyst        │ Data Analyst                  │ … │ NULL        │            NULL │            NULL │                    5 │
│   4598 │       4598 │ Data Analyst        │ Jr. Data Analyst              │ … │ NULL        │            NULL │            NULL │                    6 │
│   4599 │       4599 │ Data Analyst        │ Data Analyst                  │ … │ NULL        │            NULL │            NULL │                    7 │
│   4600 │       4600 │ Data Analyst        │ Loyalty Data Analyst III      │ … │ NULL        │            NULL │            NULL │                    8 │
│   4601 │       4601 │ Senior Data Analyst │ Senior data analyst           │ … │ NULL        │            NULL │            NULL │                    9 │
│   4602 │       4602 │ Business Analyst    │ Business Analyst - Taxonomy/… │ … │ NULL        │            NULL │            NULL │                   10 │
│   4603 │       4603 │ Data Analyst        │ Technical Data Analyst / Des… │ … │ NULL        │            NULL │            NULL │                   11 │
│   4604 │       4604 │ Data Analyst        │ Neuroscience Research Data A… │ … │ NULL        │            NULL │            NULL │                   12 │
│   4605 │       4605 │ Data Analyst        │ Data Analyst                  │ … │ NULL        │            NULL │            NULL │                   13 │
│   4606 │       4606 │ Data Analyst        │ BI Data Analyst               │ … │ NULL        │            NULL │            NULL │                   14 │
│   4607 │       4607 │ Data Analyst        │ EDI Data Analyst              │ … │ NULL        │            NULL │            NULL │                   15 │
│   4608 │       4608 │ Data Analyst        │ Data Analyst for Member Cont… │ … │ NULL        │            NULL │            NULL │                   16 │
│   4609 │       4609 │ Data Analyst        │ BI Data Analyst               │ … │ NULL        │            NULL │            NULL │                   17 │
│   4611 │       4611 │ Data Analyst        │ Guidewire Policy Data Analyst │ … │ NULL        │            NULL │            NULL │                   19 │
│   4612 │       4612 │ Data Analyst        │ Sr. Data Analyst              │ … │ NULL        │            NULL │            NULL │                   20 │
│   4610 │       4610 │ Data Analyst        │ Data Analyst, Partner Operat… │ … │ hour        │            NULL │            20.0 │                   18 │
└────────┴────────────┴─────────────────────┴───────────────────────────────┴───┴─────────────┴─────────────────┴─────────────────┴──────────────────────┘
  20 rows                                              use .last to show entire result                                              17 columns (8 shown)

SELECT
    job_id,
    job_title_short,
    salary_hour_avg,
    ROW_NUMBER() OVER (
        ORDER BY salary_hour_avg DESC 
    ) AS rank_hourly_salary
FROM 
    job_postings_fact
WHERE 
    salary_hour_avg IS NOT NULL
ORDER BY 
    salary_hour_avg DESC
LIMIT 140; 

(TIMELESS)

┌─────────┬───────────────────────────┬─────────────────┬────────────────────┐
│ job_id  │      job_title_short      │ salary_hour_avg │ rank_hourly_salary │
│  int32  │          varchar          │     double      │       int64        │
├─────────┼───────────────────────────┼─────────────────┼────────────────────┤
│  256566 │ Data Analyst              │           391.0 │                  1 │
│ 1004296 │ Data Scientist            │           250.0 │                  2 │
│  110897 │ Data Analyst              │           242.5 │                  3 │
│  646328 │ Data Scientist            │           237.5 │                  4 │
│  210821 │ Data Scientist            │           225.0 │                  5 │
│ 1203880 │ Data Engineer             │           221.0 │                  6 │
│ 1056728 │ Machine Learning Engineer │           220.0 │                  7 │
│  193693 │ Data Analyst              │           210.0 │                  8 │
│  833111 │ Data Scientist            │           200.0 │                  9 │
│ 1143799 │ Data Scientist            │           200.0 │                123 │
│  835827 │ Data Scientist            │           200.0 │                 16 │
│  861089 │ Senior Data Scientist     │           200.0 │                 34 │
│  839214 │ Senior Data Scientist     │           200.0 │                 17 │
│  852280 │ Senior Data Scientist     │           200.0 │                 31 │
│  887804 │ Senior Data Scientist     │           200.0 │                 72 │
│  852183 │ Senior Data Scientist     │           200.0 │                 27 │
│  839232 │ Data Scientist            │           200.0 │                 19 │
│  865635 │ Data Scientist            │           200.0 │                 48 │
│  865694 │ Data Scientist            │           200.0 │                 50 │
│  887790 │ Data Scientist            │           200.0 │                 71 │
│     ·   │       ·                   │             ·   │                  · │
│     ·   │       ·                   │             ·   │                  · │
│     ·   │       ·                   │             ·   │                  · │
│  887533 │ Senior Data Scientist     │           200.0 │                104 │
│  882344 │ Senior Data Scientist     │           200.0 │                 63 │
│  887380 │ Senior Data Scientist     │           200.0 │                110 │
│  861495 │ Data Scientist            │           200.0 │                 38 │
│  873931 │ Senior Data Scientist     │           200.0 │                 55 │
│  887642 │ Senior Data Scientist     │           200.0 │                 66 │
│  848264 │ Data Scientist            │           200.0 │                 26 │
│  848211 │ Data Scientist            │           200.0 │                 24 │
│  835671 │ Data Scientist            │           200.0 │                 13 │
│  839217 │ Senior Data Scientist     │           200.0 │                 18 │
│  856692 │ Data Scientist            │           200.0 │                 33 │
│  882364 │ Senior Data Scientist     │           200.0 │                 64 │
│  865847 │ Data Scientist            │           200.0 │                 52 │
│  865851 │ Senior Data Scientist     │           200.0 │                 53 │
│  839331 │ Senior Data Scientist     │           200.0 │                107 │
│  839416 │ Data Scientist            │           200.0 │                108 │
│  847695 │ Data Scientist            │           200.0 │                 78 │
│  452720 │ Data Analyst              │           200.0 │                117 │
│ 1240360 │ Data Engineer             │           195.0 │                139 │
│  307062 │ Data Scientist            │           187.5 │                140 │
└─────────┴───────────────────────────┴─────────────────┴────────────────────┘
  140 rows (40 shown)       use .last to show entire result        4 columns

-- LAG() - Time Based Comparison of Company Yearly Salary

SELECT 
    job_id,
    company_id,
    job_title,
    job_title_short,
    job_posted_date,
    salary_year_avg,
    LAG(salary_year_avg) OVER (
        PARTITION BY company_id
        ORDER BY job_posted_date
    ) AS previous_posting_salary
FROM    
    job_postings_fact
WHERE 
    salary_year_avg IS NOT NULL
ORDER BY 
    company_id, job_posted_date
LIMIT 60;

(TERMINAL)

┌─────────┬────────────┬───────────────────────────────────────┬───────────────────────┬─────────────────────┬─────────────────┬─────────────────────────┐
│ job_id  │ company_id │               job_title               │    job_title_short    │   job_posted_date   │ salary_year_avg │ previous_posting_salary │
│  int32  │   int32    │                varchar                │        varchar        │      timestamp      │     double      │         double          │
├─────────┼────────────┼───────────────────────────────────────┼───────────────────────┼─────────────────────┼─────────────────┼─────────────────────────┤
│  842003 │       4593 │ Data Scientist                        │ Data Scientist        │ 2024-01-30 14:28:11 │         75000.0 │                    NULL │
│  995381 │       4593 │ Lead Data Engineer                    │ Data Engineer         │ 2024-05-02 16:08:57 │        150000.0 │                 75000.0 │
│  128388 │       4594 │ Data Scientist                        │ Data Scientist        │ 2023-02-14 06:02:22 │         90000.0 │                    NULL │
│  134272 │       4594 │ AI/ML Health Data Scientist - Senior… │ Senior Data Scientist │ 2023-02-16 11:06:48 │        112450.0 │                 90000.0 │
│  143916 │       4594 │ Data Scientist                        │ Data Scientist        │ 2023-02-21 07:23:56 │         90000.0 │                112450.0 │
│  159423 │       4594 │ Data Scientist - Analyst              │ Data Scientist        │ 2023-02-28 10:52:05 │         90000.0 │                 90000.0 │
│  164436 │       4594 │ Data Scientist - Senior Consultant    │ Data Scientist        │ 2023-03-02 09:49:47 │         90000.0 │                 90000.0 │
│  167525 │       4594 │ AI/ML Health Data Scientist - Senior… │ Senior Data Scientist │ 2023-03-03 11:03:16 │        115000.0 │                 90000.0 │
│  179599 │       4594 │ Data Analyst - Business Intelligence  │ Data Analyst          │ 2023-03-09 09:00:18 │        129050.0 │                115000.0 │
│  235865 │       4594 │ Cleared Data Scientist                │ Data Scientist        │ 2023-04-06 09:57:40 │        115000.0 │                129050.0 │
│  320213 │       4594 │ Data Scientist, Senior Consultant     │ Data Scientist        │ 2023-05-16 12:40:22 │         90000.0 │                115000.0 │
│  324613 │       4594 │ AI/ML Health Data Scientist - Senior… │ Senior Data Scientist │ 2023-05-24 09:04:38 │        112450.0 │                 90000.0 │
│  327941 │       4594 │ AI/ML Health Data Scientist - Senior… │ Senior Data Scientist │ 2023-05-25 18:04:36 │        112450.0 │                112450.0 │
│  361103 │       4594 │ AI/ML Health Data Science Managing C… │ Data Scientist        │ 2023-06-12 03:04:10 │        142550.0 │                112450.0 │
│  363685 │       4594 │ Database and Data Analyst             │ Data Analyst          │ 2023-06-13 08:00:03 │        115000.0 │                142550.0 │
│  372043 │       4594 │ Database and Data Analyst             │ Data Analyst          │ 2023-06-16 22:00:13 │        116250.0 │                115000.0 │
│  372044 │       4594 │ Database and Data Analyst             │ Data Analyst          │ 2023-06-16 22:00:21 │        116250.0 │                116250.0 │
│  378568 │       4594 │ Cleared Data Scientist - Data Mining… │ Data Scientist        │ 2023-06-20 15:02:44 │         84800.0 │                116250.0 │
│  390355 │       4594 │ Cleared Data Scientist - Data Mining… │ Data Scientist        │ 2023-06-26 08:02:57 │         84800.0 │                 84800.0 │
│  390367 │       4594 │ Financial Data Science, Senior Consu… │ Senior Data Scientist │ 2023-06-26 08:05:17 │        112450.0 │                 84800.0 │
│     ·   │         ·  │            ·                          │       ·               │          ·          │            ·    │                    ·    │
│     ·   │         ·  │            ·                          │       ·               │          ·          │            ·    │                    ·    │
│     ·   │         ·  │            ·                          │       ·               │          ·          │            ·    │                    ·    │
│  781700 │       4594 │ Data Science Consultant               │ Data Scientist        │ 2023-12-25 09:01:40 │        100000.0 │                 72000.0 │
│  801450 │       4594 │ Big Data Analyst                      │ Data Analyst          │ 2024-01-06 08:00:50 │         80000.0 │                100000.0 │
│  840111 │       4594 │ Data Scientist                        │ Data Scientist        │ 2024-01-29 15:38:00 │         75000.0 │                 80000.0 │
│  865929 │       4594 │ Data Scientist                        │ Data Scientist        │ 2024-02-12 11:12:23 │         75000.0 │                 75000.0 │
│  865934 │       4594 │ Data Science                          │ Data Scientist        │ 2024-02-12 11:12:45 │        100000.0 │                 75000.0 │
│  879740 │       4594 │ Data Science Consultant               │ Data Scientist        │ 2024-02-19 16:12:09 │        100000.0 │                100000.0 │
│  896270 │       4594 │ Senior Consultant (full time) - Frau… │ Data Analyst          │ 2024-02-28 07:50:55 │        136500.0 │                100000.0 │
│  898520 │       4594 │ Senior Consultant (full time) - Frau… │ Data Analyst          │ 2024-02-29 08:00:14 │        136500.0 │                136500.0 │
│  899932 │       4594 │ Data Scientist                        │ Data Scientist        │ 2024-02-29 19:02:36 │        100000.0 │                136500.0 │
│ 1211909 │       4594 │ Consultant Manager-Pharma Biotech Da… │ Data Scientist        │ 2024-10-05 12:01:10 │        136500.0 │                100000.0 │
│ 1212494 │       4594 │ Associate Director, Data Analytics    │ Data Analyst          │ 2024-10-06 11:00:35 │        151782.0 │                136500.0 │
│ 1337452 │       4594 │ Business Intelligence Analyst         │ Business Analyst      │ 2025-01-29 21:00:16 │        130500.0 │                151782.0 │
│ 1608236 │       4594 │ Lead Analyst, People Analytics        │ Data Scientist        │ 2025-06-18 17:00:11 │        150500.0 │                130500.0 │
│  142923 │       4598 │ Senior Analyst Planning, Forecasting… │ Business Analyst      │ 2023-02-20 17:00:10 │         85000.0 │                    NULL │
│  586669 │       4598 │ Analytics Supervisor                  │ Senior Data Analyst   │ 2023-09-22 16:02:56 │         78500.0 │                 85000.0 │
│ 1097057 │       4598 │ Data Scientist                        │ Data Scientist        │ 2024-07-11 18:04:11 │        135000.0 │                 78500.0 │
│ 1610710 │       4598 │ Marketing Analyst                     │ Business Analyst      │ 2025-06-20 22:00:59 │        128000.0 │                135000.0 │
│    9006 │       4599 │ Data Analyst, Reporting               │ Data Analyst          │ 2023-01-02 08:29:05 │        111202.0 │                    NULL │
│   76921 │       4599 │ Senior People Analytics Analyst (San… │ Data Scientist        │ 2023-01-25 07:01:04 │        185000.0 │                111202.0 │
│   79945 │       4599 │ Data Analyst, Developer Relations     │ Data Analyst          │ 2023-01-26 03:04:13 │        111175.0 │                185000.0 │
└─────────┴────────────┴───────────────────────────────────────┴───────────────────────┴─────────────────────┴─────────────────┴─────────────────────────┘
  60 rows (40 shown)                                              use .last to show entire result                                              7 columns

SELECT 
    job_id,
    company_id,
    job_title,
    job_title_short,
    job_posted_date,
    salary_year_avg
    LAG(salary_year_avg) OVER (
        PARTITION BY company_id
        ORDER BY job_posted_date
    ) AS previous_posting_salary
    salary_year_avg - LAG(salary_year_avg) OVER (
        PARTITION BY company_id
        ORDER BY job_posted_date
    ) AS salary_change,
FROM    
    job_postings_fact
WHERE 
    salary_year_avg IS NOT NULL
ORDER BY 
    company_id, job_posted_date
LIMIT 60;

SELECT 
    job_id,
    company_id,
    job_title,
    job_title_short,
    job_posted_date,
    salary_year_avg,
    LEAD(salary_year_avg) OVER (
        PARTITION BY company_id
        ORDER BY job_posted_date
    ) AS next_posting_salary,
    salary_year_avg - LEAD(salary_year_avg) OVER (
        PARTITION BY company_id
        ORDER BY job_posted_date
    ) AS salary_change,
FROM    
    job_postings_fact
WHERE 
    salary_year_avg IS NOT NULL
ORDER BY 
    company_id, job_posted_date
LIMIT 60;

(TERMINAL)

┌─────────┬────────────┬───────────────────────────┬───────────────────────┬─────────────────────┬─────────────────┬─────────────────────┬───────────────┐
│ job_id  │ company_id │         job_title         │    job_title_short    │   job_posted_date   │ salary_year_avg │ next_posting_salary │ salary_change │
│  int32  │   int32    │          varchar          │        varchar        │      timestamp      │     double      │       double        │    double     │
├─────────┼────────────┼───────────────────────────┼───────────────────────┼─────────────────────┼─────────────────┼─────────────────────┼───────────────┤
│  842003 │       4593 │ Data Scientist            │ Data Scientist        │ 2024-01-30 14:28:11 │         75000.0 │            150000.0 │      -75000.0 │
│  995381 │       4593 │ Lead Data Engineer        │ Data Engineer         │ 2024-05-02 16:08:57 │        150000.0 │                NULL │          NULL │
│  128388 │       4594 │ Data Scientist            │ Data Scientist        │ 2023-02-14 06:02:22 │         90000.0 │            112450.0 │      -22450.0 │
│  134272 │       4594 │ AI/ML Health Data Scient… │ Senior Data Scientist │ 2023-02-16 11:06:48 │        112450.0 │             90000.0 │       22450.0 │
│  143916 │       4594 │ Data Scientist            │ Data Scientist        │ 2023-02-21 07:23:56 │         90000.0 │             90000.0 │           0.0 │
│  159423 │       4594 │ Data Scientist - Analyst  │ Data Scientist        │ 2023-02-28 10:52:05 │         90000.0 │             90000.0 │           0.0 │
│  164436 │       4594 │ Data Scientist - Senior … │ Data Scientist        │ 2023-03-02 09:49:47 │         90000.0 │            115000.0 │      -25000.0 │
│  167525 │       4594 │ AI/ML Health Data Scient… │ Senior Data Scientist │ 2023-03-03 11:03:16 │        115000.0 │            129050.0 │      -14050.0 │
│  179599 │       4594 │ Data Analyst - Business … │ Data Analyst          │ 2023-03-09 09:00:18 │        129050.0 │            115000.0 │       14050.0 │
│  235865 │       4594 │ Cleared Data Scientist    │ Data Scientist        │ 2023-04-06 09:57:40 │        115000.0 │             90000.0 │       25000.0 │
│  320213 │       4594 │ Data Scientist, Senior C… │ Data Scientist        │ 2023-05-16 12:40:22 │         90000.0 │            112450.0 │      -22450.0 │
│  324613 │       4594 │ AI/ML Health Data Scient… │ Senior Data Scientist │ 2023-05-24 09:04:38 │        112450.0 │            112450.0 │           0.0 │
│  327941 │       4594 │ AI/ML Health Data Scient… │ Senior Data Scientist │ 2023-05-25 18:04:36 │        112450.0 │            142550.0 │      -30100.0 │
│  361103 │       4594 │ AI/ML Health Data Scienc… │ Data Scientist        │ 2023-06-12 03:04:10 │        142550.0 │            115000.0 │       27550.0 │
│  363685 │       4594 │ Database and Data Analyst │ Data Analyst          │ 2023-06-13 08:00:03 │        115000.0 │            116250.0 │       -1250.0 │
│  372043 │       4594 │ Database and Data Analyst │ Data Analyst          │ 2023-06-16 22:00:13 │        116250.0 │            116250.0 │           0.0 │
│  372044 │       4594 │ Database and Data Analyst │ Data Analyst          │ 2023-06-16 22:00:21 │        116250.0 │             84800.0 │       31450.0 │
│  378568 │       4594 │ Cleared Data Scientist -… │ Data Scientist        │ 2023-06-20 15:02:44 │         84800.0 │             84800.0 │           0.0 │
│  390355 │       4594 │ Cleared Data Scientist -… │ Data Scientist        │ 2023-06-26 08:02:57 │         84800.0 │            112450.0 │      -27650.0 │
│  390367 │       4594 │ Financial Data Science, … │ Senior Data Scientist │ 2023-06-26 08:05:17 │        112450.0 │             90000.0 │       22450.0 │
│     ·   │         ·  │            ·              │       ·               │          ·          │            ·    │                ·    │          ·    │
│     ·   │         ·  │            ·              │       ·               │          ·          │            ·    │                ·    │          ·    │
│     ·   │         ·  │            ·              │       ·               │          ·          │            ·    │                ·    │          ·    │
│  781700 │       4594 │ Data Science Consultant   │ Data Scientist        │ 2023-12-25 09:01:40 │        100000.0 │             80000.0 │       20000.0 │
│  801450 │       4594 │ Big Data Analyst          │ Data Analyst          │ 2024-01-06 08:00:50 │         80000.0 │             75000.0 │        5000.0 │
│  840111 │       4594 │ Data Scientist            │ Data Scientist        │ 2024-01-29 15:38:00 │         75000.0 │             75000.0 │           0.0 │
│  865929 │       4594 │ Data Scientist            │ Data Scientist        │ 2024-02-12 11:12:23 │         75000.0 │            100000.0 │      -25000.0 │
│  865934 │       4594 │ Data Science              │ Data Scientist        │ 2024-02-12 11:12:45 │        100000.0 │            100000.0 │           0.0 │
│  879740 │       4594 │ Data Science Consultant   │ Data Scientist        │ 2024-02-19 16:12:09 │        100000.0 │            136500.0 │      -36500.0 │
│  896270 │       4594 │ Senior Consultant (full … │ Data Analyst          │ 2024-02-28 07:50:55 │        136500.0 │            136500.0 │           0.0 │
│  898520 │       4594 │ Senior Consultant (full … │ Data Analyst          │ 2024-02-29 08:00:14 │        136500.0 │            100000.0 │       36500.0 │
│  899932 │       4594 │ Data Scientist            │ Data Scientist        │ 2024-02-29 19:02:36 │        100000.0 │            136500.0 │      -36500.0 │
│ 1211909 │       4594 │ Consultant Manager-Pharm… │ Data Scientist        │ 2024-10-05 12:01:10 │        136500.0 │            151782.0 │      -15282.0 │
│ 1212494 │       4594 │ Associate Director, Data… │ Data Analyst          │ 2024-10-06 11:00:35 │        151782.0 │            130500.0 │       21282.0 │
│ 1337452 │       4594 │ Business Intelligence An… │ Business Analyst      │ 2025-01-29 21:00:16 │        130500.0 │            150500.0 │      -20000.0 │
│ 1608236 │       4594 │ Lead Analyst, People Ana… │ Data Scientist        │ 2025-06-18 17:00:11 │        150500.0 │                NULL │          NULL │
│  142923 │       4598 │ Senior Analyst Planning,… │ Business Analyst      │ 2023-02-20 17:00:10 │         85000.0 │             78500.0 │        6500.0 │
│  586669 │       4598 │ Analytics Supervisor      │ Senior Data Analyst   │ 2023-09-22 16:02:56 │         78500.0 │            135000.0 │      -56500.0 │
│ 1097057 │       4598 │ Data Scientist            │ Data Scientist        │ 2024-07-11 18:04:11 │        135000.0 │            128000.0 │        7000.0 │
│ 1610710 │       4598 │ Marketing Analyst         │ Business Analyst      │ 2025-06-20 22:00:59 │        128000.0 │                NULL │          NULL │
│    9006 │       4599 │ Data Analyst, Reporting   │ Data Analyst          │ 2023-01-02 08:29:05 │        111202.0 │            185000.0 │      -73798.0 │
│   76921 │       4599 │ Senior People Analytics … │ Data Scientist        │ 2023-01-25 07:01:04 │        185000.0 │            111175.0 │       73825.0 │
│   79945 │       4599 │ Data Analyst, Developer … │ Data Analyst          │ 2023-01-26 03:04:13 │        111175.0 │            166000.0 │      -54825.0 │
└─────────┴────────────┴───────────────────────────┴───────────────────────┴─────────────────────┴─────────────────┴─────────────────────┴───────────────┘
  60 rows (40 shown)                                              use .last to show entire result                                              8 columns



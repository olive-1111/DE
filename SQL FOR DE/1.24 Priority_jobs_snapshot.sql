CREATE OR REPLACE TABLE main.priority_jobs_snapshot (
    job_id              INTEGER PRIMARY KEY,
    job_title_short     VARCHAR,
    company_name        VARCHAR,
    job_posted_date     TIMESTAMP,
    salary_year_avg     DOUBLE,
    priority_lvl        INTEGER,
    updated_at          TIMESTAMP
);

INSERT INTO main.priority_jobs_snapshot (
    job_id,
    job_title_short,
    company_name,
    job_posted_date,
    salary_year_avg,
    priority_lvl,
    updated_at 
)
SELECT 
    jpf.job_id,
    jpf.job_title_short,
    cd.name AS company_name,
    jpf.job_posted_date,
    jpf.salary_year_avg,
    r.priority_lvl,
    CURRENT_TIMESTAMP,
FROM 
    data_jobs.job_postings_fact AS jpf
LEFT JOIN data_jobs.company_dim AS cd
    ON jpf.company_id = cd.company_id
INNER JOIN staging.priority_roles AS r 
    ON jpf.job_title_short = r.role_name;

SELECT 
    job_title_short,
    COUNT(*) AS job_count,
    MIN(priority_lvl) AS priority_lvl,
    MIN(updated_at) AS updated_at
FROM priority_jobs_snapshot
GROUP BY job_title_short
ORDER BY job_count DESC;

(TERMINAL)

┌──────────────────────┬───────────┬──────────────┬────────────────────────────┐
│   job_title_short    │ job_count │ priority_lvl │         updated_at         │
│       varchar        │   int64   │    int32     │         timestamp          │
├──────────────────────┼───────────┼──────────────┼────────────────────────────┤
│ Data Engineer        │    391957 │            1 │ 2026-12-27 17:31:28.125356 │
│ Software Engineer    │     92271 │            3 │ 2026-12-27 17:31:28.125356 │
│ Senior Data Engineer │     91295 │            1 │ 2026-12-27 17:31:28.125356 │
└──────────────────────┴───────────┴──────────────┴────────────────────────────┘
1.24 Priority_jobs_snapshot.sql

-- Create TEMP table

SELECT 
    jpf.job_id,
    jpf.job_title_short,
    cd.name AS company_name,
    jpf.job_posted_date,
    jpf.salary_year_avg,
    r.priority_lvl,
    CURRENT_TIMESTAMP AS updated_at
FROM 
    data_jobs.job_postings_fact AS jpf
LEFT JOIN data_jobs.company_dim AS cd
    ON jpf.company_id = cd.company_id
INNER JOIN staging.priority_roles AS r 
    ON jpf.job_title_short = r.role_name;

(TERMINAL)

┌────────┬──────────────────────┬───────────────────────────┬─────────────────────┬─────────────────┬──────────────┬───────────────────────────┐
│ job_id │   job_title_short    │       company_name        │   job_posted_date   │ salary_year_avg │ priority_lvl │        updated_at         │
│ int32  │       varchar        │          varchar          │      timestamp      │     double      │    int32     │ timestamp with time zone  │
├────────┼──────────────────────┼───────────────────────────┼─────────────────────┼─────────────────┼──────────────┼───────────────────────────┤
│ 127479 │ Data Engineer        │ LHH                       │ 2023-02-13 18:07:11 │        130000.0 │            1 │ 2026-12-27 18:01:36.4029… │
│ 127480 │ Data Engineer        │ Prosum                    │ 2023-02-13 18:07:49 │        132500.0 │            1 │ 2026-12-27 18:01:36.4029… │
│ 127481 │ Data Engineer        │ Georgia IT, Inc.          │ 2023-02-13 18:08:21 │            NULL │            1 │ 2026-12-27 18:01:36.4029… │
│ 127482 │ Data Engineer        │ West Advanced Technologi… │ 2023-02-13 18:08:51 │            NULL │            1 │ 2026-12-27 18:01:36.4029… │
│ 127484 │ Data Engineer        │ Altamira                  │ 2023-02-13 18:10:16 │            NULL │            1 │ 2026-12-27 18:01:36.4029… │
│ 127485 │ Data Engineer        │ The Mom Project           │ 2023-02-13 18:10:31 │            NULL │            1 │ 2026-12-27 18:01:36.4029… │
│ 127498 │ Data Engineer        │ Axelon Services Corporat… │ 2023-02-13 18:14:03 │            NULL │            1 │ 2026-12-27 18:01:36.4029… │
│ 127500 │ Senior Data Engineer │ Turing                    │ 2023-02-13 18:14:25 │            NULL │            1 │ 2026-12-27 18:01:36.4029… │
│ 127502 │ Data Engineer        │ Turing                    │ 2023-02-13 18:14:27 │            NULL │            1 │ 2026-12-27 18:01:36.4029… │
│ 127505 │ Senior Data Engineer │ Turing                    │ 2023-02-13 18:14:45 │            NULL │            1 │ 2026-12-27 18:01:36.4029… │
│ 127510 │ Software Engineer    │ Wunderman Thompson        │ 2023-02-13 18:15:33 │            NULL │            3 │ 2026-12-27 18:01:36.4029… │
│ 127512 │ Data Engineer        │ Darwin Recruitment        │ 2023-02-13 18:16:06 │            NULL │            1 │ 2026-12-27 18:01:36.4029… │
│ 127513 │ Data Engineer        │ Capstone Investment Advi… │ 2023-02-13 18:16:14 │            NULL │            1 │ 2026-12-27 18:01:36.4029… │
│ 127514 │ Data Engineer        │ Boston Consulting Group … │ 2023-02-13 18:16:14 │            NULL │            1 │ 2026-12-27 18:01:36.4029… │
│ 127518 │ Data Engineer        │ Alstom                    │ 2023-02-13 18:22:30 │            NULL │            1 │ 2026-12-27 18:01:36.4029… │
│ 127519 │ Software Engineer    │ AmyData Solutions Inc     │ 2023-02-13 18:28:16 │            NULL │            3 │ 2026-12-27 18:01:36.4029… │
│ 127523 │ Data Engineer        │ Visa                      │ 2023-02-13 18:29:10 │            NULL │            1 │ 2026-12-27 18:01:36.4029… │
│ 127524 │ Data Engineer        │ Commonwealth Bank         │ 2023-02-13 18:29:15 │            NULL │            1 │ 2026-12-27 18:01:36.4029… │
│ 127530 │ Data Engineer        │ Yotta                     │ 2023-02-13 18:31:19 │            NULL │            1 │ 2026-12-27 18:01:36.4029… │
│ 127531 │ Senior Data Engineer │ Decathlon Technology      │ 2023-02-13 18:31:38 │            NULL │            1 │ 2026-12-27 18:01:36.4029… │
│    ·   │       ·              │     ·                     │          ·          │              ·  │            · │             ·             │
│    ·   │       ·              │     ·                     │          ·          │              ·  │            · │             ·             │
│    ·   │       ·              │     ·                     │          ·          │              ·  │            · │             ·             │
│ 594652 │ Data Engineer        │ YipitData                 │ 2023-09-27 08:07:33 │        125000.0 │            1 │ 2026-12-27 18:01:36.4029… │
│ 594660 │ Software Engineer    │ INSIGNIA RESOURCES PANAM… │ 2023-09-27 08:11:41 │            NULL │            3 │ 2026-12-27 18:01:36.4029… │
│ 594661 │ Software Engineer    │ Canonical - Jobs          │ 2023-09-27 08:11:41 │            NULL │            3 │ 2026-12-27 18:01:36.4029… │
│ 594663 │ Senior Data Engineer │ Techcombank (TCB)         │ 2023-09-27 08:11:51 │            NULL │            1 │ 2026-12-27 18:01:36.4029… │
│ 594669 │ Senior Data Engineer │ Codash Solutions          │ 2023-09-27 08:12:45 │            NULL │            1 │ 2026-12-27 18:01:36.4029… │
│ 594670 │ Data Engineer        │ Beckon Delve Infotech Pv… │ 2023-09-27 08:12:50 │            NULL │            1 │ 2026-12-27 18:01:36.4029… │
│ 594671 │ Data Engineer        │ 66degrees                 │ 2023-09-27 08:12:55 │            NULL │            1 │ 2026-12-27 18:01:36.4029… │
│ 594673 │ Data Engineer        │ K2 Partnering             │ 2023-09-27 08:13:44 │            NULL │            1 │ 2026-12-27 18:01:36.4029… │
│ 594674 │ Data Engineer        │ Bluetab, an IBM Company   │ 2023-09-27 08:13:46 │            NULL │            1 │ 2026-12-27 18:01:36.4029… │
│ 594677 │ Software Engineer    │ Peak Support              │ 2023-09-27 08:14:19 │            NULL │            3 │ 2026-12-27 18:01:36.4029… │
│ 594678 │ Data Engineer        │ Boldr                     │ 2023-09-27 08:14:19 │            NULL │            1 │ 2026-12-27 18:01:36.4029… │
│ 594680 │ Data Engineer        │ CS GROUP                  │ 2023-09-27 08:15:09 │            NULL │            1 │ 2026-12-27 18:01:36.4029… │
│ 594681 │ Senior Data Engineer │ Wingcopter                │ 2023-09-27 08:15:11 │            NULL │            1 │ 2026-12-27 18:01:36.4029… │
│ 594682 │ Data Engineer        │ Thieme Compliance GmbH    │ 2023-09-27 08:15:16 │            NULL │            1 │ 2026-12-27 18:01:36.4029… │
│ 594684 │ Senior Data Engineer │ Mercedes Benz Tech Innov… │ 2023-09-27 08:15:21 │            NULL │            1 │ 2026-12-27 18:01:36.4029… │
│ 594688 │ Data Engineer        │ HappyHomes                │ 2023-09-27 08:16:15 │            NULL │            1 │ 2026-12-27 18:01:36.4029… │
│ 594690 │ Data Engineer        │ Fetch                     │ 2023-09-27 08:17:17 │            NULL │            1 │ 2026-12-27 18:01:36.4029… │
│ 594691 │ Data Engineer        │ MSys Inc.                 │ 2023-09-27 08:18:05 │            NULL │            1 │ 2026-12-27 18:01:36.4029… │
│ 594692 │ Senior Data Engineer │ Volvo Group               │ 2023-09-27 08:18:36 │            NULL │            1 │ 2026-12-27 18:01:36.4029… │
│ 594694 │ Software Engineer    │ Source.ag                 │ 2023-09-27 08:19:03 │            NULL │            3 │ 2026-12-27 18:01:36.4029… │
└────────┴──────────────────────┴───────────────────────────┴─────────────────────┴─────────────────┴──────────────┴───────────────────────────┘
  575523 rows (40 shown)                                       use .last to show entire result                                       7 columns

-- UPDATE STATEMENT
WITH src_priority_jobs AS (
                SELECT
                    jpf.job_id,
                    r.priority_lvl,
                    CURRENT_TIMESTAMP AS updated_at
                FROM data_jobs.job_postings_fact AS jpf
                INNER JOIN jobs_mart.staging.priority_roles AS r
                    ON jpf.job_title_short = r.role_name
            )
            UPDATE jobs_mart.main.priority_jobs_snapshot AS tgt
            SET
                priority_lvl = src.priority_lvl,
                updated_at = src.updated_at
            FROM src_priority_jobs AS src
            WHERE tgt.job_id = src.job_id
              AND tgt.priority_lvl IS DISTINCT FROM src.priority_lvl;

--INSERT STATEMENT
WITH src_priority_jobs AS (
    SELECT
        jpf.job_id,
        jpf.job_title_short,
        cd.name AS company_name,
        jpf.job_posted_date,
        jpf.salary_year_avg,
        r.priority_lvl,
        CURRENT_TIMESTAMP AS updated_at
    FROM data_jobs.job_postings_fact AS jpf
    LEFT JOIN data_jobs.company_dim AS cd
        ON jpf.company_id = cd.company_id
    INNER JOIN jobs_mart.staging.priority_roles AS r
        ON jpf.job_title_short = r.role_name
)
INSERT INTO jobs_mart.main.priority_jobs_snapshot (
    job_id,
    job_title_short,
    company_name,
    job_posted_date,
    salary_year_avg,
    priority_lvl,
    updated_at
)
SELECT
    src.job_id,
    src.job_title_short,
    src.company_name,
    src.job_posted_date,
    src.salary_year_avg,
    src.priority_lvl,
    src.updated_at
FROM src_priority_jobs AS src
WHERE NOT EXISTS (
    SELECT 1
    FROM jobs_mart.main.priority_jobs_snapshot AS tgt
    WHERE tgt.job_id = src.job_id
);

-- DELETE STATEMENT 
WITH src_priority_jobs AS (
    SELECT
        jpf.job_id,
        jpf.job_title_short,
        cd.name AS company_name,
        jpf.job_posted_date,
        jpf.salary_year_avg,
        r.priority_lvl,
        CURRENT_TIMESTAMP AS updated_at
    FROM data_jobs.job_postings_fact AS jpf
    LEFT JOIN data_jobs.company_dim AS cd
        ON jpf.company_id = cd.company_id
    INNER JOIN jobs_mart.staging.priority_roles AS r
        ON jpf.job_title_short = r.role_name
)
DELETE FROM jobs_mart.main.priority_jobs_snapshot AS tgt
WHERE NOT EXISTS (
    SELECT 1
    FROM src_priority_jobs AS src
    WHERE src.job_id = tgt.job_id
);


-- MERGE INTO 
WITH src_priority_jobs AS (
    SELECT
        jpf.job_id,
        jpf.job_title_short,
        cd.name AS company_name,
        jpf.job_posted_date,
        jpf.salary_year_avg,
        r.priority_lvl,
        CURRENT_TIMESTAMP AS updated_at
    FROM data_jobs.job_postings_fact AS jpf
    LEFT JOIN data_jobs.company_dim AS cd
        ON jpf.company_id = cd.company_id
    INNER JOIN jobs_mart.staging.priority_roles AS r
        ON jpf.job_title_short = r.role_name
)
MERGE INTO jobs_mart.main.priority_jobs_snapshot AS tgt
USING src_priority_jobs AS src
    ON tgt.job_id = src.job_id
WHEN MATCHED AND tgt.priority_lvl IS DISTINCT FROM src.priority_lvl THEN
    UPDATE SET
        priority_lvl = src.priority_lvl,
        updated_at = src.updated_at
WHEN NOT MATCHED THEN
    INSERT (
        job_id,
        job_title_short,
        company_name,
        job_posted_date,
        salary_year_avg,
        priority_lvl,
        updated_at
    )
    VALUES (
        src.job_id,
        src.job_title_short,
        src.company_name,
        src.job_posted_date,
        src.salary_year_avg,
        src.priority_lvl,
        src.updated_at
    )
WHEN NOT MATCHED BY SOURCE THEN
    DELETE;

-- FINAL CHECK QUERY
WITH src_priority_jobs AS (
    SELECT
        jpf.job_id,
        jpf.job_title_short,
        cd.name AS company_name,
        jpf.job_posted_date,
        jpf.salary_year_avg,
        r.priority_lvl,
        CURRENT_TIMESTAMP AS updated_at
    FROM data_jobs.job_postings_fact AS jpf
    LEFT JOIN data_jobs.company_dim AS cd
        ON jpf.company_id = cd.company_id
    INNER JOIN jobs_mart.staging.priority_roles AS r
        ON jpf.job_title_short = r.role_name
) 
SELECT 
    job_title_short,
    COUNT(*) AS job_count,
    MIN(priority_lvl) AS priority_lvl,
    MIN(updated_at) AS updated_at
FROM priority_jobs_snapshot
GROUP BY job_title_short
ORDER BY job_count DESC;

(TERMINAL)

┌──────────────────────┬───────────┬──────────────┬────────────────────────────┐
│   job_title_short    │ job_count │ priority_lvl │         updated_at         │
│       varchar        │   int64   │    int32     │         timestamp          │
├──────────────────────┼───────────┼──────────────┼────────────────────────────┤
│ Data Engineer        │    391957 │            1 │ 2026-12-27 17:31:28.125356 │
│ Software Engineer    │     92271 │            3 │ 2026-12-27 17:31:28.125356 │
│ Senior Data Engineer │     91295 │            1 │ 2026-12-27 17:31:28.125356 │
└──────────────────────┴───────────┴──────────────┴────────────────────────────┘

--  CTAs for Creating Table
CREATE OR REPLACE TABLE priority_jobs_snapshot AS
SELECT 
    jpf.job_id,
    jpf.job_title_short,
    cd.name AS company_name,
    jpf.job_posted_date,
    jpf.salary_year_avg,
    r.priority_lvl,
    CURRENT_TIMESTAMP AS updated_at
FROM 
    data_jobs.job_postings_fact AS jpf
LEFT JOIN data_jobs.company_dim AS cd
    ON jpf.company_id = cd.company_id
INNER JOIN staging.priority_roles AS r 
    ON jpf.job_title_short = r.role_name;




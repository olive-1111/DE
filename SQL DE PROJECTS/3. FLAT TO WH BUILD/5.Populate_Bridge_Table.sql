WITH parsed_skills AS (
    SELECT DISTINCT
        jpf.job_id,
        TRIM(skill.unnest::VARCHAR) AS skill
    FROM job_postings_fact AS jpf
    INNER JOIN job_postings AS jp
        ON jpf.job_title = jp.job_title
        AND jpf.job_posted_date = jp.job_posted_date
        AND jpf.job_location IS NOT DISTINCT FROM jp.job_location
    CROSS JOIN UNNEST(
        STRING_SPLIT(
            REPLACE(REPLACE(REPLACE(jp.job_skills, '[', ''), ']', ''), '''', ''),
            ','
        )
    ) AS skill
    WHERE jp.job_skills IS NOT NULL
        AND jp.job_skills != '[]'
        AND skill.unnest IS NOT NULL
        AND LENGTH(TRIM(skill.unnest::VARCHAR)) > 0
)
INSERT INTO skills_job_dim (skill_id, job_id)
SELECT DISTINCT
    sd.skill_id,
    ps.job_id
FROM parsed_skills AS ps
INNER JOIN skills_dim AS sd
    ON ps.skill = sd.skills;

SELECT COUNT(*) as bridge_count FROM skills_job_dim;

(TERMINAL)

┌─────────────────┐
│  bridge_count   │
│      int64      │
├─────────────────┤
│    35353726     │
│ (35.35 million) │
└─────────────────┘

SELECT * FROM skills_job_dim LIMIT 10;

(TERMINAL)

┌──────────┬────────┐
│ skill_id │ job_id │
│  int64   │ int64  │
├──────────┼────────┤
│        0 │   4593 │
│        0 │   4594 │
│        1 │   4594 │
│        2 │   4594 │
│        0 │   4595 │
│        0 │   4596 │
│        0 │   4597 │
│        1 │   4597 │
│        2 │   4599 │
│        1 │   4599 │
└──────────┴────────┘
       10 rows     
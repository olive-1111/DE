INSERT INTO skills_dim (skill_id, skills)
SELECT
    ROW_NUMBER() OVER (ORDER BY skills) AS skill_id,
    skills
FROM (
    SELECT DISTINCT
        TRIM(skill) AS skills
    FROM (
        SELECT
            UNNEST(
                STRING_SPLIT(
                    REPLACE(REPLACE(REPLACE(job_skills, '[', ''), ']', ''), '''', ''),
                    ','
                )
            ) AS skill
        FROM job_postings
        WHERE job_skills IS NOT NULL
            AND job_skills != '[]'
    )
    WHERE skill != ''
        AND skill IS NOT NULL
)
ORDER BY skills;

SELECT COUNT(*) as skills_count FROM skills_dim;

(TERMINAL)

┌──────────────┐
│ skills_count │
│    int64     │
├──────────────┤
│          517 │
└──────────────┘

SELECT * FROM skills_dim LIMIT 10;

(TERMINAL)

┌──────────┬────────────┬─────────────┐
│ skill_id │   skills   │    type     │
│  int32   │  varchar   │   varchar   │
├──────────┼────────────┼─────────────┤
│        0 │ sql        │ programming │
│        1 │ python     │ programming │
│        2 │ r          │ programming │
│        3 │ go         │ programming │
│        4 │ matlab     │ programming │
│        5 │ crystal    │ programming │
│        6 │ javascript │ programming │
│        7 │ scala      │ programming │
│        8 │ sas        │ programming │
│        9 │ nosql      │ programming │
└──────────┴────────────┴─────────────┘
  10 rows                   3 columns

-- Array Intro
SELECT [1,2,3];

(TERMINAL)

┌──────────────────────────┐
│ main.list_value(1, 2, 3) │
│         int32[]          │
├──────────────────────────┤
│ [1, 2, 3]                │
└──────────────────────────┘

(TERMINAL)

SELECT ['python','sql','r']; 

┌───────────────────────────────────────┐
│ main.list_value('python', 'sql', 'r') │
│               varchar[]               │
├───────────────────────────────────────┤
│ [python, sql, r]                      │
└───────────────────────────────────────┘

SELECT ['python','sql','r'] AS skills_array;

(TERMINAL)

┌──────────────────┐
│   skills_array   │
│    varchar[]     │
├──────────────────┤
│ [python, sql, r] │
└──────────────────┘

SELECT 'python' AS skill 
UNION ALL 
SELECT 'sql' 
UNION ALL 
SELECT 'r';

(TERMINAL)
┌─────────┐
│  skill  │
│ varchar │
├─────────┤
│ python  │
│ sql     │
│ r       │
└─────────┘

WITH skills AS (
    SELECT 'python' AS skill 
    UNION ALL 
    SELECT 'sql' 
    UNION ALL 
    SELECT 'r'
)
SELECT skill
FROM skills;

(TERMINAL)

┌─────────┐
│  skill  │
│ varchar │
├─────────┤
│ python  │
│ sql     │
│ r       │
└─────────┘

WITH skills AS (
    SELECT 'python' AS skill 
    UNION ALL 
    SELECT 'sql' 
    UNION ALL 
    SELECT 'r'
)
SELECT ARRAY_AGG(skill) AS skills_array
FROM skills;

(TERMINAL)

┌──────────────────┐
│   skills_array   │
│    varchar[]     │
├──────────────────┤
│ [sql, python, r] │
└──────────────────┘

WITH skills AS (
    SELECT 'python' AS skill 
    UNION ALL 
    SELECT 'sql' 
    UNION ALL 
    SELECT 'r'
)
SELECT LIST(skill) AS skills_array
FROM skills;

(TERMINAL)

┌──────────────────┐
│   skills_array   │
│    varchar[]     │
├──────────────────┤
│ [python, sql, r] │
└──────────────────┘

WITH skills AS (
    SELECT 'python' AS skill
    UNION ALL
    SELECT 'sql'
    UNION ALL
    SELECT 'r'
),
skills_array AS (
    SELECT ARRAY_AGG(skill) AS skills_array
    FROM skills
)
SELECT
    skills_array
FROM skills_array;

(TERMINAL)

┌──────────────────┐
│   skills_array   │
│    varchar[]     │
├──────────────────┤
│ [sql, python, r] │
└──────────────────┘

WITH skills AS (
    SELECT 'python' AS skill 
    UNION ALL 
    SELECT 'sql' 
    UNION ALL 
    SELECT 'r'
), skills_array AS (
    SELECT ARRAY_AGG(skill ORDER BY skill) AS skills
    FROM skills
)
SELECT 
    skills[1] AS first_skill
FROM skills_array;

(TERMINAL)

┌──────────────────┐
│   skills_array   │
│    varchar[]     │
├──────────────────┤
│ [sql, python, r] │
└──────────────────┘

WITH skills AS (
    SELECT 'python' AS skill 
    UNION ALL 
    SELECT 'sql' 
    UNION ALL 
    SELECT 'r'
), skills_array AS (
    SELECT ARRAY_AGG(skill ORDER BY skill) AS skills
    FROM skills
)
SELECT 
    skills[1] AS first_skill,
    skills[2] AS second_skill,
    skills[3] AS third_skill,
FROM skills_array;

(TERMINAL)

┌─────────────┬──────────────┬─────────────┐
│ first_skill │ second_skill │ third_skill │
│   varchar   │   varchar    │   varchar   │
├─────────────┼──────────────┼─────────────┤
│ python      │ r            │ sql         │
└─────────────┴──────────────┴─────────────┘

-- STRUCT
SELECT { skill: 'python', type: 'programming' } AS skill_struct;

(TERMINAL)

┌────────────────────────────────────────┐
│              skill_struct              │
│ struct(skill varchar, "type" varchar)  │
├────────────────────────────────────────┤
│ {'skill': python, 'type': programming} │
└────────────────────────────────────────┘

WITH skill_struct AS (
    SELECT
        STRUCT_PACK(
            skill := 'python',
            type := 'programming'
        ) AS s
)
SELECT
    s
FROM skill_struct;

(TERMINAL)

┌────────────────────────────────────────┐
│                   s                    │
│ struct(skill varchar, "type" varchar)  │
├────────────────────────────────────────┤
│ {'skill': python, 'type': programming} │
└────────────────────────────────────────┘

 SELECT 'python' AS skill, 'programming' AS type
    UNION ALL 
    SELECT 'sql', 'query_language'
    UNION ALL 
    SELECT 'r', 'programming';

(TERMINAL)

┌─────────┬────────────────┐
│  skill  │      type      │
│ varchar │    varchar     │
├─────────┼────────────────┤
│ python  │ programming    │
│ sql     │ query_language │
│ r       │ programming    │
└─────────┴────────────────┘

WITH skill_table AS (
    SELECT 'python' AS skill, 'programming' AS types
    UNION ALL 
    SELECT 'sql', 'query_language'
    UNION ALL 
    SELECT 'r', 'programming'
)
SELECT
    STRUCT_PACK(
        skills := skill,
        type := types
    ) AS skill_struct
FROM skill_table;

(TERMINAL)

┌─────────────────────────────────────────┐
│              skill_struct               │
│ struct(skills varchar, "type" varchar)  │
├─────────────────────────────────────────┤
│ {'skills': python, 'type': programming} │
│ {'skills': sql, 'type': query_language} │
│ {'skills': r, 'type': programming}      │
└─────────────────────────────────────────┘

-- Array of Structs
SELECT [
    { skill: 'python', type: 'programming' },
    { skill: 'sql', type: 'query_language' }
] AS skills_array_of_structs;

(TERMINAL)

┌──────────────────────────────────────────────────────────────────────────────────┐
│                             skills_array_of_structs                              │
│                     struct(skill varchar, "type" varchar)[]                      │
├──────────────────────────────────────────────────────────────────────────────────┤
│ [{'skill': python, 'type': programming}, {'skill': sql, 'type': query_language}] │
└──────────────────────────────────────────────────────────────────────────────────┘

WITH skill_table AS (
    SELECT 'python' AS skill, 'programming' AS types
    UNION ALL 
    SELECT 'sql', 'query_language'
    UNION ALL 
    SELECT 'r', 'programming'
)
SELECT
    ARRAY_AGG (
        STRUCT_PACK(
            skills := skill,
            types := types
        )
    )
FROM skill_table;

(TERMINAL)

┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────┐
│                                array_agg(struct_pack(skills := skill, "types" := "types"))                                │
│                                         struct(skills varchar, "types" varchar)[]                                         │
├───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────┤
│ [{'skills': python, 'types': programming}, {'skills': r, 'types': programming}, {'skills': sql, 'types': query_language}] │
└───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────┘

WITH skill_table AS (
    SELECT 'python' AS skill, 'programming' AS types
    UNION ALL 
    SELECT 'sql', 'query_language'
    UNION ALL 
    SELECT 'r', 'programming'
), skills_array_struct AS (
    SELECT
        ARRAY_AGG (
            STRUCT_PACK(
                skills := skill,
                types := types
        )
    )
    FROM skill_table
)
SELECT
    *
FROM skills_array_struct;

(TERMINAL)

┌───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────┐
│                                array_agg(struct_pack(skills := skill, "types" := "types"))                                │
│                                         struct(skills varchar, "types" varchar)[]                                         │
├───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────┤
│ [{'skills': python, 'types': programming}, {'skills': sql, 'types': query_language}, {'skills': r, 'types': programming}] │
└───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────┘

WITH skill_table AS (
    SELECT 'python' AS skill, 'programming' AS types
    UNION ALL 
    SELECT 'sql', 'query_language'
    UNION ALL 
    SELECT 'r', 'programming'
), skills_array_struct AS (
    SELECT
        ARRAY_AGG (
            STRUCT_PACK(
                skills := skill,
                types := types
            )
        ) array_struct 
    FROM skill_table
)
SELECT
    array_struct[1],
    array_struct[2],
    array_struct[3] 
FROM skills_array_struct;

(TERMINAL)

┌──────────────────────────────────────────┬──────────────────────────────────────────┬─────────────────────────────────────────┐
│             array_struct[1]              │             array_struct[2]              │             array_struct[3]             │
│ struct(skills varchar, "types" varchar)  │ struct(skills varchar, "types" varchar)  │ struct(skills varchar, "types" varchar) │
├──────────────────────────────────────────┼──────────────────────────────────────────┼─────────────────────────────────────────┤
│ {'skills': sql, 'types': query_language} │ {'skills': python, 'types': programming} │ {'skills': r, 'types': programming}     │
└──────────────────────────────────────────┴──────────────────────────────────────────┴─────────────────────────────────────────┘

WITH skill_table AS (
    SELECT 'python' AS skill, 'programming' AS types
    UNION ALL 
    SELECT 'sql', 'query_language'
    UNION ALL 
    SELECT 'r', 'programming'
), skills_array_struct AS (
    SELECT
        ARRAY_AGG (
            STRUCT_PACK(
                skills := skill,
                types := types
            )
        ) array_struct 
    FROM skill_table
)
SELECT
    array_struct[1].skills,
    array_struct[2].types,
    array_struct[3] 
FROM skills_array_struct;

(TERMINAL)

┌──────────────────────────┬───────────────────────────┬──────────────────────────────────────────┐
│ (array_struct[1]).skills │ (array_struct[2])."types" │             array_struct[3]              │
│         varchar          │          varchar          │ struct(skills varchar, "types" varchar)  │
├──────────────────────────┼───────────────────────────┼──────────────────────────────────────────┤
│ r                        │ programming               │ {'skills': sql, 'types': query_language} │
└──────────────────────────┴───────────────────────────┴──────────────────────────────────────────┘

-- MAP
SELECT MAP { 'skill' : 'python', 'type' : 'programming' }; 

(TERMINAL)

┌────────────────────────────────────────────────────────────────────────────────────────┐
│ main."map"(main.list_value('skill', 'type'), main.list_value('python', 'programming')) │
│                                 map(varchar, varchar)                                  │
├────────────────────────────────────────────────────────────────────────────────────────┤
│ {skill=python, type=programming}                                                       │
└────────────────────────────────────────────────────────────────────────────────────────┘

WITH skill_map AS (
    SELECT MAP { 'skill' : 'python', 'type' : 'programming' } AS skill_type
)
SELECT 
    * 
FROM 
    skill_map;

(TERMINAL)

┌──────────────────────────────────┐
│            skill_type            │
│      map(varchar, varchar)       │
├──────────────────────────────────┤
│ {skill=python, type=programming} │
└──────────────────────────────────┘

WITH skill_map AS (
    SELECT MAP { 'skill' : 'python', 'type' : 'programming' } AS skill_type
)
SELECT 
    skill_type['skill'] 
FROM 
    skill_map;

(TERMINAL)

┌─────────────────────┐
│ skill_type['skill'] │
│       varchar       │
├─────────────────────┤
│ python              │
└─────────────────────┘

WITH skill_map AS (
    SELECT MAP { 'skill' : 'python', 'type' : 'programming' } AS skill_type
)
SELECT 
    skill_type['skill'],
    skill_type['type']
FROM 
    skill_map;

┌─────────────────────┬────────────────────┐
│ skill_type['skill'] │ skill_type['type'] │
│       varchar       │      varchar       │
├─────────────────────┼────────────────────┤
│ python              │ programming        │
└─────────────────────┴────────────────────┘

-- JSON

SELECT
    '{"skill":"python", "type" : "programming"}'::JSON AS skill_json;

(TERMINAL)

┌────────────────────────────────────────────┐
│                 skill_json                 │
│                    json                    │
├────────────────────────────────────────────┤
│ {"skill":"python", "type" : "programming"} │
└────────────────────────────────────────────┘

WITH raw_skills_json AS (
    SELECT
        '{"skill":"python", "type" : "programming"}'::JSON AS skill_json
)
SELECT
    skill_json
FROM raw_skills_json;

(TERMINAL)

┌────────────────────────────────────────────┐
│                 skill_json                 │
│                    json                    │
├────────────────────────────────────────────┤
│ {"skill":"python", "type" : "programming"} │
└────────────────────────────────────────────┘

WITH raw_skills_json AS (
    SELECT
        '{"skill":"python", "type" : "programming"}'::JSON AS skill_json
)
SELECT
    STRUCT_PACK(
        skill := json_extract_string(skill_json, '$.skill')
    )
FROM raw_skills_json;

(TERMINAL)

┌──────────────────────────────────────────────────────────────────┐
│ struct_pack(skill := json_extract_string(skill_json, '$.skill')) │
│                      struct(skill varchar)                       │
├──────────────────────────────────────────────────────────────────┤
│ {'skill': python}                                                │
└──────────────────────────────────────────────────────────────────┘

WITH raw_skills_json AS (
    SELECT
        '{"skill":"python", "type" : "programming"}'::JSON AS skill_json
)
SELECT
    STRUCT_PACK(
        skill := json_extract_string(skill_json, '$.skill'),
        type := json_extract_string(skill_json, '$.type')
    )
FROM raw_skills_json;

(TERMINAL)

┌──────────────────────────────────────────────────────────────────┐
│ struct_pack(skill := json_extract_string(skill_json, '$.skill')) │
│                      struct(skill varchar)                       │
├──────────────────────────────────────────────────────────────────┤
│ {'skill': python}                                                │
└──────────────────────────────────────────────────────────────────┘

-- JSON to Array of Structs

WITH raw_json AS (
  SELECT
    '[
      {"skill":"python","type":"programming"},
      {"skill":"sql","type":"query_language"},
      {"skill":"r","type":"programming"}
    ]'::JSON AS skill_json
)
SELECT
    ARRAY_AGG(
        STRUCT_PACK(
          skill := json_extract_string(e.value, '$.skill'),
          type := json_extract_string(e.value, '$.type')
        )
        ORDER BY json_extract_string(e.value, '$.skill')
    ) AS skill
FROM raw_json, json_each(skill_json) AS e;

(TERMINAL)

┌─────────────────────────────────────────────────────────────────────────────────────────────────────────────────────┐
│                                                        skill                                                        │
│                                       struct(skill varchar, "type" varchar)[]                                       │
├─────────────────────────────────────────────────────────────────────────────────────────────────────────────────────┤
│ [{'skill': python, 'type': programming}, {'skill': r, 'type': programming}, {'skill': sql, 'type': query_language}] │
└─────────────────────────────────────────────────────────────────────────────────────────────────────────────────────┘

-- ARRAYS - FINAL EXAMPLE
-- Build a flat skill table for co-workers to access job titles, salary info, and skills in one table

SELECT 
    jpf.job_id,
    jpf.job_title_short,
    jpf.salary_year_avg,
    sd.skills
FROM job_postings_fact AS jpf 
LEFT JOIN skills_job_dim AS sjd 
    ON jpf.job_id = sjd.job_id
LEFT JOIN skills_dim AS sd  
    ON sd.skill_id = sjd.skill_id;

(TERMINAL)

┌────────┬──────────────────────┬─────────────────┬────────────┐
│ job_id │   job_title_short    │ salary_year_avg │   skills   │
│ int32  │       varchar        │     double      │  varchar   │
├────────┼──────────────────────┼─────────────────┼────────────┤
│ 605511 │ Data Scientist       │            NULL │ python     │
│ 605511 │ Data Scientist       │            NULL │ ruby       │
│ 605511 │ Data Scientist       │            NULL │ ruby       │
│ 605512 │ Data Scientist       │            NULL │ r          │
│ 605512 │ Data Scientist       │            NULL │ python     │
│ 605513 │ Data Scientist       │            NULL │ sql        │
│ 605513 │ Data Scientist       │            NULL │ python     │
│ 605513 │ Data Scientist       │            NULL │ r          │
│ 605513 │ Data Scientist       │            NULL │ julia      │
│ 605514 │ Data Engineer        │            NULL │ python     │
│ 605514 │ Data Engineer        │            NULL │ sql        │
│ 605515 │ Data Engineer        │            NULL │ sql        │
│ 605516 │ Data Engineer        │            NULL │ python     │
│ 605516 │ Data Engineer        │            NULL │ java       │
│ 605516 │ Data Engineer        │            NULL │ javascript │
│ 605516 │ Data Engineer        │            NULL │ typescript │
│ 605517 │ Business Analyst     │            NULL │ sql        │
│ 605517 │ Business Analyst     │            NULL │ python     │
│ 605517 │ Business Analyst     │            NULL │ java       │
│ 605517 │ Business Analyst     │            NULL │ scala      │
│    ·   │       ·              │              ·  │  ·         │
│    ·   │       ·              │              ·  │  ·         │
│    ·   │       ·              │              ·  │  ·         │
│ 925637 │ Data Scientist       │            NULL │ NULL       │
│ 925767 │ Business Analyst     │            NULL │ NULL       │
│ 925800 │ Business Analyst     │            NULL │ NULL       │
│ 925809 │ Business Analyst     │            NULL │ NULL       │
│ 925825 │ Data Engineer        │            NULL │ NULL       │
│ 925876 │ Data Analyst         │            NULL │ NULL       │
│ 926031 │ Data Scientist       │            NULL │ NULL       │
│ 926349 │ Business Analyst     │            NULL │ NULL       │
│ 926456 │ Software Engineer    │            NULL │ NULL       │
│ 926489 │ Senior Data Analyst  │            NULL │ NULL       │
│ 926528 │ Data Analyst         │            NULL │ NULL       │
│ 926533 │ Data Engineer        │            NULL │ NULL       │
│ 926633 │ Data Analyst         │            NULL │ NULL       │
│ 926643 │ Data Analyst         │            NULL │ NULL       │
│ 926680 │ Data Analyst         │            NULL │ NULL       │
│ 926854 │ Senior Data Engineer │            NULL │ NULL       │
│ 926926 │ Data Analyst         │            NULL │ NULL       │
│ 927019 │ Senior Data Engineer │            NULL │ NULL       │
│ 927124 │ Business Analyst     │            NULL │ NULL       │
│ 927352 │ Business Analyst     │            NULL │ NULL       │
└────────┴──────────────────────┴─────────────────┴────────────┘
  7.48 million rows (40 shown, 7478801 total)        4 columns

SELECT 
    jpf.job_id,
    jpf.job_title_short,
    jpf.salary_year_avg,
    ARRAY_AGG(sd.skills) AS skills_array
FROM job_postings_fact AS jpf 
LEFT JOIN skills_job_dim AS sjd 
    ON jpf.job_id = sjd.job_id
LEFT JOIN skills_dim AS sd  
    ON sd.skill_id = sjd.skill_id
GROUP BY
    jpf.job_id,
    jpf.job_title_short,
    jpf.salary_year_avg;

┌────────┬───────────────────────────┬─────────────────┬─────────────────────────────────────────────────────────────────────────────────────────────────┐
│ job_id │      job_title_short      │ salary_year_avg │                                          skills_array                                           │
│ int32  │          varchar          │     double      │                                            varchar[]                                            │
├────────┼───────────────────────────┼─────────────────┼─────────────────────────────────────────────────────────────────────────────────────────────────┤
│ 605520 │ Data Engineer             │            NULL │ [sql, nosql, python, tableau, power bi, hadoop, spark, snowflake]                               │
│ 605564 │ Data Engineer             │            NULL │ [sql, nosql, python, java, scala, aws, azure, gcp]                                              │
│ 605579 │ Senior Data Scientist     │            NULL │ [python, go, shell, sql, no-sql, pytorch, linux, aws, gcp, azure, git]                          │
│ 605591 │ Data Scientist            │            NULL │ [sql, python, go, power bi, tableau, redshift, snowflake, aws, git]                             │
│ 605601 │ Data Engineer             │            NULL │ [sql, python, postgresql, sql server, excel, pyspark, aws, redshift, jira, confluence]          │
│ 605604 │ Business Analyst          │            NULL │ [sql, power bi, excel, oracle]                                                                  │
│ 605652 │ Senior Data Engineer      │            NULL │ [sql, java, python, spring, unix, oracle, aws, snowflake]                                       │
│ 605666 │ Data Scientist            │            NULL │ [python, sql, fastapi, flask, pandas, numpy, seaborn, pytorch, nltk, azure, aws, github, docke… │
│ 605757 │ Data Scientist            │            NULL │ [python, sql, tableau, excel]                                                                   │
│ 605782 │ Data Scientist            │            NULL │ [python, sql, aws, git]                                                                         │
│ 605808 │ Machine Learning Engineer │            NULL │ [python, sql, tensorflow, aws, docker, kubernetes, git]                                         │
│ 605857 │ Data Engineer             │            NULL │ [python, hadoop, spark]                                                                         │
│ 605912 │ Data Analyst              │            NULL │ [sql, vba, r, sas, sas, sap, azure]                                                             │
│ 605920 │ Data Analyst              │         80000.0 │ [sql, python, ssrs, ssis]                                                                       │
│ 605975 │ Data Scientist            │            NULL │ [r, sas, sas, matlab, python]                                                                   │
│ 606022 │ Data Analyst              │            NULL │ [sql, python, flow]                                                                             │
│ 606050 │ Senior Data Engineer      │            NULL │ [sql, python, db2, tableau, pyspark, spark, hadoop]                                             │
│ 606115 │ Data Scientist            │            NULL │ [sas, sas, r, python, spss, power bi, spring]                                                   │
│ 606197 │ Data Engineer             │            NULL │ [scala, bash, spark, hadoop, spring, linux, aws, github]                                        │
│ 606207 │ Data Analyst              │            NULL │ [sql, tableau, word, powerpoint, excel]                                                         │
│    ·   │      ·                    │              ·  │   ·                                                                                             │
│    ·   │      ·                    │              ·  │   ·                                                                                             │
│    ·   │      ·                    │              ·  │   ·                                                                                             │
│ 543865 │ Data Scientist            │            NULL │ [NULL]                                                                                          │
│ 544317 │ Data Analyst              │            NULL │ [NULL]                                                                                          │
│ 547983 │ Data Analyst              │            NULL │ [NULL]                                                                                          │
│ 548259 │ Data Scientist            │            NULL │ [NULL]                                                                                          │
│ 556139 │ Business Analyst          │            NULL │ [NULL]                                                                                          │
│ 558309 │ Data Scientist            │            NULL │ [NULL]                                                                                          │
│ 559107 │ Data Analyst              │            NULL │ [NULL]                                                                                          │
│ 560555 │ Software Engineer         │            NULL │ [NULL]                                                                                          │
│ 563697 │ Data Analyst              │            NULL │ [NULL]                                                                                          │
│ 564516 │ Senior Data Scientist     │            NULL │ [NULL]                                                                                          │
│ 565548 │ Data Analyst              │            NULL │ [NULL]                                                                                          │
│ 567413 │ Data Analyst              │            NULL │ [NULL]                                                                                          │
│ 575974 │ Cloud Engineer            │            NULL │ [NULL]                                                                                          │
│ 576547 │ Data Scientist            │            NULL │ [NULL]                                                                                          │
│ 577589 │ Data Engineer             │            NULL │ [NULL]                                                                                          │
│ 580433 │ Business Analyst          │            NULL │ [NULL]                                                                                          │
│ 581340 │ Data Scientist            │            NULL │ [NULL]                                                                                          │
│ 584691 │ Senior Data Engineer      │            NULL │ [NULL]                                                                                          │
│ 586756 │ Data Engineer             │            NULL │ [NULL]                                                                                          │
│ 590081 │ Senior Data Analyst       │            NULL │ [NULL]                                                                                          │
└────────┴───────────────────────────┴─────────────────┴─────────────────────────────────────────────────────────────────────────────────────────────────┘
  1.62 million rows (40 shown, 1615930 total)                                 use .last to show entire result                                  4 columns

SELECT 
    jpf.job_id,
    jpf.job_title_short,
    jpf.salary_year_avg,
    ARRAY_AGG(sd.skills) AS skills_array
FROM job_postings_fact AS jpf 
LEFT JOIN skills_job_dim AS sjd 
    ON jpf.job_id = sjd.job_id
LEFT JOIN skills_dim AS sd  
    ON sd.skill_id = sjd.skill_id
GROUP BY ALL;

(TERMINAL)

┌────────┬───────────────────────────┬─────────────────┬─────────────────────────────────────────────────────────────────────────────────────────────────┐
│ job_id │      job_title_short      │ salary_year_avg │                                          skills_array                                           │
│ int32  │          varchar          │     double      │                                            varchar[]                                            │
├────────┼───────────────────────────┼─────────────────┼─────────────────────────────────────────────────────────────────────────────────────────────────┤
│ 747878 │ Data Analyst              │        100000.0 │ [python, scala, shell, aws, azure, redshift, snowflake, spark, hadoop]                          │
│ 747888 │ Senior Data Scientist     │        349500.0 │ [sql, flow]                                                                                     │
│ 747925 │ Data Engineer             │            NULL │ [python, sql, azure]                                                                            │
│ 747928 │ Business Analyst          │            NULL │ [sql]                                                                                           │
│ 747987 │ Data Analyst              │            NULL │ [python, r, sql]                                                                                │
│ 748008 │ Data Analyst              │            NULL │ [sql, excel]                                                                                    │
│ 748038 │ Data Scientist            │            NULL │ [sql, python]                                                                                   │
│ 748063 │ Data Engineer             │            NULL │ [python, ruby, ruby, java, linux, elasticsearch, ansible, kafka]                                │
│ 748117 │ Data Scientist            │            NULL │ [python, flow]                                                                                  │
│ 748133 │ Data Engineer             │            NULL │ [c#, nosql, flow, react]                                                                        │
│ 748139 │ Software Engineer         │            NULL │ [python, bash, react]                                                                           │
│ 748190 │ Senior Data Engineer      │            NULL │ [python, r, scala, java, aws, databricks, snowflake, redshift, git, spark]                      │
│ 748192 │ Data Engineer             │            NULL │ [sql, t-sql, python, java, nosql, excel, ms access, ssis, power bi, sql server]                 │
│ 748204 │ Data Engineer             │            NULL │ [sql, azure, aws, power bi, ssis, dax, ssrs, sql server, airflow]                               │
│ 748265 │ Data Engineer             │            NULL │ [sql, c, azure, oracle, sql server, github]                                                     │
│ 748287 │ Data Engineer             │            NULL │ [sql, gcp, bigquery, oracle, aws, azure, sql server, github, kafka, spark]                      │
│ 748299 │ Software Engineer         │            NULL │ [java, javascript, sql, azure, react, graphql]                                                  │
│ 748374 │ Data Scientist            │            NULL │ [python, linux, git, docker, pytorch, numpy, pandas, scikit-learn, matplotlib, opencv, tensorf… │
│ 748402 │ Data Engineer             │            NULL │ [sql, python, azure, databricks, postgresql, git, spark]                                        │
│ 748425 │ Data Analyst              │            NULL │ [python, php, sql, html, javascript, r, tableau, qlik]                                          │
│    ·   │      ·                    │              ·  │   ·                                                                                             │
│    ·   │      ·                    │              ·  │   ·                                                                                             │
│    ·   │      ·                    │              ·  │   ·                                                                                             │
│ 532463 │ Data Analyst              │            NULL │ [NULL]                                                                                          │
│ 533107 │ Software Engineer         │            NULL │ [NULL]                                                                                          │
│ 534735 │ Data Analyst              │            NULL │ [NULL]                                                                                          │
│ 539506 │ Data Scientist            │            NULL │ [NULL]                                                                                          │
│ 542571 │ Data Scientist            │            NULL │ [NULL]                                                                                          │
│ 543578 │ Data Scientist            │            NULL │ [NULL]                                                                                          │
│ 550283 │ Machine Learning Engineer │            NULL │ [NULL]                                                                                          │
│ 562711 │ Data Analyst              │            NULL │ [NULL]                                                                                          │
│ 564302 │ Machine Learning Engineer │            NULL │ [NULL]                                                                                          │
│ 565995 │ Senior Data Scientist     │            NULL │ [NULL]                                                                                          │
│ 570941 │ Cloud Engineer            │            NULL │ [NULL]                                                                                          │
│ 571819 │ Data Analyst              │            NULL │ [NULL]                                                                                          │
│ 583031 │ Senior Data Analyst       │            NULL │ [NULL]                                                                                          │
│ 585175 │ Data Scientist            │            NULL │ [NULL]                                                                                          │
│ 586713 │ Data Analyst              │            NULL │ [NULL]                                                                                          │
│ 587230 │ Business Analyst          │            NULL │ [NULL]                                                                                          │
│ 589660 │ Business Analyst          │            NULL │ [NULL]                                                                                          │
│ 589926 │ Data Analyst              │            NULL │ [NULL]                                                                                          │
│ 590893 │ Data Scientist            │            NULL │ [NULL]                                                                                          │
│ 594167 │ Software Engineer         │            NULL │ [NULL]                                                                                          │
└────────┴───────────────────────────┴─────────────────┴─────────────────────────────────────────────────────────────────────────────────────────────────┘
  1.62 million rows (40 shown, 1615930 total)                                 use .last to show entire result                                  4 columns

CREATE OR REPLACE TEMP TABLE job_skills_array AS
SELECT 
    jpf.job_id,
    jpf.job_title_short,
    jpf.salary_year_avg,
    ARRAY_AGG(sd.skills) AS skills_array
FROM job_postings_fact AS jpf 
LEFT JOIN skills_job_dim AS sjd 
    ON jpf.job_id = sjd.job_id
LEFT JOIN skills_dim AS sd  
    ON sd.skill_id = sjd.skill_id
GROUP BY ALL; 

-- Analyze the median salary per skill
WITH skills AS (
    SELECT 'python' AS skill 
    UNION ALL 
    SELECT 'sql' 
    UNION ALL 
    SELECT 'r'
), skills_array AS (
    SELECT ARRAY_AGG(skill ORDER BY skill) AS skills
    FROM skills
)
SELECT 
    skills
FROM skills_array;

(TERMINAL)

┌──────────────────┐
│      skills      │
│    varchar[]     │
├──────────────────┤
│ [python, r, sql] │
└──────────────────┘

WITH skills AS (
    SELECT 'python' AS skill 
    UNION ALL 
    SELECT 'sql' 
    UNION ALL 
    SELECT 'r'
), skills_array AS (
    SELECT ARRAY_AGG(skill ORDER BY skill) AS skills
    FROM skills
)
SELECT 
    UNNEST(skills)
FROM skills_array;

(TERMINAL)

┌────────────────┐
│ unnest(skills) │
│    varchar     │
├────────────────┤
│ python         │
│ r              │
│ sql            │
└────────────────┘

SELECT 
    job_id,
    job_title_short,
    salary_year_avg,
    UNNEST(skills_array) AS skill
FROM 
    job_skills_array
LIMIT 20;

(TERMINAL)

┌────────┬───────────────────────────┬─────────────────┬──────────────┐
│ job_id │      job_title_short      │ salary_year_avg │    skill     │
│ int32  │          varchar          │     double      │   varchar    │
├────────┼───────────────────────────┼─────────────────┼──────────────┤
│ 676700 │ Machine Learning Engineer │            NULL │ go           │
│ 676829 │ Data Scientist            │            NULL │ python       │
│ 676829 │ Data Scientist            │            NULL │ r            │
│ 676829 │ Data Scientist            │            NULL │ java         │
│ 676829 │ Data Scientist            │            NULL │ pandas       │
│ 676829 │ Data Scientist            │            NULL │ numpy        │
│ 676829 │ Data Scientist            │            NULL │ tensorflow   │
│ 676829 │ Data Scientist            │            NULL │ scikit-learn │
│ 676829 │ Data Scientist            │            NULL │ neo4j        │
│ 676887 │ Data Engineer             │            NULL │ sql          │
│ 676887 │ Data Engineer             │            NULL │ scala        │
│ 676887 │ Data Engineer             │            NULL │ java         │
│ 676887 │ Data Engineer             │            NULL │ azure        │
│ 676887 │ Data Engineer             │            NULL │ databricks   │
│ 676887 │ Data Engineer             │            NULL │ spark        │
│ 676976 │ Data Engineer             │            NULL │ python       │
│ 676976 │ Data Engineer             │            NULL │ c#           │
│ 676976 │ Data Engineer             │            NULL │ sql          │
│ 676976 │ Data Engineer             │            NULL │ oracle       │
│ 676976 │ Data Engineer             │            NULL │ sql server   │
└────────┴───────────────────────────┴─────────────────┴──────────────┘
  20 rows                                                   4 columns

WITH flat_skills AS (
    SELECT 
    job_id,
    job_title_short,
    salary_year_avg,
    UNNEST(skills_array) AS skill
FROM 
    job_skills_array
)
SELECT
    skill,
    MEDIAN(salary_year_avg) AS median_salary
FROM flat_skills
GROUP BY skill
ORDER BY median_salary DESC; 

(TERMINAL)

┌─────────────────┬───────────────┐
│      skill      │ median_salary │
│     varchar     │    double     │
├─────────────────┼───────────────┤
│ fedora          │      182350.0 │
│ mongo           │      173500.0 │
│ debian          │      173000.0 │
│ haskell         │      165000.0 │
│ apl             │      160000.0 │
│ hugging face    │     157956.75 │
│ puppet          │      157500.0 │
│ watson          │     155391.25 │
│ golang          │      155000.0 │
│ dplyr           │      155000.0 │
│ rust            │      155000.0 │
│ ruby on rails   │      155000.0 │
│ redis           │      150000.0 │
│ cassandra       │      150000.0 │
│ node            │      150000.0 │
│ theano          │      150000.0 │
│ pytorch         │      150000.0 │
│ swift           │      147750.0 │
│ scala           │      147500.0 │
│ kafka           │      147500.0 │
│ ·               │            ·  │
│ ·               │            ·  │
│ ·               │            ·  │
│ f#              │          NULL │
│ ovh             │          NULL │
│ sqlserver       │          NULL │
│ msaccess        │          NULL │
│ gtx             │          NULL │
│ linode          │          NULL │
│ esquisse        │          NULL │
│ asp.netcore     │          NULL │
│ mlpack          │          NULL │
│ google chat     │          NULL │
│ swit            │          NULL │
│ microsoft lists │          NULL │
│ ember.js        │          NULL │
│ huggingface     │          NULL │
│ dingtalk        │          NULL │
│ rubyon rails    │          NULL │
│ rocketchat      │          NULL │
│ shogun          │          NULL │
│ capacitor       │          NULL │
│ deno            │          NULL │
└─────────────────┴───────────────┘
  256 rows (40 shown)   2 columns

WITH flat_skills AS (
    SELECT 
    job_id,
    job_title_short,
    salary_year_avg,
    UNNEST(skills_array) AS skill
FROM 
    job_skills_array
)
SELECT
    skill,
    MEDIAN(salary_year_avg) AS median_salary
FROM flat_skills
GROUP BY skill
ORDER BY median_salary DESC
LIMIT 50; 

(TERMINAL)

┌───────────────┬───────────────┐
│     skill     │ median_salary │
│    varchar    │    double     │
├───────────────┼───────────────┤
│ fedora        │      182350.0 │
│ mongo         │      173500.0 │
│ debian        │      173000.0 │
│ haskell       │      165000.0 │
│ apl           │      160000.0 │
│ hugging face  │     157956.75 │
│ puppet        │      157500.0 │
│ watson        │     155391.25 │
│ golang        │      155000.0 │
│ ruby on rails │      155000.0 │
│ dplyr         │      155000.0 │
│ rust          │      155000.0 │
│ node          │      150000.0 │
│ cassandra     │      150000.0 │
│ pytorch       │      150000.0 │
│ redis         │      150000.0 │
│ theano        │      150000.0 │
│ swift         │      147750.0 │
│ airflow       │      147500.0 │
│ scala         │      147500.0 │
│  ·            │          ·    │
│  ·            │          ·    │
│  ·            │          ·    │
│ zoom          │      145000.0 │
│ cordova       │      144000.0 │
│ notion        │      143000.0 │
│ vue           │      142500.0 │
│ lua           │      142500.0 │
│ graphql       │      141420.0 │
│ tensorflow    │      140904.5 │
│ redshift      │      140000.0 │
│ hadoop        │      140000.0 │
│ spark         │      140000.0 │
│ elasticsearch │      140000.0 │
│ scikit-learn  │      140000.0 │
│ clojure       │      140000.0 │
│ no-sql        │      140000.0 │
│ groovy        │      140000.0 │
│ ruby          │      138750.0 │
│ twilio        │      137590.0 │
│ shell         │ 137516.140625 │
│ asp.net core  │      137500.0 │
│ dynamodb      │      137500.0 │
└───────────────┴───────────────┘
  50 rows (40 shown)  2 columns

-- ARRAY OF STRUCTS - FINAL EXAMPLE
-- Build a flat skill table for co-workers to access job titles, salary info, skills and type in one table

SELECT
    *
FROM 
    skills_dim
LIMIT 20; 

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
│       10 │ ruby       │ programming │
│       11 │ mongo      │ programming │
│       12 │ java       │ programming │
│       13 │ c++        │ programming │
│       14 │ c#         │ programming │
│       15 │ no-sql     │ programming │
│       16 │ t-sql      │ programming │
│       17 │ mongodb    │ programming │
│       18 │ bash       │ programming │
│       19 │ html       │ programming │
└──────────┴────────────┴─────────────┘
  20 rows                   3 columns

SELECT 
    jpf.job_id,
    jpf.job_title_short,
    jpf.salary_year_avg,
    ARRAY_AGG(
        STRUCT_PACK(
            skill_type := sd.type,
            skill_name := sd.skills
        )
    ) AS skills_type
FROM job_postings_fact AS jpf 
LEFT JOIN skills_job_dim AS sjd 
    ON jpf.job_id = sjd.job_id
LEFT JOIN skills_dim AS sd  
    ON sd.skill_id = sjd.skill_id
GROUP BY ALL; 

(TERMINAL)

┌─────────┬───────────────────────────┬─────────────────┬────────────────────────────────────────────────────────────────────────────────────────────────┐
│ job_id  │      job_title_short      │ salary_year_avg │                                          skills_type                                           │
│  int32  │          varchar          │     double      │                        struct(skill_type varchar, skill_name varchar)[]                        │
├─────────┼───────────────────────────┼─────────────────┼────────────────────────────────────────────────────────────────────────────────────────────────┤
│  148983 │ Data Scientist            │            NULL │ [{'skill_type': programming, 'skill_name': sql}, {'skill_type': cloud, 'skill_name': bigquery… │
│  148997 │ Data Scientist            │            NULL │ [{'skill_type': programming, 'skill_name': r}, {'skill_type': programming, 'skill_name': pyth… │
│  149004 │ Business Analyst          │            NULL │ [{'skill_type': programming, 'skill_name': vba}, {'skill_type': programming, 'skill_name': sq… │
│  149042 │ Data Scientist            │            NULL │ [{'skill_type': programming, 'skill_name': python}, {'skill_type': programming, 'skill_name':… │
│  149063 │ Senior Data Scientist     │            NULL │ [{'skill_type': programming, 'skill_name': python}, {'skill_type': programming, 'skill_name':… │
│  149071 │ Data Engineer             │            NULL │ [{'skill_type': programming, 'skill_name': nosql}, {'skill_type': programming, 'skill_name': … │
│  149100 │ Software Engineer         │            NULL │ [{'skill_type': programming, 'skill_name': c++}, {'skill_type': programming, 'skill_name': py… │
│  149109 │ Data Analyst              │            NULL │ [{'skill_type': programming, 'skill_name': python}, {'skill_type': libraries, 'skill_name': p… │
│  149618 │ Data Analyst              │            NULL │ [{'skill_type': programming, 'skill_name': sas}, {'skill_type': analyst_tools, 'skill_name': … │
│  149678 │ Senior Data Engineer      │            NULL │ [{'skill_type': programming, 'skill_name': python}, {'skill_type': programming, 'skill_name':… │
│  149714 │ Machine Learning Engineer │            NULL │ [{'skill_type': programming, 'skill_name': python}, {'skill_type': programming, 'skill_name':… │
│  149732 │ Data Engineer             │            NULL │ [{'skill_type': programming, 'skill_name': sql}, {'skill_type': programming, 'skill_name': no… │
│  149817 │ Senior Data Scientist     │            NULL │ [{'skill_type': programming, 'skill_name': python}, {'skill_type': programming, 'skill_name':… │
│  149832 │ Data Analyst              │            NULL │ [{'skill_type': programming, 'skill_name': sql}, {'skill_type': programming, 'skill_name': no… │
│  149922 │ Senior Data Analyst       │            NULL │ [{'skill_type': programming, 'skill_name': sas}, {'skill_type': analyst_tools, 'skill_name': … │
│  149934 │ Data Scientist            │            NULL │ [{'skill_type': programming, 'skill_name': python}, {'skill_type': programming, 'skill_name':… │
│  149985 │ Data Scientist            │            NULL │ [{'skill_type': programming, 'skill_name': python}]                                            │
│  149988 │ Data Engineer             │            NULL │ [{'skill_type': programming, 'skill_name': sql}, {'skill_type': programming, 'skill_name': ja… │
│  150070 │ Data Analyst              │            NULL │ [{'skill_type': programming, 'skill_name': sql}, {'skill_type': programming, 'skill_name': ja… │
│  150236 │ Data Engineer             │            NULL │ [{'skill_type': programming, 'skill_name': sql}, {'skill_type': programming, 'skill_name': sh… │
│     ·   │      ·                    │              ·  │                     ·                                                                          │
│     ·   │      ·                    │              ·  │                     ·                                                                          │
│     ·   │      ·                    │              ·  │                     ·                                                                          │
│  238813 │ Data Analyst              │            NULL │ [{'skill_type': NULL, 'skill_name': NULL}]                                                     │
│  244766 │ Data Analyst              │            NULL │ [{'skill_type': NULL, 'skill_name': NULL}]                                                     │
│  245694 │ Data Scientist            │            NULL │ [{'skill_type': NULL, 'skill_name': NULL}]                                                     │
│ 1276848 │ Data Analyst              │            NULL │ [{'skill_type': NULL, 'skill_name': NULL}]                                                     │
│ 1280467 │ Senior Data Analyst       │            NULL │ [{'skill_type': NULL, 'skill_name': NULL}]                                                     │
│ 1281028 │ Business Analyst          │            NULL │ [{'skill_type': NULL, 'skill_name': NULL}]                                                     │
│ 1282953 │ Data Scientist            │            NULL │ [{'skill_type': NULL, 'skill_name': NULL}]                                                     │
│ 1285103 │ Data Scientist            │            NULL │ [{'skill_type': NULL, 'skill_name': NULL}]                                                     │
│ 1285531 │ Data Analyst              │            NULL │ [{'skill_type': NULL, 'skill_name': NULL}]                                                     │
│ 1288324 │ Data Analyst              │            NULL │ [{'skill_type': NULL, 'skill_name': NULL}]                                                     │
│ 1290338 │ Data Scientist            │            NULL │ [{'skill_type': NULL, 'skill_name': NULL}]                                                     │
│ 1293128 │ Software Engineer         │            NULL │ [{'skill_type': NULL, 'skill_name': NULL}]                                                     │
│ 1293329 │ Data Scientist            │            NULL │ [{'skill_type': NULL, 'skill_name': NULL}]                                                     │
│ 1296149 │ Data Scientist            │            NULL │ [{'skill_type': NULL, 'skill_name': NULL}]                                                     │
│ 1298567 │ Data Analyst              │            NULL │ [{'skill_type': NULL, 'skill_name': NULL}]                                                     │
│ 1299142 │ Data Analyst              │            NULL │ [{'skill_type': NULL, 'skill_name': NULL}]                                                     │
│ 1302354 │ Data Analyst              │            NULL │ [{'skill_type': NULL, 'skill_name': NULL}]                                                     │
│ 1306004 │ Data Analyst              │            NULL │ [{'skill_type': NULL, 'skill_name': NULL}]                                                     │
│ 1307526 │ Data Analyst              │            NULL │ [{'skill_type': NULL, 'skill_name': NULL}]                                                     │
│ 1307663 │ Data Scientist            │            NULL │ [{'skill_type': NULL, 'skill_name': NULL}]                                                     │
└─────────┴───────────────────────────┴─────────────────┴────────────────────────────────────────────────────────────────────────────────────────────────┘
  1.62 million rows (40 shown, 1615930 total)                                 use .last to show entire result                                  4 columns

CREATE OR REPLACE TEMP TABLE job_skills_array_struct AS
SELECT
    jpf.job_id,
    jpf.job_title_short,
    jpf.salary_year_avg,
    ARRAY_AGG(
        STRUCT_PACK(
            skill_type := sd.type,
            skill_name := sd.skills
        )
    ) AS skills_type
FROM job_postings_fact AS jpf 
LEFT JOIN skills_job_dim AS sjd 
    ON jpf.job_id = sjd.job_id
LEFT JOIN skills_dim AS sd  
    ON sd.skill_id = sjd.skill_id
GROUP BY ALL; 

SELECT
    job_id,
    job_title_short,
    salary_year_avg,
    UNNEST(skills_type)
FROM 
    job_skills_array_struct;

(TERMINAL)

┌────────┬───────────────────────┬─────────────────┬───────────────────────────────────────────────────────┐
│ job_id │    job_title_short    │ salary_year_avg │                  unnest(skills_type)                  │
│ int32  │        varchar        │     double      │    struct(skill_type varchar, skill_name varchar)     │
├────────┼───────────────────────┼─────────────────┼───────────────────────────────────────────────────────┤
│ 503780 │ Data Engineer         │            NULL │ {'skill_type': programming, 'skill_name': c++}        │
│ 503780 │ Data Engineer         │            NULL │ {'skill_type': os, 'skill_name': linux}               │
│ 503821 │ Data Engineer         │            NULL │ {'skill_type': programming, 'skill_name': sql}        │
│ 503821 │ Data Engineer         │            NULL │ {'skill_type': programming, 'skill_name': python}     │
│ 503821 │ Data Engineer         │            NULL │ {'skill_type': cloud, 'skill_name': bigquery}         │
│ 503821 │ Data Engineer         │            NULL │ {'skill_type': analyst_tools, 'skill_name': power bi} │
│ 503821 │ Data Engineer         │            NULL │ {'skill_type': analyst_tools, 'skill_name': ssis}     │
│ 503821 │ Data Engineer         │            NULL │ {'skill_type': analyst_tools, 'skill_name': excel}    │
│ 503821 │ Data Engineer         │            NULL │ {'skill_type': analyst_tools, 'skill_name': qlik}     │
│ 503821 │ Data Engineer         │            NULL │ {'skill_type': analyst_tools, 'skill_name': tableau}  │
│ 503821 │ Data Engineer         │            NULL │ {'skill_type': databases, 'skill_name': sql server}   │
│ 503821 │ Data Engineer         │            NULL │ {'skill_type': databases, 'skill_name': mysql}        │
│ 503821 │ Data Engineer         │            NULL │ {'skill_type': libraries, 'skill_name': airflow}      │
│ 503886 │ Senior Data Scientist │            NULL │ {'skill_type': programming, 'skill_name': python}     │
│ 503886 │ Senior Data Scientist │            NULL │ {'skill_type': programming, 'skill_name': sql}        │
│ 503886 │ Senior Data Scientist │            NULL │ {'skill_type': cloud, 'skill_name': aws}              │
│ 503886 │ Senior Data Scientist │            NULL │ {'skill_type': other, 'skill_name': git}              │
│ 503886 │ Senior Data Scientist │            NULL │ {'skill_type': libraries, 'skill_name': pyspark}      │
│ 503886 │ Senior Data Scientist │            NULL │ {'skill_type': libraries, 'skill_name': hadoop}       │
│ 503886 │ Senior Data Scientist │            NULL │ {'skill_type': libraries, 'skill_name': spark}        │
│    ·   │       ·               │              ·  │                    ·                                  │
│    ·   │       ·               │              ·  │                    ·                                  │
│    ·   │       ·               │              ·  │                    ·                                  │
│ 386341 │ Data Scientist        │            NULL │ {'skill_type': NULL, 'skill_name': NULL}              │
│ 388085 │ Data Scientist        │            NULL │ {'skill_type': NULL, 'skill_name': NULL}              │
│ 388327 │ Data Engineer         │            NULL │ {'skill_type': NULL, 'skill_name': NULL}              │
│ 397243 │ Data Engineer         │            NULL │ {'skill_type': NULL, 'skill_name': NULL}              │
│ 397349 │ Data Scientist        │            NULL │ {'skill_type': NULL, 'skill_name': NULL}              │
│ 401383 │ Software Engineer     │            NULL │ {'skill_type': NULL, 'skill_name': NULL}              │
│ 403151 │ Senior Data Engineer  │            NULL │ {'skill_type': NULL, 'skill_name': NULL}              │
│ 411441 │ Data Analyst          │            NULL │ {'skill_type': NULL, 'skill_name': NULL}              │
│ 415478 │ Data Analyst          │            NULL │ {'skill_type': NULL, 'skill_name': NULL}              │
│ 417053 │ Data Analyst          │            NULL │ {'skill_type': NULL, 'skill_name': NULL}              │
│ 431403 │ Data Scientist        │            NULL │ {'skill_type': NULL, 'skill_name': NULL}              │
│ 434541 │ Data Scientist        │            NULL │ {'skill_type': NULL, 'skill_name': NULL}              │
│ 434804 │ Data Scientist        │            NULL │ {'skill_type': NULL, 'skill_name': NULL}              │
│ 440224 │ Data Analyst          │            NULL │ {'skill_type': NULL, 'skill_name': NULL}              │
│ 448180 │ Data Analyst          │            NULL │ {'skill_type': NULL, 'skill_name': NULL}              │
│ 448258 │ Data Analyst          │            NULL │ {'skill_type': NULL, 'skill_name': NULL}              │
│ 451033 │ Data Analyst          │            NULL │ {'skill_type': NULL, 'skill_name': NULL}              │
│ 454076 │ Software Engineer     │            NULL │ {'skill_type': NULL, 'skill_name': NULL}              │
│ 460010 │ Data Analyst          │            NULL │ {'skill_type': NULL, 'skill_name': NULL}              │
│ 463982 │ Data Analyst          │            NULL │ {'skill_type': NULL, 'skill_name': NULL}              │
└────────┴───────────────────────┴─────────────────┴───────────────────────────────────────────────────────┘
  7.48 million rows (40 shown, 7478801 total)          use .last to show entire result           4 columns

SELECT
    job_id,
    job_title_short,
    salary_year_avg,
    UNNEST(skills_type).skill_type AS skill_type,
    UNNEST(skills_type).skill_name AS skill_name
FROM 
    job_skills_array_struct;

(TERMINAL)

┌────────┬───────────────────────┬─────────────────┬───────────────┬────────────┐
│ job_id │    job_title_short    │ salary_year_avg │  skill_type   │ skill_name │
│ int32  │        varchar        │     double      │    varchar    │  varchar   │
├────────┼───────────────────────┼─────────────────┼───────────────┼────────────┤
│ 503780 │ Data Engineer         │            NULL │ programming   │ c++        │
│ 503780 │ Data Engineer         │            NULL │ os            │ linux      │
│ 503821 │ Data Engineer         │            NULL │ programming   │ sql        │
│ 503821 │ Data Engineer         │            NULL │ programming   │ python     │
│ 503821 │ Data Engineer         │            NULL │ cloud         │ bigquery   │
│ 503821 │ Data Engineer         │            NULL │ analyst_tools │ power bi   │
│ 503821 │ Data Engineer         │            NULL │ analyst_tools │ ssis       │
│ 503821 │ Data Engineer         │            NULL │ analyst_tools │ excel      │
│ 503821 │ Data Engineer         │            NULL │ analyst_tools │ qlik       │
│ 503821 │ Data Engineer         │            NULL │ analyst_tools │ tableau    │
│ 503821 │ Data Engineer         │            NULL │ databases     │ sql server │
│ 503821 │ Data Engineer         │            NULL │ databases     │ mysql      │
│ 503821 │ Data Engineer         │            NULL │ libraries     │ airflow    │
│ 503886 │ Senior Data Scientist │            NULL │ programming   │ python     │
│ 503886 │ Senior Data Scientist │            NULL │ programming   │ sql        │
│ 503886 │ Senior Data Scientist │            NULL │ cloud         │ aws        │
│ 503886 │ Senior Data Scientist │            NULL │ other         │ git        │
│ 503886 │ Senior Data Scientist │            NULL │ libraries     │ pyspark    │
│ 503886 │ Senior Data Scientist │            NULL │ libraries     │ hadoop     │
│ 503886 │ Senior Data Scientist │            NULL │ libraries     │ spark      │
│    ·   │       ·               │              ·  │  ·            │  ·         │
│    ·   │       ·               │              ·  │  ·            │  ·         │
│    ·   │       ·               │              ·  │  ·            │  ·         │
│ 386341 │ Data Scientist        │            NULL │ NULL          │ NULL       │
│ 388085 │ Data Scientist        │            NULL │ NULL          │ NULL       │
│ 388327 │ Data Engineer         │            NULL │ NULL          │ NULL       │
│ 397243 │ Data Engineer         │            NULL │ NULL          │ NULL       │
│ 397349 │ Data Scientist        │            NULL │ NULL          │ NULL       │
│ 401383 │ Software Engineer     │            NULL │ NULL          │ NULL       │
│ 403151 │ Senior Data Engineer  │            NULL │ NULL          │ NULL       │
│ 411441 │ Data Analyst          │            NULL │ NULL          │ NULL       │
│ 415478 │ Data Analyst          │            NULL │ NULL          │ NULL       │
│ 417053 │ Data Analyst          │            NULL │ NULL          │ NULL       │
│ 431403 │ Data Scientist        │            NULL │ NULL          │ NULL       │
│ 434541 │ Data Scientist        │            NULL │ NULL          │ NULL       │
│ 434804 │ Data Scientist        │            NULL │ NULL          │ NULL       │
│ 440224 │ Data Analyst          │            NULL │ NULL          │ NULL       │
│ 448180 │ Data Analyst          │            NULL │ NULL          │ NULL       │
│ 448258 │ Data Analyst          │            NULL │ NULL          │ NULL       │
│ 451033 │ Data Analyst          │            NULL │ NULL          │ NULL       │
│ 454076 │ Software Engineer     │            NULL │ NULL          │ NULL       │
│ 460010 │ Data Analyst          │            NULL │ NULL          │ NULL       │
│ 463982 │ Data Analyst          │            NULL │ NULL          │ NULL       │
└────────┴───────────────────────┴─────────────────┴───────────────┴────────────┘
  7.48 million rows (40 shown, 7478801 total)                         5 columns


WITH flat_skills AS (
    SELECT 
        job_id,
        job_title_short,
        salary_year_avg,
        UNNEST(skills_type).skill_type AS skill_type,
        UNNEST(skills_type).skill_name AS skill_name
    FROM 
        job_skills_array_struct
)
SELECT
    skill_type,
    MEDIAN(salary_year_avg) AS median_salary
FROM flat_skills
GROUP BY skill_type; 

(TERMINAL)

┌───────────────┬───────────────┐
│  skill_type   │ median_salary │
│    varchar    │    double     │
├───────────────┼───────────────┤
│ sync          │      125000.0 │
│ async         │      120000.0 │
│ os            │      122087.0 │
│ NULL          │      100430.0 │
│ other         │      130000.0 │
│ webframeworks │      125000.0 │
│ cloud         │      132500.0 │
│ databases     │      125000.0 │
│ libraries     │      140000.0 │
│ analyst_tools │      103000.0 │
│ programming   │      125000.0 │
└───────────────┴───────────────┘
  11 rows             2 columns











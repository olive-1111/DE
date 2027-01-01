SELECT 'job_postings_fact' as table_name, COUNT(*) as record_count FROM job_postings_fact
UNION ALL
SELECT 'company_dim', COUNT(*) FROM company_dim
UNION ALL
SELECT 'skills_dim', COUNT(*) FROM skills_dim
UNION ALL
SELECT 'skills_job_dim', COUNT(*) FROM skills_job_dim;

(TERMINAL)

┌───────────────────┬──────────────┐
│    table_name     │ record_count │
│      varchar      │    int64     │
├───────────────────┼──────────────┤
│ job_postings_fact │      3241760 │
│ company_dim       │           30 │
│ skills_dim        │          517 │
│ skills_job_dim    │     35353726 │
└───────────────────┴──────────────┘

SELECT 'job_postings_fact sample:' as info;
SELECT * FROM job_postings_fact LIMIT 3;

(TERMINAL)

┌────────┬────────────┬─────────────────┬──────────────┬────────────────┬───┬───────────────┬─────────────┬─────────────────┬─────────────────┐
│ job_id │ company_id │ job_title_short │  job_title   │  job_location  │ … │  job_country  │ salary_rate │ salary_year_avg │ salary_hour_avg │
│ int64  │   int64    │     varchar     │   varchar    │    varchar     │ … │    varchar    │   varchar   │     double      │     double      │
├────────┼────────────┼─────────────────┼──────────────┼────────────────┼───┼───────────────┼─────────────┼─────────────────┼─────────────────┤
│   4593 │       4593 │ Data Analyst    │ Data Analyst │ New York, NY   │ … │ United States │ NULL        │            NULL │            NULL │
│   4594 │       4594 │ Data Analyst    │ Data Analyst │ Washington, DC │ … │ United States │ NULL        │            NULL │            NULL │
│   4595 │       4595 │ Data Analyst    │ Data Analyst │ Fairfax, VA    │ … │ United States │ NULL        │            NULL │            NULL │
└────────┴────────────┴─────────────────┴──────────────┴────────────────┴───┴───────────────┴─────────────┴─────────────────┴─────────────────┘
  3 rows                                         use .last to show entire result                                         16 columns (9 shown)

SELECT 'company_dim sample:' as info;
SELECT * FROM company_dim LIMIT 3;

(TERMINAL)

┌────────────┬──────────────────────┬────────────────────────────┬─────────────────────────────────────────┬─────────────────────────────────────────┐
│ company_id │         name         │            link            │               link_google               │                thumbnail                │
│   int64    │       varchar        │          varchar           │                 varchar                 │                 varchar                 │
├────────────┼──────────────────────┼────────────────────────────┼─────────────────────────────────────────┼─────────────────────────────────────────┤
│       4593 │ Metasys Technologies │ NULL                       │ https://www.google.com/search?gl=us&hl= │ NULL                                    │
│            │                      │                            │ en&q=Metasys+Technologies&sa=X&ved=0ahU │                                         │
│            │                      │                            │ KEwjNqO7e2KX8AhWJpXIEHTxXDe04ChCYkAII7w │                                         │
│            │                      │                            │ o                                       │                                         │
├────────────┼──────────────────────┼────────────────────────────┼─────────────────────────────────────────┼─────────────────────────────────────────┤
│       4594 │ Guidehouse           │ NULL                       │ https://www.google.com/search?gl=us&hl= │ https://encrypted-tbn0.gstatic.com/imag │
│            │                      │                            │ en&q=Guidehouse&sa=X&ved=0ahUKEwiosI_n2 │ es?q=tbn:ANd9GcQbmcC-pbCuIfuWurdAt73eWs │
│            │                      │                            │ KX8AhUCm2oFHWzsD2k4RhCYkAIIxA0          │ xsaGZKSeN2xwC8&s=0                      │
├────────────┼──────────────────────┼────────────────────────────┼─────────────────────────────────────────┼─────────────────────────────────────────┤
│       4595 │ Protask              │ http://www.protaskinc.com/ │ https://www.google.com/search?q=Protask │ https://encrypted-tbn0.gstatic.com/imag │
│            │                      │                            │ &sa=X&ved=0ahUKEwi_taTo2KX8AhVPmmoFHX-l │ es?q=tbn:ANd9GcQqzAaX7nypw1nvKthg8zBA1m │
│            │                      │                            │ BPY4UBCYkAIIzA0                         │ wakyH-vlIVjLlC&s=0                      │
└────────────┴──────────────────────┴────────────────────────────┴─────────────────────────────────────────┴─────────────────────────────────────────┘

SELECT 'skills_dim sample:' as info;
SELECT * FROM skills_dim LIMIT 3;

(TERMINAL)

┌──────────┬─────────┬─────────────┐
│ skill_id │ skills  │    type     │
│  int32   │ varchar │   varchar   │
├──────────┼─────────┼─────────────┤
│        0 │ sql     │ programming │
│        1 │ python  │ programming │
│        2 │ r       │ programming │
└──────────┴─────────┴─────────────┘

SELECT 'skills_job_dim sample:' as info;
SELECT * FROM skills_job_dim LIMIT 3;

(TERMINAL)

┌──────────┬────────┐
│ skill_id │ job_id │
│  int64   │ int64  │
├──────────┼────────┤
│        0 │   4593 │
│        0 │   4594 │
│        1 │   4594 │
└──────────┴────────┘

SELECT
    jpf.job_title,
    cd.name AS company_name,
    sd.skills AS skill
FROM job_postings_fact AS jpf
JOIN company_dim AS cd
    ON jpf.company_id = cd.company_id
JOIN skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id
LIMIT 5;

(TERMINAL)

┌──────────────┬──────────────────────┬──────────┐
│  job_title   │     company_name     │  skill   │
│   varchar    │       varchar        │ varchar  │
├──────────────┼──────────────────────┼──────────┤
│ Data Analyst │ Metasys Technologies │ sql      │
│ Data Analyst │ Guidehouse           │ sql      │
│ Data Analyst │ Guidehouse           │ airflow  │
│ Data Analyst │ Guidehouse           │ airtable │
│ Data Analyst │ Protask              │ sql      │
└──────────────┴──────────────────────┴──────────┘

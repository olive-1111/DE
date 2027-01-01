SELECT *
FROM read_csv ('https://storage.googleapis.com/sql_de/company_dim.csv',
    AUTO_DETECT=true)
LIMIT 10;

(TERMINAL)

┌────────────┬────────────────────────┬────────────────────────────────────┬────────────────────────────────────┬────────────────────────────────────┐
│ company_id │          name          │                link                │            link_google             │             thumbnail              │
│   int64    │        varchar         │              varchar               │              varchar               │              varchar               │
├────────────┼────────────────────────┼────────────────────────────────────┼────────────────────────────────────┼────────────────────────────────────┤
│       4593 │ Metasys Technologies   │ NULL                               │ https://www.google.com/search?gl=u │ NULL                               │
│            │                        │                                    │ s&hl=en&q=Metasys+Technologies&sa= │                                    │
│            │                        │                                    │ X&ved=0ahUKEwjNqO7e2KX8AhWJpXIEHTx │                                    │
│            │                        │                                    │ XDe04ChCYkAII7wo                   │                                    │
├────────────┼────────────────────────┼────────────────────────────────────┼────────────────────────────────────┼────────────────────────────────────┤
│       4594 │ Guidehouse             │ NULL                               │ https://www.google.com/search?gl=u │ https://encrypted-tbn0.gstatic.com │
│            │                        │                                    │ s&hl=en&q=Guidehouse&sa=X&ved=0ahU │ /images?q=tbn:ANd9GcQbmcC-pbCuIfuW │
│            │                        │                                    │ KEwiosI_n2KX8AhUCm2oFHWzsD2k4RhCYk │ urdAt73eWsxsaGZKSeN2xwC8&s=0       │
│            │                        │                                    │ AIIxA0                             │                                    │
├────────────┼────────────────────────┼────────────────────────────────────┼────────────────────────────────────┼────────────────────────────────────┤
│       4595 │ Protask                │ http://www.protaskinc.com/         │ https://www.google.com/search?q=Pr │ https://encrypted-tbn0.gstatic.com │
│            │                        │                                    │ otask&sa=X&ved=0ahUKEwi_taTo2KX8Ah │ /images?q=tbn:ANd9GcQqzAaX7nypw1nv │
│            │                        │                                    │ VPmmoFHX-lBPY4UBCYkAIIzA0          │ Kthg8zBA1mwakyH-vlIVjLlC&s=0       │
├────────────┼────────────────────────┼────────────────────────────────────┼────────────────────────────────────┼────────────────────────────────────┤
│       4596 │ Atria Wealth Solutions │ http://www.atriawealth.com/        │ https://www.google.com/search?hl=e │ https://encrypted-tbn0.gstatic.com │
│            │                        │                                    │ n&gl=us&q=Atria+Wealth+Solutions&s │ /images?q=tbn:ANd9GcRWPMd1HioT6f6A │
│            │                        │                                    │ a=X&ved=0ahUKEwja24Tq2KX8AhVdGVkFH │ y00DqhVlCpTOaRY8d_I52yem0lE&s      │
│            │                        │                                    │ TM4Bts4WhCYkAIIjg4                 │                                    │
├────────────┼────────────────────────┼────────────────────────────────────┼────────────────────────────────────┼────────────────────────────────────┤
│       4597 │ ICONMA, LLC            │ http://www.iconma.com/             │ https://www.google.com/search?q=IC │ https://encrypted-tbn0.gstatic.com │
│            │                        │                                    │ ONMA,+LLC&sa=X&ved=0ahUKEwjy6p3w2K │ /images?q=tbn:ANd9GcSuUzhTtGXnUAQ5 │
│            │                        │                                    │ X8AhUwrHIEHRK5C_YQmJACCLQO         │ 0iypDbcoyQHqRY1cfdFerX9s&s=0       │
├────────────┼────────────────────────┼────────────────────────────────────┼────────────────────────────────────┼────────────────────────────────────┤
│       4598 │ Aquent                 │ http://aquent.com/                 │ https://www.google.com/search?q=Aq │ NULL                               │
│            │                        │                                    │ uent&sa=X&ved=0ahUKEwjy6p3w2KX8AhU │                                    │
│            │                        │                                    │ wrHIEHRK5C_YQmJACCPIO              │                                    │
├────────────┼────────────────────────┼────────────────────────────────────┼────────────────────────────────────┼────────────────────────────────────┤
│       4599 │ Adyen                  │ http://www.adyen.com/              │ https://www.google.com/search?hl=e │ NULL                               │
│            │                        │                                    │ n&gl=us&q=Adyen&sa=X&ved=0ahUKEwjk │                                    │
│            │                        │                                    │ r8Dz2KX8AhVCD1kFHYBJA_Q4ChCYkAII-w │                                    │
│            │                        │                                    │ 4                                  │                                    │
├────────────┼────────────────────────┼────────────────────────────────────┼────────────────────────────────────┼────────────────────────────────────┤
│       4600 │ Albertsons Companies   │ http://www.albertsonscompanies.com │ https://www.google.com/search?hl=e │ https://encrypted-tbn0.gstatic.com │
│            │                        │ /                                  │ n&gl=us&q=Albertsons+Companies&sa= │ /images?q=tbn:ANd9GcRJMMSM3JVIY8PK │
│            │                        │                                    │ X&ved=0ahUKEwjeysT12KX8AhX0UjUKHYF │ n3JqstTUcODytm3gCiug77YSW8Y&s      │
│            │                        │                                    │ 4DxU4FBCYkAII9ws                   │                                    │
├────────────┼────────────────────────┼────────────────────────────────────┼────────────────────────────────────┼────────────────────────────────────┤
│       4601 │ Panda Restaurant Group │ http://www.pandarg.com/            │ https://www.google.com/search?gl=u │ https://encrypted-tbn0.gstatic.com │
│            │                        │                                    │ s&hl=en&q=Panda+Restaurant+Group&s │ /images?q=tbn:ANd9GcRsZPYAJ9MDnx4q │
│            │                        │                                    │ a=X&ved=0ahUKEwir_vL32KX8AhWFMlkFH │ P0_krkqSBhzxp-Y-jzWnTGyq&s=0       │
│            │                        │                                    │ XFqDGE4KBCYkAII8go                 │                                    │
├────────────┼────────────────────────┼────────────────────────────────────┼────────────────────────────────────┼────────────────────────────────────┤
│       4602 │ Diverse Lynx           │ http://www.diverselynx.com/        │ https://www.google.com/search?gl=u │ https://encrypted-tbn0.gstatic.com │
│            │                        │                                    │ s&hl=en&q=Diverse+Lynx&sa=X&ved=0a │ /images?q=tbn:ANd9GcSqFxptto_wEQxl │
│            │                        │                                    │ hUKEwir_vL32KX8AhWFMlkFHXFqDGE4KBC │ J0l6jN8x57KBmzJAUjgQpDCy&s=0       │
│            │                        │                                    │ YkAII5A0                           │                                    │
└────────────┴────────────────────────┴────────────────────────────────────┴────────────────────────────────────┴────────────────────────────────────┘
  10 rows                                                                                                                                  5 columns

INSERT INTO company_dim ()
SELECT *
FROM read_csv ('https://storage.googleapis.com/sql_de/company_dim.csv',
    AUTO_DETECT=true)
LIMIT 10;

INSERT INTO company_dim (company_id, name)
SELECT company_id, name
FROM read_csv ('https://storage.googleapis.com/sql_de/company_dim.csv',
    AUTO_DETECT=true)
LIMIT 10;

INSERT INTO skills_dim (skill_id, skills, type)
SELECT skill_id, skill, type
FROM read_csv ('https://storage.googleapis.com/sql_de/skills_dim.csv',
    AUTO_DETECT=true); 

INSERT INTO job_postings_fact (
    job_id, company_id, job_title_short, job_title, job_location,
    job_via, job_schedule_type, job_work_from_home, search_location,
    job_posted_date, job_no_degree_mention, job_health_insurance,
    job_country, salary_rate, salary_year_avg, salary_hour_avg
)
SELECT 
    job_id, company_id, job_title_short, job_title, job_location,
    job_via, job_schedule_type, job_work_from_home, search_location,
    job_posted_date, job_no_degree_mention, job_health_insurance,
    job_country, salary_rate, salary_year_avg, salary_hour_avg
FROM read_csv ('https://storage.googleapis.com/sql_de/job_postings_facts.csv',                  ,
    AUTO_DETECT=true);

INSERT INTO skills_job_dim (skill_id, job_id)
SELECT skill_id, job_id
FROM read_csv ('https://storage.googleapis.com/sql_de/skills_job_dim.csv',                   ,
    AUTO_DETECT=true);

SELECT 'Company Dim' AS table_name, COUNT(*) AS record_count FROM company_dim
UNION ALL 
SELECT 'Skills Dim', COUNT(*) FROM skills_dim
UNION ALL
SELECT 'Job Postings Fact', COUNT(*) FROM  job_postings_fact
UNION ALL 
SELECT 'Skills Job Dim', COUNT(*) FROM skills_job_dim;

(TERMINAL)

┌───────────────────┬──────────────┐
│    table_name     │ record_count │
│      varchar      │    int64     │
├───────────────────┼──────────────┤
│ Company Dim       │           30 │
│ Skills Dim        │          262 │
│ Job Postings Fact │      1615930 │
│ Skills Job Dim    │      7193426 │
└───────────────────┴──────────────┘

SELECT '=== Company Dimension Sample ===' AS info;
SELECT * FROM company_dim LIMIT 5;

(TERMINAL)

┌────────────┬────────────────────────┬─────────────────────────────┬───────────────────────────────────────┬────────────────────────────────────────┐
│ company_id │          name          │            link             │              link_google              │               thumbnail                │
│   int64    │        varchar         │           varchar           │                varchar                │                varchar                 │
├────────────┼────────────────────────┼─────────────────────────────┼───────────────────────────────────────┼────────────────────────────────────────┤
│       4593 │ Metasys Technologies   │ NULL                        │ https://www.google.com/search?gl=us&h │ NULL                                   │
│            │                        │                             │ l=en&q=Metasys+Technologies&sa=X&ved= │                                        │
│            │                        │                             │ 0ahUKEwjNqO7e2KX8AhWJpXIEHTxXDe04ChCY │                                        │
│            │                        │                             │ kAII7wo                               │                                        │
├────────────┼────────────────────────┼─────────────────────────────┼───────────────────────────────────────┼────────────────────────────────────────┤
│       4594 │ Guidehouse             │ NULL                        │ https://www.google.com/search?gl=us&h │ https://encrypted-tbn0.gstatic.com/ima │
│            │                        │                             │ l=en&q=Guidehouse&sa=X&ved=0ahUKEwios │ ges?q=tbn:ANd9GcQbmcC-pbCuIfuWurdAt73e │
│            │                        │                             │ I_n2KX8AhUCm2oFHWzsD2k4RhCYkAIIxA0    │ WsxsaGZKSeN2xwC8&s=0                   │
├────────────┼────────────────────────┼─────────────────────────────┼───────────────────────────────────────┼────────────────────────────────────────┤
│       4595 │ Protask                │ http://www.protaskinc.com/  │ https://www.google.com/search?q=Prota │ https://encrypted-tbn0.gstatic.com/ima │
│            │                        │                             │ sk&sa=X&ved=0ahUKEwi_taTo2KX8AhVPmmoF │ ges?q=tbn:ANd9GcQqzAaX7nypw1nvKthg8zBA │
│            │                        │                             │ HX-lBPY4UBCYkAIIzA0                   │ 1mwakyH-vlIVjLlC&s=0                   │
├────────────┼────────────────────────┼─────────────────────────────┼───────────────────────────────────────┼────────────────────────────────────────┤
│       4596 │ Atria Wealth Solutions │ http://www.atriawealth.com/ │ https://www.google.com/search?hl=en&g │ https://encrypted-tbn0.gstatic.com/ima │
│            │                        │                             │ l=us&q=Atria+Wealth+Solutions&sa=X&ve │ ges?q=tbn:ANd9GcRWPMd1HioT6f6Ay00DqhVl │
│            │                        │                             │ d=0ahUKEwja24Tq2KX8AhVdGVkFHTM4Bts4Wh │ CpTOaRY8d_I52yem0lE&s                  │
│            │                        │                             │ CYkAIIjg4                             │                                        │
├────────────┼────────────────────────┼─────────────────────────────┼───────────────────────────────────────┼────────────────────────────────────────┤
│       4597 │ ICONMA, LLC            │ http://www.iconma.com/      │ https://www.google.com/search?q=ICONM │ https://encrypted-tbn0.gstatic.com/ima │
│            │                        │                             │ A,+LLC&sa=X&ved=0ahUKEwjy6p3w2KX8AhUw │ ges?q=tbn:ANd9GcSuUzhTtGXnUAQ50iypDbco │
│            │                        │                             │ rHIEHRK5C_YQmJACCLQO                  │ yQHqRY1cfdFerX9s&s=0                   │
└────────────┴────────────────────────┴─────────────────────────────┴───────────────────────────────────────┴────────────────────────────────────────┘

SELECT '=== Skills Dimension Sample ===' AS info;
SELECT * FROM skills_dim LIMIT 5;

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

SELECT '=== Job Postings Fact Sample ===' AS info;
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

SELECT '=== Skills Job Bridge Sample ===' AS info;
SELECT * FROM skills_job_dim LIMIT 5;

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
└──────────┴────────┘
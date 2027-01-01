SELECT 
    job_id, 
    job_title_short,
    salary_year_avg,
    company_id
FROM 
    job_postings_fact
LIMIT 10;
┌────────┬─────────────────────┬─────────────────┬────────────┐
│ job_id │   job_title_short   │ salary_year_avg │ company_id │
│ int32  │       varchar       │     double      │   int32    │
├────────┼─────────────────────┼─────────────────┼────────────┤
│   4593 │ Data Analyst        │            NULL │       4593 │
│   4594 │ Data Analyst        │            NULL │       4594 │
│   4595 │ Data Analyst        │            NULL │       4595 │
│   4596 │ Senior Data Analyst │            NULL │       4596 │
│   4597 │ Data Analyst        │            NULL │       4597 │
│   4598 │ Data Analyst        │            NULL │       4598 │
│   4599 │ Data Analyst        │            NULL │       4599 │
│   4600 │ Data Analyst        │            NULL │       4600 │
│   4601 │ Senior Data Analyst │            NULL │       4601 │
│   4602 │ Business Analyst    │            NULL │       4602 │
└────────┴─────────────────────┴─────────────────┴────────────┘
  10 rows                                           4 columns
data_jobs D 
 
(TERMINAL)
SELECT 
    company_id,
    name 
FROM
    company_dim
LIMIT 10;


(TERMINAL)
SELECT 
    *
FROM
    company_dim
LIMIT 10;
┌────────────┬────────────────────────┬───┬──────────────────────────────────┬──────────────────────┐
│ company_id │          name          │ … │           link_google            │      thumbnail       │
│   int32    │        varchar         │ … │             varchar              │       varchar        │
├────────────┼────────────────────────┼───┼──────────────────────────────────┼──────────────────────┤
│       4593 │ Metasys Technologies   │ … │ https://www.google.com/search?g… │ NULL                 │
│       4594 │ Guidehouse             │ … │ https://www.google.com/search?g… │ https://encrypted-t… │
│       4595 │ Protask                │ … │ https://www.google.com/search?q… │ https://encrypted-t… │
│       4596 │ Atria Wealth Solutions │ … │ https://www.google.com/search?h… │ https://encrypted-t… │
│       4597 │ ICONMA, LLC            │ … │ https://www.google.com/search?q… │ https://encrypted-t… │
│       4598 │ Aquent                 │ … │ https://www.google.com/search?q… │ NULL                 │
│       4599 │ Adyen                  │ … │ https://www.google.com/search?h… │ NULL                 │
│       4600 │ Albertsons Companies   │ … │ https://www.google.com/search?h… │ https://encrypted-t… │
│       4601 │ Panda Restaurant Group │ … │ https://www.google.com/search?g… │ https://encrypted-t… │
│       4602 │ Diverse Lynx           │ … │ https://www.google.com/search?g… │ https://encrypted-t… │
└────────────┴────────────────────────┴───┴──────────────────────────────────┴──────────────────────┘
  10 rows                    use .last to show entire result                    5 columns (4 shown)
data_jobs D SELECT 
                *
            FROM
                company_dim
            WHERE
                name IN ('Facebook', 'Meta');
┌────────────┬──────────┬───────────────────────┬─────────────────────────┬─────────────────────────┐
│ company_id │   name   │         link          │       link_google       │        thumbnail        │
│   int32    │ varchar  │        varchar        │         varchar         │         varchar         │
├────────────┼──────────┼───────────────────────┼─────────────────────────┼─────────────────────────┤
│       6334 │ Meta     │ https://www.meta.com/ │ https://www.google.com/ │ https://encrypted-tbn0. │
│            │          │                       │ search?q=Meta&sa=X&ved= │ gstatic.com/images?q=tb │
│            │          │                       │ 0ahUKEwjtuNHiqqj8AhW_hH │ n:ANd9GcSGWd4ZbDsuXA2YQ │
│            │          │                       │ IEHYYYB_k4FBCYkAIIpA0   │ 7fwMam4nW4cokBZJJYHlWXa │
│            │          │                       │                         │ Rfs&s                   │
├────────────┼──────────┼───────────────────────┼─────────────────────────┼─────────────────────────┤
│     118789 │ Facebook │ https://www.meta.com/ │ https://www.google.com/ │ https://encrypted-tbn0. │
│            │          │                       │ search?gl=us&hl=en&q=Fa │ gstatic.com/images?q=tb │
│            │          │                       │ cebook&sa=X&ved=0ahUKEw │ n:ANd9GcSfMpwG5z5XFHZTi │
│            │          │                       │ jK2NDFo4r9AhUDD1kFHXO0B │ dfTx2N7AVY98uJktMZ-hhxA │
│            │          │                       │ LM4HhCYkAII4gw          │ IxQ&s                   │
└────────────┴──────────┴───────────────────────┴─────────────────────────┴─────────────────────────┘
data_jobs D SELECT *
            FROM skills_job_dim
            LIMIT 5;
┌──────────┬────────┐
│ skill_id │ job_id │
│  int32   │ int32  │
├──────────┼────────┤
│        0 │   4593 │
│        0 │   4594 │
│        1 │   4594 │
│        2 │   4594 │
│        0 │   4595 │
└──────────┴────────┘
data_jobs D SELECT *
            FROM skills_dim
            LIMIT 5;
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
data_jobs D SELECT *
            FROM information_schema.tables;
┌───────────────────────┬──────────────────────┬───┬──────────┬───────────────┬───────────────┐
│     table_catalog     │     table_schema     │ … │ is_typed │ commit_action │ TABLE_COMMENT │
│        varchar        │       varchar        │ … │ varchar  │    varchar    │    varchar    │
├───────────────────────┼──────────────────────┼───┼──────────┼───────────────┼───────────────┤
│ data_jobs             │ main                 │ … │ NO       │ NULL          │ NULL          │
│ data_jobs             │ main                 │ … │ NO       │ NULL          │ NULL          │
│ data_jobs             │ main                 │ … │ NO       │ NULL          │ NULL          │
│ data_jobs             │ main                 │ … │ NO       │ NULL          │ NULL          │
│ sample_data           │ hn                   │ … │ NO       │ NULL          │ NULL          │
│ sample_data           │ kaggle               │ … │ NO       │ NULL          │ NULL          │
│ sample_data           │ nyc                  │ … │ NO       │ NULL          │ NULL          │
│ sample_data           │ nyc                  │ … │ NO       │ NULL          │ NULL          │
│ sample_data           │ nyc                  │ … │ NO       │ NULL          │ NULL          │
│ sample_data           │ stackoverflow_survey │ … │ NO       │ NULL          │ NULL          │
│ sample_data           │ stackoverflow_survey │ … │ NO       │ NULL          │ NULL          │
│ sample_data           │ who                  │ … │ NO       │ NULL          │ NULL          │
│ md_information_schema │ main                 │ … │ NO       │ NULL          │ NULL          │
│ md_information_schema │ main                 │ … │ NO       │ NULL          │ NULL          │
│ md_information_schema │ main                 │ … │ NO       │ NULL          │ NULL          │
│ md_information_schema │ main                 │ … │ NO       │ NULL          │ NULL          │
│ md_information_schema │ main                 │ … │ NO       │ NULL          │ NULL          │
│ md_information_schema │ main                 │ … │ NO       │ NULL          │ NULL          │
│ md_information_schema │ main                 │ … │ NO       │ NULL          │ NULL          │
│ md_information_schema │ main                 │ … │ NO       │ NULL          │ NULL          │
└───────────────────────┴──────────────────────┴───┴──────────┴───────────────┴───────────────┘
  20 rows                use .last to show entire result                 13 columns (5 shown)

(TERMINAL)
data_jobs D SELECT 
            *
            FROM
            information_schema.tables
            WHERE table_catalog = 'data_jobs';
┌───────────────┬──────────────┬───────────────────┬───┬──────────┬───────────────┬───────────────┐
│ table_catalog │ table_schema │    table_name     │ … │ is_typed │ commit_action │ TABLE_COMMENT │
│    varchar    │   varchar    │      varchar      │ … │ varchar  │    varchar    │    varchar    │
├───────────────┼──────────────┼───────────────────┼───┼──────────┼───────────────┼───────────────┤
│ data_jobs     │ main         │ company_dim       │ … │ NO       │ NULL          │ NULL          │
│ data_jobs     │ main         │ job_postings_fact │ … │ NO       │ NULL          │ NULL          │
│ data_jobs     │ main         │ skills_dim        │ … │ NO       │ NULL          │ NULL          │
│ data_jobs     │ main         │ skills_job_dim    │ … │ NO       │ NULL          │ NULL          │
└───────────────┴──────────────┴───────────────────┴───┴──────────┴───────────────┴───────────────┘
  4 rows                   use .last to show entire result                   13 columns (6 shown)

  (TERMINAL)

  data_jobs D SELECT 
            *
            FROM information_schema.columns
            WHERE table_catalog = 'data_jobs';
┌───────────────┬──────────────┬───┬───────────────────────┬──────────────┬────────────────┐
│ table_catalog │ table_schema │ … │ generation_expression │ is_updatable │ COLUMN_COMMENT │
│    varchar    │   varchar    │ … │        varchar        │   boolean    │    varchar     │
├───────────────┼──────────────┼───┼───────────────────────┼──────────────┼────────────────┤
│ data_jobs     │ main         │ … │ NULL                  │ NULL         │ NULL           │
│ data_jobs     │ main         │ … │ NULL                  │ NULL         │ NULL           │
│ data_jobs     │ main         │ … │ NULL                  │ NULL         │ NULL           │
│ data_jobs     │ main         │ … │ NULL                  │ NULL         │ NULL           │
│ data_jobs     │ main         │ … │ NULL                  │ NULL         │ NULL           │
│ data_jobs     │ main         │ … │ NULL                  │ NULL         │ NULL           │
│ data_jobs     │ main         │ … │ NULL                  │ NULL         │ NULL           │
│ data_jobs     │ main         │ … │ NULL                  │ NULL         │ NULL           │
│ data_jobs     │ main         │ … │ NULL                  │ NULL         │ NULL           │
│ data_jobs     │ main         │ … │ NULL                  │ NULL         │ NULL           │
│ data_jobs     │ main         │ … │ NULL                  │ NULL         │ NULL           │
│ data_jobs     │ main         │ … │ NULL                  │ NULL         │ NULL           │
│ data_jobs     │ main         │ … │ NULL                  │ NULL         │ NULL           │
│ data_jobs     │ main         │ … │ NULL                  │ NULL         │ NULL           │
│ data_jobs     │ main         │ … │ NULL                  │ NULL         │ NULL           │
│ data_jobs     │ main         │ … │ NULL                  │ NULL         │ NULL           │
│ data_jobs     │ main         │ … │ NULL                  │ NULL         │ NULL           │
│ data_jobs     │ main         │ … │ NULL                  │ NULL         │ NULL           │
│ data_jobs     │ main         │ … │ NULL                  │ NULL         │ NULL           │
│ data_jobs     │ main         │ … │ NULL                  │ NULL         │ NULL           │
│ data_jobs     │ main         │ … │ NULL                  │ NULL         │ NULL           │
│ data_jobs     │ main         │ … │ NULL                  │ NULL         │ NULL           │
│ data_jobs     │ main         │ … │ NULL                  │ NULL         │ NULL           │
│ data_jobs     │ main         │ … │ NULL                  │ NULL         │ NULL           │
│ data_jobs     │ main         │ … │ NULL                  │ NULL         │ NULL           │
│ data_jobs     │ main         │ … │ NULL                  │ NULL         │ NULL           │
└───────────────┴──────────────┴───┴───────────────────────┴──────────────┴────────────────┘
  26 rows               use .last to show entire result               45 columns (5 shown)

data_jobs D PRAGMA show_tables;
┌───────────────────┐
│       name        │
│      varchar      │
├───────────────────┤
│ company_dim       │
│ job_postings_fact │
│ skills_dim        │
│ skills_job_dim    │
└───────────────────┘
(TERMINAL)
data_jobs D PRAGMA show_tables_expanded;
┌───────────────────────┬──────────────────────┬───┬────────────────────────────────────┬───────────┐
│       database        │        schema        │ … │            column_types            │ temporary │
│        varchar        │       varchar        │ … │             varchar[]              │  boolean  │
├───────────────────────┼──────────────────────┼───┼────────────────────────────────────┼───────────┤
│ data_jobs             │ main                 │ … │ [INTEGER, VARCHAR, VARCHAR, VARCH… │ false     │
│ data_jobs             │ main                 │ … │ [INTEGER, INTEGER, VARCHAR, VARCH… │ false     │
│ data_jobs             │ main                 │ … │ [INTEGER, VARCHAR, VARCHAR]        │ false     │
│ data_jobs             │ main                 │ … │ [INTEGER, INTEGER]                 │ false     │
│ md_information_schema │ main                 │ … │ [VARCHAR, UUID, UUID, VARCHAR, TI… │ false     │
│ md_information_schema │ main                 │ … │ [VARCHAR, UUID, TIMESTAMP WITH TI… │ false     │
│ md_information_schema │ main                 │ … │ [VARCHAR, VARCHAR, VARCHAR, UUID,… │ false     │
│ md_information_schema │ main                 │ … │ [UUID, VARCHAR, TIMESTAMP WITH TI… │ false     │
│ md_information_schema │ main                 │ … │ [UUID, VARCHAR, TIMESTAMP WITH TI… │ false     │
│ md_information_schema │ main                 │ … │ [VARCHAR, VARCHAR, VARCHAR, VARCH… │ false     │
│ md_information_schema │ main                 │ … │ [VARCHAR, UUID, TIMESTAMP_S, TIME… │ false     │
│ md_information_schema │ main                 │ … │ [VARCHAR, UUID, TIMESTAMP_S, TIME… │ false     │
│ sample_data           │ hn                   │ … │ [VARCHAR, VARCHAR, VARCHAR, BOOLE… │ false     │
│ sample_data           │ kaggle               │ … │ [VARCHAR, VARCHAR, 'FLOAT[512]', … │ false     │
│ sample_data           │ nyc                  │ … │ [VARCHAR, VARCHAR, VARCHAR, TIMES… │ false     │
│ sample_data           │ nyc                  │ … │ [BIGINT, TIMESTAMP, TIMESTAMP, VA… │ false     │
│ sample_data           │ nyc                  │ … │ [BIGINT, TIMESTAMP, TIMESTAMP, DO… │ false     │
│ sample_data           │ stackoverflow_survey │ … │ [BIGINT, VARCHAR, VARCHAR, VARCHA… │ false     │
│ sample_data           │ stackoverflow_survey │ … │ [VARCHAR, VARCHAR, VARCHAR, VARCH… │ false     │
│ sample_data           │ who                  │ … │ [VARCHAR, VARCHAR, VARCHAR, VARCH… │ false     │
└───────────────────────┴──────────────────────┴───┴────────────────────────────────────┴───────────┘
  20 rows                    use .last to show entire result                    6 columns (4 shown)

(TERMINAL)
data_jobs D DESCRIBE job_postings_fact;
┌──────────────────────────────────────────┐
│            job_postings_fact             │
│                                          │
│ job_id                integer   not null │
│ company_id            integer            │
│ job_title_short       varchar            │
│ job_title             varchar            │
│ job_location          varchar            │
│ job_via               varchar            │
│ job_schedule_type     varchar            │
│ job_work_from_home    boolean            │
│ search_location       varchar            │
│ job_posted_date       timestamp          │
│ job_no_degree_mention boolean            │
│ job_health_insurance  boolean            │
│ job_country           varchar            │
│ salary_rate           varchar            │
│ salary_year_avg       double             │
│ salary_hour_avg       double             │


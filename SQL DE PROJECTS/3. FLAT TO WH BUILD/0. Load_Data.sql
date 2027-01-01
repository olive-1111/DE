CREATE TABLE job_postings (
    job_title_short VARCHAR,
    job_title VARCHAR,
    job_location VARCHAR,
    job_via VARCHAR,
    job_schedule_type VARCHAR,
    job_work_from_home BOOLEAN,
    search_location VARCHAR,
    job_posted_date TIMESTAMP,
    job_no_degree_mention BOOLEAN,
    job_health_insurance BOOLEAN,
    job_country VARCHAR,
    salary_rate VARCHAR,
    salary_year_avg DOUBLE,
    salary_hour_avg DOUBLE,
    company_name VARCHAR,
    job_skills VARCHAR,
    job_type_skills VARCHAR
);

COPY job_postings 
FROM 'https://storage.googleapis.com/sql_de/job_postings_flat.csv'
WITH (
    FORMAT CSV,
    HEADER true,
    DELIMITER ','
);

SELECT COUNT(*) as total_records FROM job_postings;

(TERMINAL)

┌────────────────┐
│ total_records  │
│     int64      │
├────────────────┤
│    1615930     │
│ (1.62 million) │
└────────────────┘

SELECT * FROM job_postings LIMIT 5;

(TERMINAL)

┌─────────────────────┬────────────────────────────────────┬────────────────┬───┬──────────────────────┬──────────────────────┬──────────────────────┐
│   job_title_short   │             job_title              │  job_location  │ … │     company_name     │      job_skills      │   job_type_skills    │
│       varchar       │              varchar               │    varchar     │ … │       varchar        │       varchar        │       varchar        │
├─────────────────────┼────────────────────────────────────┼────────────────┼───┼──────────────────────┼──────────────────────┼──────────────────────┤
│ Data Analyst        │ Data Analyst                       │ New York, NY   │ … │ Metasys Technologies │ ['sql', 'snowflake'… │ {'analyst_tools': [… │
│ Data Analyst        │ Data Analyst                       │ Washington, DC │ … │ Guidehouse           │ ['sql', 'python', '… │ {'analyst_tools': [… │
│ Data Analyst        │ Data Analyst                       │ Fairfax, VA    │ … │ Protask              │ ['sql', 'jira']      │ {'async': ['jira'],… │
│ Senior Data Analyst │ Senior Data Analyst / Platform Ex… │ Worcester, MA  │ … │ Atria Wealth Soluti… │ ['sql', 'atlassian'… │ {'async': ['jira'],… │
│ Data Analyst        │ Data Analyst                       │ Sunnyvale, CA  │ … │ ICONMA, LLC          │ ['sql', 'python']    │ {'programming': ['s… │
└─────────────────────┴────────────────────────────────────┴────────────────┴───┴──────────────────────┴──────────────────────┴──────────────────────┘


DESCRIBE job_postings;

(TERMINAL)

┌─────────────────────────────────┐
│          job_postings           │
│                                 │
│ job_title_short       varchar   │
│ job_title             varchar   │
│ job_location          varchar   │
│ job_via               varchar   │
│ job_schedule_type     varchar   │
│ job_work_from_home    boolean   │
│ search_location       varchar   │
│ job_posted_date       timestamp │
│ job_no_degree_mention boolean   │
│ job_health_insurance  boolean   │
│ job_country           varchar   │
│ salary_rate           varchar   │
│ salary_year_avg       double    │
│ salary_hour_avg       double    │
│ company_name          varchar   │
│ job_skills            varchar   │
│ job_type_skills       varchar   │
└─────────────────────────────────┘
CREATE DATABASE jobs_mart;

SHOW DATABASES;

(TERMINAL)

┌───────────────────────┐
│     database_name     │
│        varchar        │
├───────────────────────┤
│ data_jobs             │
│ jobs_mart             │
│ md_information_schema │
│ my_db                 │
│ sample_data           │
└───────────────────────┘

CREATE DATABASE IF NOT EXISTS jobs_mart;

SHOW DATABASES;

(TERMINAL)

┌───────────────────────┐
│     database_name     │
│        varchar        │
├───────────────────────┤
│ data_jobs             │
│ jobs_mart             │
│ md_information_schema │
│ my_db                 │
│ sample_data           │
└───────────────────────┘

DROP DATABASE jobs_mart;

SHOW DATABASES;

(TERMINAL)

┌───────────────────────┐
│     database_name     │
│        varchar        │
├───────────────────────┤
│ data_jobs             │
│ md_information_schema │
│ my_db                 │
│ sample_data           │
└───────────────────────┘

SELECT *
FROM information_schema.schemata; 

(TERMINAL)

┌───────────────────────┬──────────────────────┬──────────────┬──────────────────────┬──────────────────────┬──────────────────────┬──────────┐
│     catalog_name      │     schema_name      │ schema_owner │ default_character_se │ default_character_se │ default_character_se │ sql_path │
│                       │                      │              │      t_catalog       │       t_schema       │        t_name        │          │
│        varchar        │       varchar        │   varchar    │       varchar        │       varchar        │       varchar        │ varchar  │
├───────────────────────┼──────────────────────┼──────────────┼──────────────────────┼──────────────────────┼──────────────────────┼──────────┤
│ data_jobs             │ main                 │ duckdb       │ NULL                 │ NULL                 │ NULL                 │ NULL     │
├───────────────────────┼──────────────────────┼──────────────┼──────────────────────┼──────────────────────┼──────────────────────┼──────────┤
│ jobs_mart             │ main                 │ duckdb       │ NULL                 │ NULL                 │ NULL                 │ NULL     │
├───────────────────────┼──────────────────────┼──────────────┼──────────────────────┼──────────────────────┼──────────────────────┼──────────┤
│ md_information_schema │ main                 │ duckdb       │ NULL                 │ NULL                 │ NULL                 │ NULL     │
├───────────────────────┼──────────────────────┼──────────────┼──────────────────────┼──────────────────────┼──────────────────────┼──────────┤
│ my_db                 │ main                 │ duckdb       │ NULL                 │ NULL                 │ NULL                 │ NULL     │
├───────────────────────┼──────────────────────┼──────────────┼──────────────────────┼──────────────────────┼──────────────────────┼──────────┤
│ sample_data           │ hn                   │ duckdb       │ NULL                 │ NULL                 │ NULL                 │ NULL     │
├───────────────────────┼──────────────────────┼──────────────┼──────────────────────┼──────────────────────┼──────────────────────┼──────────┤
│ sample_data           │ kaggle               │ duckdb       │ NULL                 │ NULL                 │ NULL                 │ NULL     │
├───────────────────────┼──────────────────────┼──────────────┼──────────────────────┼──────────────────────┼──────────────────────┼──────────┤
│ sample_data           │ main                 │ duckdb       │ NULL                 │ NULL                 │ NULL                 │ NULL     │
├───────────────────────┼──────────────────────┼──────────────┼──────────────────────┼──────────────────────┼──────────────────────┼──────────┤
│ sample_data           │ nyc                  │ duckdb       │ NULL                 │ NULL                 │ NULL                 │ NULL     │
├───────────────────────┼──────────────────────┼──────────────┼──────────────────────┼──────────────────────┼──────────────────────┼──────────┤
│ sample_data           │ stackoverflow_survey │ duckdb       │ NULL                 │ NULL                 │ NULL                 │ NULL     │
├───────────────────────┼──────────────────────┼──────────────┼──────────────────────┼──────────────────────┼──────────────────────┼──────────┤
│ sample_data           │ who                  │ duckdb       │ NULL                 │ NULL                 │ NULL                 │ NULL     │
├───────────────────────┼──────────────────────┼──────────────┼──────────────────────┼──────────────────────┼──────────────────────┼──────────┤
│ system                │ information_schema   │ duckdb       │ NULL                 │ NULL                 │ NULL                 │ NULL     │
├───────────────────────┼──────────────────────┼──────────────┼──────────────────────┼──────────────────────┼──────────────────────┼──────────┤
│ system                │ main                 │ duckdb       │ NULL                 │ NULL                 │ NULL                 │ NULL     │
├───────────────────────┼──────────────────────┼──────────────┼──────────────────────┼──────────────────────┼──────────────────────┼──────────┤
│ system                │ pg_catalog           │ duckdb       │ NULL                 │ NULL                 │ NULL                 │ NULL     │
├───────────────────────┼──────────────────────┼──────────────┼──────────────────────┼──────────────────────┼──────────────────────┼──────────┤
│ temp                  │ main                 │ duckdb       │ NULL                 │ NULL                 │ NULL                 │ NULL     │
└───────────────────────┴──────────────────────┴──────────────┴──────────────────────┴──────────────────────┴──────────────────────┴──────────┘
  14 rows                                                                                                                           7 columns

USE jobs_mart;

CREATE SCHEMA jobs_mart.staging;

CREATE SCHEMA IF NOT EXISTS staging;

DROP SCHEMA staging;

CREATE TABLE preferred_roles(
    role_id INTEGER
    role_name VARCHAR
);

SELECT *
FROM information_schema.tables
WHERE table_catalog = 'jobs_mart';

(TERMINAL)

┌───────────────┬──────────────┬─────────────────┬────────────┬───┬────────────────────┬──────────┬───────────────┬───────────────┐
│ table_catalog │ table_schema │   table_name    │ table_type │ … │ is_insertable_into │ is_typed │ commit_action │ TABLE_COMMENT │
│    varchar    │   varchar    │     varchar     │  varchar   │ … │      varchar       │ varchar  │    varchar    │    varchar    │
├───────────────┼──────────────┼─────────────────┼────────────┼───┼────────────────────┼──────────┼───────────────┼───────────────┤
│ jobs_mart     │ main         │ preferred_roles │ BASE TABLE │ … │ YES                │ NO       │ NULL          │ NULL          │
└───────────────┴──────────────┴─────────────────┴────────────┴───┴────────────────────┴──────────┴───────────────┴───────────────┘
  1 rows                                   use .last to show entire result                                   13 columns (8 shown)

CREATE TABLE staging.preferred_roles(
    role_id INTEGER,
    role_name VARCHAR
);

DROP TABLE preferred_roles;

DROP TABLE IF NOT EXISTS preferred_roles;

INSERT INTO  staging.preferred_roles (role_id, role_name) 
VALUES
    (1, 'Data Engineer'),
    (2, 'Senior Data Engineer'),
    (3, 'Software Engineer');

SELECT *
FROM staging.preferred_roles; 

(TERMINAL)

┌─────────┬──────────────────────┐
│ role_id │      role_name       │
│  int32  │       varchar        │
├─────────┼──────────────────────┤
│       1 │ Data Engineer        │
│       2 │ Senior Data Engineer │
│       3 │ Software Engineer    │
└─────────┴──────────────────────┘

ALTER TABLE staging.preferred_roles
ADD COLUMN preferred_role BOOLEAN;

ALTER TABLE staging.preferred_roles
DROP COLUMN preferred_role;

UPDATE staging.preferred_roles
SET preferred_role = TRUE
WHERE role_id = 1 OR role_id = 2;

UPDATE staging.preferred_roles
SET preferred_role = FALSE
WHERE role_id = 3;

ALTER TABLE staging.preferred_roles
RENAME TO priority_roles;

SELECT *
FROM staging.priority_roles;

ALTER TABLE staging.priority_roles
RENAME COLUMN preferred_role TO priority_lvl;

ALTER TABLE staging.priority_roles
ALTER COLUMN priority_lvl TYPE INTEGER;

ALTER TABLE staging.priority_roles
ALTER COLUMN role_name TYPE INTEGER;

(TERMINAL)

Conversion Error:
Could not convert string 'Data Engineer' to INT32

UPDATE staging.priority_roles
SET priority_lvl = 3
WHERE role_id = 3;

SELECT *
FROM staging.priority_roles;

(TERMINAL)

┌─────────┬──────────────────────┬──────────────┐
│ role_id │      role_name       │ priority_lvl │
│  int32  │       varchar        │    int32     │
├─────────┼──────────────────────┼──────────────┤
│       1 │ Data Engineer        │            1 │
│       2 │ Senior Data Engineer │            1 │
│       3 │ Software Engineer    │            3 │
└─────────┴──────────────────────┴──────────────┘
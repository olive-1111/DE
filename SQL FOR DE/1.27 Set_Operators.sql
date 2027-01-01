SELECT UNNEST([1,1,1,2])
INTERSECT
SELECT UNNEST([1,1,3]);

(TERMINAL)

┌─────────────────────────────────────┐
│ unnest(main.list_value(1, 1, 1, 2)) │
│                int32                │
├─────────────────────────────────────┤
│                                   1 │
└─────────────────────────────────────┘

SELECT UNNEST([1,1,1,2])
INTERSECT ALL
SELECT UNNEST([1,1,3]);

(TERMINAL)

┌─────────────────────────────────────┐
│ unnest(main.list_value(1, 1, 1, 2)) │
│                int32                │
├─────────────────────────────────────┤
│                                   1 │
│                                   1 │
└─────────────────────────────────────┘

SELECT UNNEST([1,1,1,2])
EXCEPT
SELECT UNNEST([1,1,3]);

(TERMINAL)

┌─────────────────────────────────────┐
│ unnest(main.list_value(1, 1, 1, 2)) │
│                int32                │
├─────────────────────────────────────┤
│                                   2 │
└─────────────────────────────────────┘

SELECT UNNEST([1,1,1,2])
EXCEPT ALL 
SELECT UNNEST([1,1,3]);

(TERMINAL)

┌─────────────────────────────────────┐
│ unnest(main.list_value(1, 1, 1, 2)) │
│                int32                │
├─────────────────────────────────────┤
│                                   2 │
│                                   1 │
└─────────────────────────────────────┘

CREATE TEMP TABLE jobs_2023 AS 
SELECT * EXCLUDE (job_id, job_posted_date)
FROM job_postings_fact;

DESCRIBE
SELECT * EXCLUDE (job_id, job_posted_date)
FROM job_postings_fact;

(TERMINAL)

┌───────────────────────────────┐
│       job_postings_fact       │
│                               │
│ company_id            integer │
│ job_title_short       varchar │
│ job_title             varchar │
│ job_location          varchar │
│ job_via               varchar │
│ job_schedule_type     varchar │
│ job_work_from_home    boolean │
│ search_location       varchar │
│ job_no_degree_mention boolean │
│ job_health_insurance  boolean │
│ job_country           varchar │
│ salary_rate           varchar │
│ salary_year_avg       double  │
│ salary_hour_avg       double  │
└───────────────────────────────┘

SELECT * EXCLUDE (job_id, job_posted_date)
FROM job_postings_fact
WHERE EXTRACT(YEAR FROM job_posted_date) = 2023;

(TERMINAL)

┌────────────┬───────────────────────┬──────────────────────┬──────────────────────┬───┬───────────────┬─────────────┬─────────────────┬─────────────────┐
│ company_id │    job_title_short    │      job_title       │     job_location     │ … │  job_country  │ salary_rate │ salary_year_avg │ salary_hour_avg │
│   int32    │        varchar        │       varchar        │       varchar        │ … │    varchar    │   varchar   │     double      │     double      │
├────────────┼───────────────────────┼──────────────────────┼──────────────────────┼───┼───────────────┼─────────────┼─────────────────┼─────────────────┤
│       4593 │ Data Analyst          │ Data Analyst         │ New York, NY         │ … │ United States │ NULL        │            NULL │            NULL │
│       4594 │ Data Analyst          │ Data Analyst         │ Washington, DC       │ … │ United States │ NULL        │            NULL │            NULL │
│       4595 │ Data Analyst          │ Data Analyst         │ Fairfax, VA          │ … │ United States │ NULL        │            NULL │            NULL │
│       4596 │ Senior Data Analyst   │ Senior Data Analyst… │ Worcester, MA        │ … │ United States │ NULL        │            NULL │            NULL │
│       4597 │ Data Analyst          │ Data Analyst         │ Sunnyvale, CA        │ … │ United States │ NULL        │            NULL │            NULL │
│       4598 │ Data Analyst          │ Jr. Data Analyst     │ Torrance, CA         │ … │ United States │ NULL        │            NULL │            NULL │
│       4599 │ Data Analyst          │ Data Analyst         │ San Francisco, CA    │ … │ United States │ NULL        │            NULL │            NULL │
│       4600 │ Data Analyst          │ Loyalty Data Analys… │ Pleasanton, CA       │ … │ United States │ NULL        │            NULL │            NULL │
│       4601 │ Senior Data Analyst   │ Senior data analyst  │ Rosemead, CA         │ … │ United States │ NULL        │            NULL │            NULL │
│       4602 │ Business Analyst      │ Business Analyst - … │ Thousand Oaks, CA    │ … │ United States │ NULL        │            NULL │            NULL │
│       4603 │ Data Analyst          │ Technical Data Anal… │ Vandenberg AFB, CA   │ … │ United States │ NULL        │            NULL │            NULL │
│       4604 │ Data Analyst          │ Neuroscience Resear… │ Stanford, CA         │ … │ United States │ NULL        │            NULL │            NULL │
│       4605 │ Data Analyst          │ Data Analyst         │ Irvine, CA           │ … │ United States │ NULL        │            NULL │            NULL │
│       4606 │ Data Analyst          │ BI Data Analyst      │ San Jose, CA         │ … │ United States │ NULL        │            NULL │            NULL │
│       4607 │ Data Analyst          │ EDI Data Analyst     │ Fullerton, CA        │ … │ United States │ NULL        │            NULL │            NULL │
│       4608 │ Data Analyst          │ Data Analyst for Me… │ Pasadena, CA         │ … │ United States │ NULL        │            NULL │            NULL │
│       4609 │ Data Analyst          │ BI Data Analyst      │ Santa Clara, CA      │ … │ United States │ NULL        │            NULL │            NULL │
│       4610 │ Data Analyst          │ Data Analyst, Partn… │ San Francisco, CA    │ … │ United States │ hour        │            NULL │            20.0 │
│       4611 │ Data Analyst          │ Guidewire Policy Da… │ Sunnyvale, CA        │ … │ United States │ NULL        │            NULL │            NULL │
│       4612 │ Data Analyst          │ Sr. Data Analyst     │ Los Angeles, CA      │ … │ United States │ NULL        │            NULL │            NULL │
│         ·  │      ·                │        ·             │    ·                 │ … │ ·             │  ·          │              ·  │              ·  │
│         ·  │      ·                │        ·             │    ·                 │ … │ ·             │  ·          │              ·  │              ·  │
│         ·  │      ·                │        ·             │    ·                 │ … │ ·             │  ·          │              ·  │              ·  │
│       6069 │ Data Engineer         │ Data engineer remote │ Anywhere             │ … │ Sudan         │ NULL        │            NULL │            NULL │
│      22457 │ Data Engineer         │ Data Engineer - Mas… │ Hartford, CT         │ … │ Sudan         │ NULL        │            NULL │            NULL │
│      20455 │ Senior Data Engineer  │ Senior data engineer │ Dallas, TX           │ … │ Sudan         │ NULL        │            NULL │            NULL │
│      10582 │ Data Engineer         │ Data Engineer-Super… │ Fremont, CA          │ … │ Sudan         │ NULL        │            NULL │            NULL │
│      20455 │ Senior Data Engineer  │ Senior data engineer │ Dallas, TX           │ … │ Sudan         │ NULL        │            NULL │            NULL │
│       4640 │ Data Engineer         │ Azure data engineer  │ Austin, TX           │ … │ Sudan         │ NULL        │            NULL │            NULL │
│       6778 │ Data Scientist        │ Data scientist       │ Dallas, TX           │ … │ Sudan         │ year        │        162500.0 │            NULL │
│       4640 │ Data Engineer         │ Azure data engineer  │ Austin, TX           │ … │ Sudan         │ NULL        │            NULL │            NULL │
│       6778 │ Data Scientist        │ Data scientist       │ Dallas, TX           │ … │ Sudan         │ year        │        162500.0 │            NULL │
│      23597 │ Data Engineer         │ Data Engineer        │ Las Vegas, NV        │ … │ Sudan         │ NULL        │            NULL │            NULL │
│     627979 │ Data Engineer         │ Data engineer        │ Sunnyvale, CA        │ … │ Sudan         │ NULL        │            NULL │            NULL │
│     791940 │ Data Engineer         │ Data engineer        │ San Francisco, CA    │ … │ Sudan         │ NULL        │            NULL │            NULL │
│     791940 │ Data Engineer         │ Data engineer        │ San Francisco, CA    │ … │ Sudan         │ NULL        │            NULL │            NULL │
│      28572 │ Data Engineer         │ Data Engineer - Vic… │ New York, NY         │ … │ Sudan         │ NULL        │            NULL │            NULL │
│     624711 │ Data Engineer         │ Staff engineer data  │ Southfield, MI       │ … │ Sudan         │ year        │        140000.0 │            NULL │
│     624711 │ Data Engineer         │ Staff engineer data  │ Southfield, MI       │ … │ Sudan         │ year        │        140000.0 │            NULL │
│       6531 │ Senior Data Analyst   │ Marketing Data & An… │ Boston, MA  (+1 oth… │ … │ United States │ NULL        │            NULL │            NULL │
│      12414 │ Machine Learning Eng… │ Intelligence analyst │ Boston, MA           │ … │ United States │ NULL        │            NULL │            NULL │
│       6531 │ Senior Data Analyst   │ Marketing Data & An… │ Boston, MA  (+1 oth… │ … │ United States │ NULL        │            NULL │            NULL │
│      12414 │ Machine Learning Eng… │ Intelligence analyst │ Boston, MA           │ … │ United States │ NULL        │            NULL │            NULL │
└────────────┴───────────────────────┴──────────────────────┴──────────────────────┴───┴───────────────┴─────────────┴─────────────────┴─────────────────┘
  787356 rows (40 shown)                                      use .last to show entire result                                       14 columns (8 shown)

SELECT * FROM jobs_2023;

(TERMINAL)

┌────────────┬───────────────────────┬──────────────────────────────────────┬──────────────────────┬───┬─────────────┬─────────────────┬─────────────────┐
│ company_id │    job_title_short    │              job_title               │     job_location     │ … │ salary_rate │ salary_year_avg │ salary_hour_avg │
│   int32    │        varchar        │               varchar                │       varchar        │ … │   varchar   │     double      │     double      │
├────────────┼───────────────────────┼──────────────────────────────────────┼──────────────────────┼───┼─────────────┼─────────────────┼─────────────────┤
│       4593 │ Data Analyst          │ Data Analyst                         │ New York, NY         │ … │ NULL        │            NULL │            NULL │
│       4594 │ Data Analyst          │ Data Analyst                         │ Washington, DC       │ … │ NULL        │            NULL │            NULL │
│       4595 │ Data Analyst          │ Data Analyst                         │ Fairfax, VA          │ … │ NULL        │            NULL │            NULL │
│       4596 │ Senior Data Analyst   │ Senior Data Analyst / Platform Expe… │ Worcester, MA        │ … │ NULL        │            NULL │            NULL │
│       4597 │ Data Analyst          │ Data Analyst                         │ Sunnyvale, CA        │ … │ NULL        │            NULL │            NULL │
│       4598 │ Data Analyst          │ Jr. Data Analyst                     │ Torrance, CA         │ … │ NULL        │            NULL │            NULL │
│       4599 │ Data Analyst          │ Data Analyst                         │ San Francisco, CA    │ … │ NULL        │            NULL │            NULL │
│       4600 │ Data Analyst          │ Loyalty Data Analyst III             │ Pleasanton, CA       │ … │ NULL        │            NULL │            NULL │
│       4601 │ Senior Data Analyst   │ Senior data analyst                  │ Rosemead, CA         │ … │ NULL        │            NULL │            NULL │
│       4602 │ Business Analyst      │ Business Analyst - Taxonomy/Ontology │ Thousand Oaks, CA    │ … │ NULL        │            NULL │            NULL │
│       4603 │ Data Analyst          │ Technical Data Analyst / Designer -… │ Vandenberg AFB, CA   │ … │ NULL        │            NULL │            NULL │
│       4604 │ Data Analyst          │ Neuroscience Research Data Analyst   │ Stanford, CA         │ … │ NULL        │            NULL │            NULL │
│       4605 │ Data Analyst          │ Data Analyst                         │ Irvine, CA           │ … │ NULL        │            NULL │            NULL │
│       4606 │ Data Analyst          │ BI Data Analyst                      │ San Jose, CA         │ … │ NULL        │            NULL │            NULL │
│       4607 │ Data Analyst          │ EDI Data Analyst                     │ Fullerton, CA        │ … │ NULL        │            NULL │            NULL │
│       4608 │ Data Analyst          │ Data Analyst for Member Contact Cen… │ Pasadena, CA         │ … │ NULL        │            NULL │            NULL │
│       4609 │ Data Analyst          │ BI Data Analyst                      │ Santa Clara, CA      │ … │ NULL        │            NULL │            NULL │
│       4610 │ Data Analyst          │ Data Analyst, Partner Operations (E… │ San Francisco, CA    │ … │ hour        │            NULL │            20.0 │
│       4611 │ Data Analyst          │ Guidewire Policy Data Analyst        │ Sunnyvale, CA        │ … │ NULL        │            NULL │            NULL │
│       4612 │ Data Analyst          │ Sr. Data Analyst                     │ Los Angeles, CA      │ … │ NULL        │            NULL │            NULL │
│         ·  │      ·                │        ·                             │        ·             │ … │ ·           │              ·  │              ·  │
│         ·  │      ·                │        ·                             │        ·             │ … │ ·           │              ·  │              ·  │
│         ·  │      ·                │        ·                             │        ·             │ … │ ·           │              ·  │              ·  │
│     426606 │ Software Engineer     │ Full Stack .NET Developer (For Medi… │ Dhaka, Bangladesh    │ … │ NULL        │            NULL │            NULL │
│     994657 │ Data Engineer         │ Knowledge Graph Data Engineer        │ Casalecchio di Reno… │ … │ NULL        │            NULL │            NULL │
│      32572 │ Software Engineer     │ Data Software Engineer               │ Milan, Metropolitan… │ … │ NULL        │            NULL │            NULL │
│       9224 │ Data Engineer         │ Data Engineer                        │ Fes, Morocco         │ … │ NULL        │            NULL │            NULL │
│       4781 │ Data Scientist        │ Data Scientist - QuantumBlack, AI b… │ Madrid, Spain        │ … │ NULL        │            NULL │            NULL │
│    1048741 │ Data Engineer         │ Data Engineer I                      │ Sri Lanka            │ … │ NULL        │            NULL │            NULL │
│       5915 │ Senior Data Scientist │ Senior Data Scientist                │ Anywhere             │ … │ NULL        │            NULL │            NULL │
│     611186 │ Data Engineer         │ Data Engineer                        │ Moscow, Russia       │ … │ NULL        │            NULL │            NULL │
│     135599 │ Software Engineer     │ Principal Software Engineer          │ Nepal                │ … │ NULL        │            NULL │            NULL │
│       5236 │ Data Analyst          │ Data Analyst                         │ Prague, Czechia      │ … │ NULL        │            NULL │            NULL │
│    1276829 │ Data Analyst          │ Data Analyst/ Compliance Analytics … │ Prague, Czechia      │ … │ NULL        │            NULL │            NULL │
│    1620514 │ Data Analyst          │ Data Analyst                         │ Olomouc, Czechia     │ … │ NULL        │            NULL │            NULL │
│    1072204 │ Data Engineer         │ Systems Assurance and Data Analytic… │ Dar es Salaam, Tanz… │ … │ NULL        │            NULL │            NULL │
│       5018 │ Senior Data Scientist │ Senior Data Scientist                │ Luxembourg           │ … │ NULL        │            NULL │            NULL │
│     543452 │ Data Scientist        │ Data Science Manager                 │ Luxembourg           │ … │ NULL        │            NULL │            NULL │
│     408389 │ Data Scientist        │ Tutor-Reviewer For Data Science Pro… │ San Salvador, El Sa… │ … │ NULL        │            NULL │            NULL │
│      93285 │ Data Engineer         │ DATA ENGINEER                        │ Abidjan, Côte d’Ivo… │ … │ NULL        │            NULL │            NULL │
│     819329 │ Data Analyst          │ Data Analyst - Moldova               │ Anywhere             │ … │ NULL        │            NULL │            NULL │
│      55308 │ Data Analyst          │ Junior Data Analyst / Developer, Na… │ Internatsionalnaya,… │ … │ NULL        │            NULL │            NULL │
│      34108 │ Data Scientist        │ Principal Data Scientist- Entity/ID… │ Anywhere             │ … │ NULL        │            NULL │            NULL │
└────────────┴───────────────────────┴──────────────────────────────────────┴──────────────────────┴───┴─────────────┴─────────────────┴─────────────────┘
  1.62 million rows (40 shown, 1615930 total)                            use .last to show entire result                            14 columns (7 shown)

CREATE TEMP TABLE jobs_2024 AS 
SELECT * EXCLUDE (job_id, job_posted_date)
FROM job_postings_fact
WHERE EXTRACT(YEAR FROM job_posted_date) = 2024;

SELECT * FROM jobs_2024;

(TERMINAL)

┌────────────┬────────────────────────┬──────────────────────┬─────────────────────┬───┬───────────────┬─────────────┬─────────────────┬─────────────────┐
│ company_id │    job_title_short     │      job_title       │    job_location     │ … │  job_country  │ salary_rate │ salary_year_avg │ salary_hour_avg │
│   int32    │        varchar         │       varchar        │       varchar       │ … │    varchar    │   varchar   │     double      │     double      │
├────────────┼────────────────────────┼──────────────────────┼─────────────────────┼───┼───────────────┼─────────────┼─────────────────┼─────────────────┤
│      10437 │ Data Analyst           │ Summer Internship -… │ Marlborough, MA     │ … │ United States │ NULL        │            NULL │            NULL │
│      10437 │ Data Analyst           │ Summer Internship -… │ Marlborough, MA     │ … │ United States │ NULL        │            NULL │            NULL │
│      10582 │ Data Analyst           │ Staff Data Analyst … │ Fremont, CA         │ … │ United States │ NULL        │            NULL │            NULL │
│      10582 │ Data Analyst           │ Staff Data Analyst … │ Fremont, CA         │ … │ United States │ NULL        │            NULL │            NULL │
│     542643 │ Data Analyst           │ Junior Data Analyst… │ Waco, TX            │ … │ United States │ NULL        │            NULL │            NULL │
│     542643 │ Data Analyst           │ Junior Data Analyst… │ Waco, TX            │ … │ United States │ NULL        │            NULL │            NULL │
│      10582 │ Data Analyst           │ Data Analyst/Engine… │ Austin, TX          │ … │ United States │ NULL        │            NULL │            NULL │
│      10582 │ Data Analyst           │ Data Analyst/Engine… │ Austin, TX          │ … │ United States │ NULL        │            NULL │            NULL │
│      12414 │ Data Scientist         │ It analyst           │ Tampa, FL           │ … │ United States │ NULL        │            NULL │            NULL │
│      12414 │ Data Scientist         │ It analyst           │ Tampa, FL           │ … │ United States │ NULL        │            NULL │            NULL │
│      15281 │ Senior Data Scientist  │ Senior Data Scienti… │ Anywhere            │ … │ United States │ NULL        │            NULL │            NULL │
│      15281 │ Senior Data Scientist  │ Senior Data Scienti… │ Anywhere            │ … │ United States │ NULL        │            NULL │            NULL │
│      10582 │ Data Scientist         │ Data Scientist       │ Fremont, CA         │ … │ United States │ NULL        │            NULL │            NULL │
│      12661 │ Machine Learning Engi… │ Machine Learning Sc… │ San Ramon, CA       │ … │ United States │ NULL        │            NULL │            NULL │
│      12661 │ Machine Learning Engi… │ Associate Machine L… │ Menlo Park, CA      │ … │ United States │ NULL        │            NULL │            NULL │
│      12661 │ Machine Learning Engi… │ Associate Machine L… │ Menlo Park, CA      │ … │ United States │ NULL        │            NULL │            NULL │
│      12661 │ Machine Learning Engi… │ Machine Learning Sc… │ San Ramon, CA       │ … │ United States │ NULL        │            NULL │            NULL │
│     166400 │ Senior Data Analyst    │ Senior Data Analyst  │ United States       │ … │ United States │ NULL        │            NULL │            NULL │
│     166400 │ Senior Data Analyst    │ Senior Data Analyst  │ United States       │ … │ United States │ NULL        │            NULL │            NULL │
│      12414 │ Data Scientist         │ Director data scien… │ Norcross, GA        │ … │ United States │ NULL        │            NULL │            NULL │
│        ·   │      ·                 │          ·           │      ·              │ … │ ·             │  ·          │              ·  │              ·  │
│        ·   │      ·                 │          ·           │      ·              │ … │ ·             │  ·          │              ·  │              ·  │
│        ·   │      ·                 │          ·           │      ·              │ … │ ·             │  ·          │              ·  │              ·  │
│    1248180 │ Data Analyst           │ Abnormal data analy… │ Kitwe, Zambia       │ … │ Zambia        │ month       │            NULL │            NULL │
│    1248180 │ Data Analyst           │ Abnormal data analy… │ Kitwe, Zambia       │ … │ Zambia        │ NULL        │            NULL │            NULL │
│    1275890 │ Data Scientist         │ مطلوب Data Scientis… │ Casablanca, Morocco │ … │ Morocco       │ a           │            NULL │            NULL │
│    1275890 │ Data Scientist         │ مطلوب Data Scientis… │ Casablanca, Morocco │ … │ Morocco       │ NULL        │            NULL │            NULL │
│      26915 │ Senior Data Scientist  │ Senior Data Scienti… │ Dublin, Ireland     │ … │ Ireland       │ NULL        │            NULL │            NULL │
│     701395 │ Data Analyst           │ Commercial data ana… │ Puerto Rico         │ … │ Puerto Rico   │ NULL        │            NULL │            NULL │
│      61923 │ Data Engineer          │ Data engineer finan… │ Puerto Rico         │ … │ Puerto Rico   │ NULL        │            NULL │            NULL │
│      61923 │ Data Engineer          │ Data engineer finan… │ Puerto Rico         │ … │ Puerto Rico   │ NULL        │            NULL │            NULL │
│     587365 │ Data Engineer          │ Database Engineer o… │ Lagos, Nigeria      │ … │ Nigeria       │ NULL        │            NULL │            NULL │
│     587365 │ Data Engineer          │ Database Engineer o… │ Lagos, Nigeria      │ … │ Nigeria       │ NULL        │            NULL │            NULL │
│    1275898 │ Data Scientist         │ Data Scientist للعم… │ Ar-Rayyan, Qatar    │ … │ Qatar         │ NULL        │            NULL │            NULL │
│    1275898 │ Data Scientist         │ Data Scientist للعم… │ Ar-Rayyan, Qatar    │ … │ Qatar         │ a           │            NULL │            NULL │
│      61544 │ Data Scientist         │ ניהול ייצור ותעשייה… │ Israel              │ … │ Israel        │ NULL        │            NULL │            NULL │
│      61544 │ Data Scientist         │ ניהול ייצור ותעשייה… │ Israel              │ … │ Israel        │ NULL        │            NULL │            NULL │
│    1114220 │ Data Analyst           │ Business Data Analy… │ Columbia, SC        │ … │ United States │ NULL        │            NULL │            NULL │
│    1114220 │ Data Analyst           │ Business Data Analy… │ Columbia, SC        │ … │ United States │ NULL        │            NULL │            NULL │
│      45358 │ Data Engineer          │ Machine Learning Op… │ Valley Falls, SC    │ … │ United States │ NULL        │            NULL │            NULL │
│     518831 │ Machine Learning Engi… │ Vice President, Art… │ Bellflower, CA      │ … │ United States │ NULL        │            NULL │            NULL │
│     518831 │ Machine Learning Engi… │ Vice President, Art… │ Bellflower, CA      │ … │ United States │ NULL        │            NULL │            NULL │
│      45358 │ Data Engineer          │ Machine Learning Op… │ Cumberland, IN      │ … │ United States │ NULL        │            NULL │            NULL │
└────────────┴────────────────────────┴──────────────────────┴─────────────────────┴───┴───────────────┴─────────────┴─────────────────┴─────────────────┘
  483959 rows (40 shown)                                      use .last to show entire result                                       14 columns (8 shown)

SELECT COUNT(*) FROM jobs_2023
UNION
SELECT COUNT(*) FROM jobs_2024;

(TERMINAL)

┌──────────────┐
│ count_star() │
│    int64     │
├──────────────┤
│       483959 │
│      1615930 │
└──────────────┘

SELECT * FROM jobs_2023
UNION
SELECT * FROM jobs_2024;

(TERMINAL)

┌────────────┬───────────────────────┬───────────────────────────────────┬──────────────────────┬───┬─────────────┬─────────────────┬────────────────────┐
│ company_id │    job_title_short    │             job_title             │     job_location     │ … │ salary_rate │ salary_year_avg │  salary_hour_avg   │
│   int32    │        varchar        │              varchar              │       varchar        │ … │   varchar   │     double      │       double       │
├────────────┼───────────────────────┼───────────────────────────────────┼──────────────────────┼───┼─────────────┼─────────────────┼────────────────────┤
│       6069 │ Data Analyst          │ Market Data Analyst               │ New York, NY         │ … │ hour        │            NULL │               57.5 │
│      10350 │ Cloud Engineer        │ Server Engineer                   │ Anywhere             │ … │ year        │        140000.0 │               NULL │
│      16387 │ Data Scientist        │ Data Scientist                    │ New York, NY         │ … │ year        │        150000.0 │               NULL │
│    1532024 │ Data Analyst          │ Data Analyst II                   │ Indianapolis, IN     │ … │ year        │         75000.0 │               NULL │
│      12604 │ Data Scientist        │ Data Scientist I                  │ Gainesville, FL      │ … │ year        │         61000.0 │               NULL │
│     252288 │ Data Engineer         │ Sr. Data Engineer                 │ Oakland, CA          │ … │ hour        │            NULL │               65.0 │
│       9034 │ Data Engineer         │ Data Engineer                     │ San Francisco, CA    │ … │ year        │        148000.0 │               NULL │
│     182207 │ Data Analyst          │ Customer Data Analyst 1 - Pricin… │ Raritan, NJ          │ … │ hour        │            NULL │ 27.979999542236328 │
│      10350 │ Data Analyst          │ Data Analyst                      │ Charlotte, NC        │ … │ year        │         92500.0 │               NULL │
│      37515 │ Data Analyst          │ Performance Management & Data An… │ New York, NY         │ … │ year        │         99223.5 │               NULL │
│       6074 │ Data Scientist        │ Data Scientist, Lead              │ Norfolk, VA          │ … │ hour        │            NULL │ 38.630001068115234 │
│     396914 │ Data Engineer         │ Blockchain Data Engineer          │ NULL                 │ … │ year        │        162500.0 │               NULL │
│      24679 │ Senior Data Analyst   │ Senior Data Analyst - Manufactur… │ NORTH PENN, PA       │ … │ year        │        100000.0 │               NULL │
│      36059 │ Data Scientist        │ Supply Chain Data Scientist       │ Spring, TX           │ … │ year        │        149925.0 │               NULL │
│     233510 │ Data Analyst          │ Data analyst ii                   │ Rancho Cucamonga, CA │ … │ hour        │            NULL │               51.0 │
│      31183 │ Data Scientist        │ Data Scientist 3                  │ Columbia, MD         │ … │ hour        │            NULL │  44.73500061035156 │
│      13501 │ Data Analyst          │ Data Analyst Intern - Product De… │ Middletown, PA       │ … │ hour        │            NULL │ 30.040000915527344 │
│     735306 │ Data Analyst          │ HR Data Analsyst                  │ Manchester, United … │ … │ year        │            NULL │               NULL │
│    1231165 │ Data Analyst          │ IT Data Analyst Internship 2025   │ Modesto, CA          │ … │ hour        │            NULL │               26.0 │
│       4695 │ Software Engineer     │ Testing-ETL-Senior                │ India                │ … │ year        │         48000.0 │               NULL │
│         ·  │      ·                │         ·                         │   ·                  │ … │ ·           │              ·  │                 ·  │
│         ·  │      ·                │         ·                         │   ·                  │ … │ ·           │              ·  │                 ·  │
│         ·  │      ·                │         ·                         │   ·                  │ … │ ·           │              ·  │                 ·  │
│     248881 │ Data Analyst          │ System Data Analyst - Full Time   │ Anywhere             │ … │ hour        │            NULL │              130.0 │
│     834481 │ Data Engineer         │ Sr. Data Engineer I               │ Anywhere             │ … │ year        │        147500.0 │               NULL │
│     962244 │ Data Analyst          │ Data Analyst                      │ Anywhere             │ … │ hour        │            NULL │               35.0 │
│      13226 │ Software Engineer     │ Software Engineer - New Grad (20… │ Anywhere             │ … │ year        │        190000.0 │               NULL │
│     396402 │ Data Analyst          │ Data Analyst                      │ Boston, MA           │ … │ year        │         95000.0 │               NULL │
│     151903 │ Data Engineer         │ Data Engineer (Business Intellig… │ Anywhere             │ … │ hour        │            NULL │               65.0 │
│      22193 │ Data Analyst          │ Data Analyst                      │ Athens, Greece       │ … │ year        │        100500.0 │               NULL │
│       5776 │ Senior Data Scientist │ (USA) Senior Manager I, Data Sci… │ Sunnyvale, CA        │ … │ year        │        171000.0 │               NULL │
│       6150 │ Senior Data Scientist │ Senior Data Scientist, Totogi (R… │ Anywhere             │ … │ hour        │            NULL │              200.0 │
│       4695 │ Data Engineer         │ EY - GDS Consulting - D&A - Azur… │ India                │ … │ year        │         64800.0 │               NULL │
│       4641 │ Data Scientist        │ Data scientist remote             │ Anywhere             │ … │ year        │        180000.0 │               NULL │
│      21848 │ Data Analyst          │ Data Analyst                      │ Lake Forest, CA      │ … │ year        │        100000.0 │               NULL │
│       4830 │ Data Analyst          │ Principal Data Analyst            │ Naperville, IL       │ … │ year        │        125000.0 │               NULL │
│     629941 │ Data Analyst          │ Data/Reporting Analyst - Full-ti… │ Anywhere             │ … │ hour        │            NULL │             16.375 │
│      37320 │ Data Analyst          │ Market Research Data Analyst      │ Anywhere             │ … │ hour        │            NULL │               31.5 │
│      14981 │ Data Scientist        │ Data Scientist Digital Effective… │ Austell, GA          │ … │ year        │        105800.0 │               NULL │
│       8637 │ Data Engineer         │ Help with Data Engineering work   │ Anywhere             │ … │ hour        │            NULL │               10.0 │
│      73887 │ Data Analyst          │ Medicaid and Pharmaceutical Data… │ Marlborough, MA      │ … │ hour        │            NULL │               52.0 │
│       5776 │ Data Scientist        │ Staff, Data Scientist | Inventor… │ San Jose, CA         │ … │ year        │        214500.0 │               NULL │
│    1300870 │ Data Analyst          │ Market Data Analyst               │ Longwood, FL         │ … │ year        │         65000.0 │               NULL │
└────────────┴───────────────────────┴───────────────────────────────────┴──────────────────────┴───┴─────────────┴─────────────────┴────────────────────┘
  1.31 million rows (40 shown, 1311413 total)                            use .last to show entire result                            14 columns (7 shown)

SELECT 
    'jobs_2023' AS table_name,
    COUNT(*) 
FROM jobs_2023
UNION
SELECT 
    'jobs_2024' AS table_name,
    COUNT(*) 
FROM jobs_2024;

(TERMINAL)

┌────────────┬──────────────┐
│ table_name │ count_star() │
│  varchar   │    int64     │
├────────────┼──────────────┤
│ jobs_2023  │      1615930 │
│ jobs_2024  │       483959 │
└────────────┴──────────────┘

SELECT * FROM jobs_2023
UNION ALL
SELECT * FROM jobs_2024;

(TERMINAL)

┌────────────┬────────────────────────┬──────────────────────┬─────────────────────┬───┬───────────────┬─────────────┬─────────────────┬─────────────────┐
│ company_id │    job_title_short     │      job_title       │    job_location     │ … │  job_country  │ salary_rate │ salary_year_avg │ salary_hour_avg │
│   int32    │        varchar         │       varchar        │       varchar       │ … │    varchar    │   varchar   │     double      │     double      │
├────────────┼────────────────────────┼──────────────────────┼─────────────────────┼───┼───────────────┼─────────────┼─────────────────┼─────────────────┤
│       4593 │ Data Analyst           │ Data Analyst         │ New York, NY        │ … │ United States │ NULL        │            NULL │            NULL │
│       4594 │ Data Analyst           │ Data Analyst         │ Washington, DC      │ … │ United States │ NULL        │            NULL │            NULL │
│       4595 │ Data Analyst           │ Data Analyst         │ Fairfax, VA         │ … │ United States │ NULL        │            NULL │            NULL │
│       4596 │ Senior Data Analyst    │ Senior Data Analyst… │ Worcester, MA       │ … │ United States │ NULL        │            NULL │            NULL │
│       4597 │ Data Analyst           │ Data Analyst         │ Sunnyvale, CA       │ … │ United States │ NULL        │            NULL │            NULL │
│       4598 │ Data Analyst           │ Jr. Data Analyst     │ Torrance, CA        │ … │ United States │ NULL        │            NULL │            NULL │
│       4599 │ Data Analyst           │ Data Analyst         │ San Francisco, CA   │ … │ United States │ NULL        │            NULL │            NULL │
│       4600 │ Data Analyst           │ Loyalty Data Analys… │ Pleasanton, CA      │ … │ United States │ NULL        │            NULL │            NULL │
│       4601 │ Senior Data Analyst    │ Senior data analyst  │ Rosemead, CA        │ … │ United States │ NULL        │            NULL │            NULL │
│       4602 │ Business Analyst       │ Business Analyst - … │ Thousand Oaks, CA   │ … │ United States │ NULL        │            NULL │            NULL │
│       4603 │ Data Analyst           │ Technical Data Anal… │ Vandenberg AFB, CA  │ … │ United States │ NULL        │            NULL │            NULL │
│       4604 │ Data Analyst           │ Neuroscience Resear… │ Stanford, CA        │ … │ United States │ NULL        │            NULL │            NULL │
│       4605 │ Data Analyst           │ Data Analyst         │ Irvine, CA          │ … │ United States │ NULL        │            NULL │            NULL │
│       4606 │ Data Analyst           │ BI Data Analyst      │ San Jose, CA        │ … │ United States │ NULL        │            NULL │            NULL │
│       4607 │ Data Analyst           │ EDI Data Analyst     │ Fullerton, CA       │ … │ United States │ NULL        │            NULL │            NULL │
│       4608 │ Data Analyst           │ Data Analyst for Me… │ Pasadena, CA        │ … │ United States │ NULL        │            NULL │            NULL │
│       4609 │ Data Analyst           │ BI Data Analyst      │ Santa Clara, CA     │ … │ United States │ NULL        │            NULL │            NULL │
│       4610 │ Data Analyst           │ Data Analyst, Partn… │ San Francisco, CA   │ … │ United States │ hour        │            NULL │            20.0 │
│       4611 │ Data Analyst           │ Guidewire Policy Da… │ Sunnyvale, CA       │ … │ United States │ NULL        │            NULL │            NULL │
│       4612 │ Data Analyst           │ Sr. Data Analyst     │ Los Angeles, CA     │ … │ United States │ NULL        │            NULL │            NULL │
│         ·  │      ·                 │        ·             │       ·             │ … │ ·             │  ·          │              ·  │              ·  │
│         ·  │      ·                 │        ·             │       ·             │ … │ ·             │  ·          │              ·  │              ·  │
│         ·  │      ·                 │        ·             │       ·             │ … │ ·             │  ·          │              ·  │              ·  │
│    1248180 │ Data Analyst           │ Abnormal data analy… │ Kitwe, Zambia       │ … │ Zambia        │ month       │            NULL │            NULL │
│    1248180 │ Data Analyst           │ Abnormal data analy… │ Kitwe, Zambia       │ … │ Zambia        │ NULL        │            NULL │            NULL │
│    1275890 │ Data Scientist         │ مطلوب Data Scientis… │ Casablanca, Morocco │ … │ Morocco       │ a           │            NULL │            NULL │
│    1275890 │ Data Scientist         │ مطلوب Data Scientis… │ Casablanca, Morocco │ … │ Morocco       │ NULL        │            NULL │            NULL │
│      26915 │ Senior Data Scientist  │ Senior Data Scienti… │ Dublin, Ireland     │ … │ Ireland       │ NULL        │            NULL │            NULL │
│     701395 │ Data Analyst           │ Commercial data ana… │ Puerto Rico         │ … │ Puerto Rico   │ NULL        │            NULL │            NULL │
│      61923 │ Data Engineer          │ Data engineer finan… │ Puerto Rico         │ … │ Puerto Rico   │ NULL        │            NULL │            NULL │
│      61923 │ Data Engineer          │ Data engineer finan… │ Puerto Rico         │ … │ Puerto Rico   │ NULL        │            NULL │            NULL │
│     587365 │ Data Engineer          │ Database Engineer o… │ Lagos, Nigeria      │ … │ Nigeria       │ NULL        │            NULL │            NULL │
│     587365 │ Data Engineer          │ Database Engineer o… │ Lagos, Nigeria      │ … │ Nigeria       │ NULL        │            NULL │            NULL │
│    1275898 │ Data Scientist         │ Data Scientist للعم… │ Ar-Rayyan, Qatar    │ … │ Qatar         │ NULL        │            NULL │            NULL │
│    1275898 │ Data Scientist         │ Data Scientist للعم… │ Ar-Rayyan, Qatar    │ … │ Qatar         │ a           │            NULL │            NULL │
│      61544 │ Data Scientist         │ ניהול ייצור ותעשייה… │ Israel              │ … │ Israel        │ NULL        │            NULL │            NULL │
│      61544 │ Data Scientist         │ ניהול ייצור ותעשייה… │ Israel              │ … │ Israel        │ NULL        │            NULL │            NULL │
│    1114220 │ Data Analyst           │ Business Data Analy… │ Columbia, SC        │ … │ United States │ NULL        │            NULL │            NULL │
│    1114220 │ Data Analyst           │ Business Data Analy… │ Columbia, SC        │ … │ United States │ NULL        │            NULL │            NULL │
│      45358 │ Data Engineer          │ Machine Learning Op… │ Valley Falls, SC    │ … │ United States │ NULL        │            NULL │            NULL │
│     518831 │ Machine Learning Engi… │ Vice President, Art… │ Bellflower, CA      │ … │ United States │ NULL        │            NULL │            NULL │
│     518831 │ Machine Learning Engi… │ Vice President, Art… │ Bellflower, CA      │ … │ United States │ NULL        │            NULL │            NULL │
│      45358 │ Data Engineer          │ Machine Learning Op… │ Cumberland, IN      │ … │ United States │ NULL        │            NULL │            NULL │
└────────────┴────────────────────────┴──────────────────────┴─────────────────────┴───┴───────────────┴─────────────┴─────────────────┴─────────────────┘
  2.10 million rows (40 shown, 2099889 total)                            use .last to show entire result                            14 columns (8 shown)

SELECT * FROM jobs_2023
EXCEPT
SELECT * FROM jobs_2024;

(TERMINAL)

┌────────────┬───────────────────────┬───────────────────────────────────┬──────────────────────┬───┬─────────────┬─────────────────┬────────────────────┐
│ company_id │    job_title_short    │             job_title             │     job_location     │ … │ salary_rate │ salary_year_avg │  salary_hour_avg   │
│   int32    │        varchar        │              varchar              │       varchar        │ … │   varchar   │     double      │       double       │
├────────────┼───────────────────────┼───────────────────────────────────┼──────────────────────┼───┼─────────────┼─────────────────┼────────────────────┤
│      40529 │ Data Engineer         │ Sr Data Engineer                  │ Alpharetta, GA       │ … │ hour        │            NULL │               75.0 │
│      28548 │ Data Analyst          │ Sr. Data Analyst                  │ Burbank, CA          │ … │ year        │        130000.0 │               NULL │
│      43596 │ Data Engineer         │ Principal Data/App Engineer (Tal… │ Anywhere             │ … │ year        │        157000.0 │               NULL │
│       8626 │ Data Engineer         │ Data Engineer(Telecom Wireless D… │ Richardson, TX       │ … │ hour        │            NULL │               67.5 │
│      12433 │ Senior Data Engineer  │ Senior Data Architect             │ San Diego, CA        │ … │ year        │        150374.0 │               NULL │
│       8637 │ Data Scientist        │ Data Scientist with Clustering E… │ Anywhere             │ … │ hour        │            NULL │              175.0 │
│      83654 │ Data Analyst          │ Research Assistant - Data Analyst │ Boston, MA           │ … │ year        │         65037.5 │               NULL │
│     133563 │ Data Analyst          │ Marketing Analyst, Data Analytics │ California           │ … │ hour        │            NULL │ 38.185001373291016 │
│     448768 │ Data Engineer         │ Cloud Data Engineer - Flink/Pyth… │ Anywhere             │ … │ year        │        117500.0 │               NULL │
│      12707 │ Data Analyst          │ Data Protection / Governance Ana… │ Irving, TX           │ … │ hour        │            NULL │               65.0 │
│     231572 │ Data Analyst          │ Information and Data Analyst - N… │ Anywhere             │ … │ hour        │            NULL │  24.01499938964844 │
│       6069 │ Data Scientist        │ Data Scientist                    │ Battle Creek, MI     │ … │ hour        │            NULL │               75.0 │
│     101289 │ Data Analyst          │ Data Analyst                      │ Worcester, MA        │ … │ year        │         87051.5 │               NULL │
│      12537 │ Data Analyst          │ Data/Portfolio Analyst            │ Washington, DC       │ … │ hour        │            NULL │               30.0 │
│      34031 │ Data Scientist        │ Data Scientist                    │ Los Angeles, CA      │ … │ hour        │            NULL │               55.0 │
│      19907 │ Data Engineer         │ Data Analytics Engineer - Financ… │ Greenwich, CT        │ … │ year        │        100000.0 │               NULL │
│    1287205 │ Software Engineer     │ Software Data Science & Analytic… │ Wauwatosa, WI        │ … │ year        │        118750.0 │               NULL │
│      10350 │ Data Scientist        │ Data Scientist                    │ Anywhere             │ … │ year        │        149500.0 │               NULL │
│       8041 │ Data Analyst          │ Data Analyst                      │ Anywhere             │ … │ hour        │            NULL │               62.5 │
│      20123 │ Senior Data Scientist │ Senior Data Scientist. Job in Un… │ United States        │ … │ year        │        173125.0 │               NULL │
│        ·   │      ·                │              ·                    │       ·              │ … │ ·           │              ·  │                 ·  │
│        ·   │      ·                │              ·                    │       ·              │ … │ ·           │              ·  │                 ·  │
│        ·   │      ·                │              ·                    │       ·              │ … │ ·           │              ·  │                 ·  │
│     398451 │ Data Analyst          │ Analytics Engineering Intern      │ Berlin, Germany      │ … │ NULL        │            NULL │               NULL │
│      34741 │ Data Analyst          │ HR Data Analytics Intern          │ Sesto Fiorentino, M… │ … │ NULL        │            NULL │               NULL │
│     369976 │ Data Engineer         │ SQL Data Engineer                 │ Jacksonville, FL     │ … │ NULL        │            NULL │               NULL │
│    1364590 │ Data Scientist        │ Internship (F/m/d) - Applied Dat… │ Mannheim, Germany    │ … │ NULL        │            NULL │               NULL │
│     219354 │ Senior Data Analyst   │ Senior Data Analytics Leader      │ Abu Dhabi - United … │ … │ NULL        │            NULL │               NULL │
│     467352 │ Data Engineer         │ Data Engineer Jobs                │ Leawood, KS          │ … │ NULL        │            NULL │               NULL │
│      18906 │ Data Analyst          │ Data Analyst (m/f) (réf. E000338… │ Bastogne, Belgium    │ … │ NULL        │            NULL │               NULL │
│    1364673 │ Data Scientist        │ Geospatial Data Scientist for CE… │ Geneva, Switzerland  │ … │ NULL        │            NULL │               NULL │
│      43937 │ Senior Data Analyst   │ Senior Data Reporting Specialist  │ Wexford, Ireland     │ … │ NULL        │            NULL │               NULL │
│     331147 │ Senior Data Analyst   │ Senior Data Analyst for Mission … │ Chantilly, VA        │ … │ NULL        │            NULL │               NULL │
│      31284 │ Senior Data Engineer  │ Senior Data Engineer - Databrick… │ Virginia             │ … │ NULL        │            NULL │               NULL │
│     221265 │ Data Analyst          │ RTA Scheduling and Data Analytic… │ Cebu City, Cebu, Ph… │ … │ NULL        │            NULL │               NULL │
│      90933 │ Business Analyst      │ Business Insights Analyst         │ Taguig, Metro Manil… │ … │ NULL        │            NULL │               NULL │
│    1365101 │ Software Engineer     │ Python and SQL Developer Position │ Brazil               │ … │ NULL        │            NULL │               NULL │
│      54019 │ Data Engineer         │ Cloud Data Architect              │ Rio de Janeiro, Sta… │ … │ NULL        │            NULL │               NULL │
│       5724 │ Data Scientist        │ Data Scientist, People Experience │ Washington, DC       │ … │ NULL        │            NULL │               NULL │
│      42165 │ Data Engineer         │ Shopgrok | Retail Analytics Data… │ Greater London, Uni… │ … │ NULL        │            NULL │               NULL │
│    1365234 │ Data Engineer         │ Data Engineering Specialist       │ West Bromwich, Unit… │ … │ NULL        │            NULL │               NULL │
│      36758 │ Data Analyst          │ VCCS - Data Analyst 4 - PART TIM… │ Wray, GA             │ … │ NULL        │            NULL │               NULL │
│      92979 │ Data Analyst          │ Earth Observation Policy Analyst  │ Italy                │ … │ NULL        │            NULL │               NULL │
└────────────┴───────────────────────┴───────────────────────────────────┴──────────────────────┴───┴─────────────┴─────────────────┴────────────────────┘
  939629 rows (40 shown)                                      use .last to show entire result                                       14 columns (7 shown)

SELECT * FROM jobs_2023
EXCEPT ALL
SELECT * FROM jobs_2024;

(TERMINAL)

┌────────────┬──────────────────────┬──────────────────────┬──────────────────────┬───┬────────────────┬─────────────┬─────────────────┬─────────────────┐
│ company_id │   job_title_short    │      job_title       │     job_location     │ … │  job_country   │ salary_rate │ salary_year_avg │ salary_hour_avg │
│   int32    │       varchar        │       varchar        │       varchar        │ … │    varchar     │   varchar   │     double      │     double      │
├────────────┼──────────────────────┼──────────────────────┼──────────────────────┼───┼────────────────┼─────────────┼─────────────────┼─────────────────┤
│     106653 │ Data Engineer        │ Lead data engineer   │ Bengaluru, Karnatak… │ … │ India          │ NULL        │            NULL │            NULL │
│     106658 │ Data Scientist       │ Python data science  │ Madurai, Tamil Nadu… │ … │ India          │ NULL        │            NULL │            NULL │
│     106662 │ Data Analyst         │ Assistant Data Anal… │ Haute-Garonne, Fran… │ … │ France         │ NULL        │            NULL │            NULL │
│     106662 │ Data Analyst         │ Data Analyst - H/F   │ Toulouse, France     │ … │ France         │ NULL        │            NULL │            NULL │
│     106668 │ Business Analyst     │ STAGIAIRE BUSINESS … │ Paris, France        │ … │ France         │ NULL        │            NULL │            NULL │
│     106771 │ Data Scientist       │ Data Scientist       │ Denver, CO           │ … │ United States  │ year        │        120000.0 │            NULL │
│     106778 │ Data Engineer        │ Data Engineer        │ Nantes, France       │ … │ France         │ NULL        │            NULL │            NULL │
│     106795 │ Senior Data Engineer │ (senior) Data Engin… │ Munich, Germany      │ … │ Germany        │ NULL        │            NULL │            NULL │
│     106812 │ Business Analyst     │ Business Intelligen… │ Izegem, Belgium      │ … │ Belgium        │ NULL        │            NULL │            NULL │
│     106867 │ Data Engineer        │ Data Engineer        │ Aarhus, Denmark      │ … │ Denmark        │ NULL        │            NULL │            NULL │
│     106867 │ Data Engineer        │ Data Engineer        │ Amsterdam, Netherla… │ … │ Netherlands    │ NULL        │            NULL │            NULL │
│     106876 │ Data Scientist       │ Data scientist_mlops │ Italy                │ … │ Italy          │ NULL        │            NULL │            NULL │
│     106876 │ Data Scientist       │ Data scientist_mlops │ Italy                │ … │ Italy          │ NULL        │            NULL │            NULL │
│     106939 │ Data Analyst         │ Data Analyst         │ Hull, UK             │ … │ United Kingdom │ NULL        │            NULL │            NULL │
│     106956 │ Data Engineer        │ Apprentice Data Eng… │ Tewkesbury, United … │ … │ United Kingdom │ NULL        │            NULL │            NULL │
│     106956 │ Data Engineer        │ Data Science Engine… │ Woking, UK           │ … │ United Kingdom │ NULL        │            NULL │            NULL │
│     107030 │ Data Engineer        │ Data Engineering Su… │ Porto, Portugal      │ … │ Portugal       │ NULL        │            NULL │            NULL │
│     107056 │ Machine Learning En… │ Machine Learning En… │ Singapore            │ … │ Singapore      │ NULL        │            NULL │            NULL │
│     107056 │ Senior Data Scienti… │ Senior Data Scienti… │ Singapore            │ … │ Singapore      │ NULL        │            NULL │            NULL │
│     107056 │ Software Engineer    │ Software Engineer (… │ Singapore            │ … │ Singapore      │ NULL        │            NULL │            NULL │
│        ·   │      ·               │      ·               │     ·                │ … │ ·              │  ·          │              ·  │              ·  │
│        ·   │      ·               │      ·               │     ·                │ … │ ·              │  ·          │              ·  │              ·  │
│        ·   │      ·               │      ·               │     ·                │ … │ ·              │  ·          │              ·  │              ·  │
│     124434 │ Data Analyst         │ Data Analyst         │ Nantes, France       │ … │ France         │ NULL        │            NULL │            NULL │
│     124456 │ Data Engineer        │ Data Engineer        │ Canada               │ … │ Canada         │ NULL        │            NULL │            NULL │
│     124456 │ Data Scientist       │ Data Science Expert… │ Chatsworth, CA       │ … │ United States  │ NULL        │            NULL │            NULL │
│     124456 │ Machine Learning En… │ Deep Learning Scien… │ Chatsworth, CA       │ … │ United States  │ NULL        │            NULL │            NULL │
│     124460 │ Business Analyst     │ Bi Analyst           │ South Africa         │ … │ South Africa   │ NULL        │            NULL │            NULL │
│     124598 │ Data Scientist       │ Data Scientist       │ Anywhere             │ … │ United States  │ year        │        183310.0 │            NULL │
│     124598 │ Data Scientist       │ Data Scientist       │ Anywhere             │ … │ United States  │ year        │        183310.0 │            NULL │
│     124657 │ Business Analyst     │ Procurement Analyst  │ Charlotte, NC        │ … │ United States  │ NULL        │            NULL │            NULL │
│     124663 │ Data Analyst         │ Data Analyst (f|m|d… │ Zürich, Switzerland  │ … │ Switzerland    │ NULL        │            NULL │            NULL │
│     124663 │ Data Engineer        │ SEO Data Engineer @… │ Serbia               │ … │ Serbia         │ NULL        │            NULL │            NULL │
│     124707 │ Data Engineer        │ Data Engineer        │ Amsterdam, Netherla… │ … │ Netherlands    │ NULL        │            NULL │            NULL │
│     124740 │ Data Analyst         │ Senior Privacy Anal… │ Kilkenny, Ireland    │ … │ Ireland        │ NULL        │            NULL │            NULL │
│     124797 │ Data Analyst         │ Data analyst         │ Rome, Metropolitan … │ … │ Italy          │ NULL        │            NULL │            NULL │
│     124798 │ Data Analyst         │ Data Analyst         │ Italy                │ … │ Italy          │ NULL        │            NULL │            NULL │
│     124812 │ Software Engineer    │ Systems Analyst      │ Kilkenny, Ireland    │ … │ Ireland        │ NULL        │            NULL │            NULL │
│     124866 │ Data Engineer        │ Data Engineer        │ Toronto, ON, Canada  │ … │ Canada         │ NULL        │            NULL │            NULL │
│     124937 │ Data Scientist       │ Clinical Research D… │ Rockville, MD        │ … │ United States  │ NULL        │            NULL │            NULL │
│     124938 │ Data Analyst         │ Data Analyst - Luck… │ India                │ … │ India          │ NULL        │            NULL │            NULL │
│     124938 │ Data Analyst         │ Data Analyst 16 vie… │ Abuja, Nigeria       │ … │ Nigeria        │ NULL        │            NULL │            NULL │
│     124955 │ Senior Data Analyst  │ Senior Data Analyst  │ George Town, Penang… │ … │ Malaysia       │ NULL        │            NULL │            NULL │
└────────────┴──────────────────────┴──────────────────────┴──────────────────────┴───┴────────────────┴─────────────┴─────────────────┴─────────────────┘
  1.13 million rows (40 shown, 1131971 total)                            use .last to show entire result                            14 columns (8 shown)

SELECT * FROM jobs_2023
INTERSECT
SELECT * FROM jobs_2024;

(TERMINAL)

┌────────────┬───────────────────────────┬───────────────────────────────┬──────────────────────┬───┬─────────────┬─────────────────┬────────────────────┐
│ company_id │      job_title_short      │           job_title           │     job_location     │ … │ salary_rate │ salary_year_avg │  salary_hour_avg   │
│   int32    │          varchar          │            varchar            │       varchar        │ … │   varchar   │     double      │       double       │
├────────────┼───────────────────────────┼───────────────────────────────┼──────────────────────┼───┼─────────────┼─────────────────┼────────────────────┤
│       5321 │ Business Analyst          │ Sales Reporting Analyst       │ Lake Forest, CA      │ … │ year        │         97500.0 │               NULL │
│       6383 │ Business Analyst          │ Business Intelligence and An… │ Philippines          │ … │ year        │         64800.0 │               NULL │
│     110481 │ Data Scientist            │ Data Scientist                │ Wallops Island, VA   │ … │ year        │        118922.0 │               NULL │
│     866863 │ Data Scientist            │ Class of 2024: Bertelsmann D… │ New York, NY         │ … │ hour        │            NULL │               80.0 │
│       6804 │ Data Analyst              │ Data Visualisation Expert - … │ Poland               │ … │ year        │         86400.0 │               NULL │
│      18862 │ Data Analyst              │ Analyst - Data Management     │ India                │ … │ year        │         32400.0 │               NULL │
│      16399 │ Data Engineer             │ Data Engineer                 │ Boston, MA           │ … │ hour        │            NULL │               55.0 │
│    1205695 │ Data Analyst              │ Economic Development Data An… │ Montgomery, AL       │ … │ year        │         66650.0 │               NULL │
│     702235 │ Data Analyst              │ Data analyst                  │ Florida City, FL     │ … │ hour        │            NULL │               40.0 │
│     945606 │ Data Engineer             │ Data Engineer with Insurance… │ New York, NY         │ … │ hour        │            NULL │               75.0 │
│      25763 │ Data Analyst              │ Data Analyst Associate        │ Silver Spring, MD    │ … │ year        │         86250.0 │               NULL │
│     715193 │ Data Scientist            │ DATA SCIENTIST/ COMPUTER SCI… │ Petaling Jaya, Sela… │ … │ 800         │            NULL │               NULL │
│     147136 │ Machine Learning Engineer │ Machine Learning Engineer - … │ Santa Cruz de la Si… │ … │ month       │            NULL │               NULL │
│      59933 │ Senior Data Scientist     │ ML Data Scientist (Senior)    │ Belarus              │ … │ a           │            NULL │               NULL │
│      22472 │ Data Engineer             │ Junior Data Engineer          │ North Palm Beach, FL │ … │ hour        │            NULL │               26.0 │
│     247350 │ Data Engineer             │ Data Engineer Lead -FTE Role  │ Austin, TX           │ … │ year        │        105000.0 │               NULL │
│     933587 │ Data Analyst              │ Data Analyst                  │ Vero Beach, FL       │ … │ year        │         52500.0 │               NULL │
│       4830 │ Senior Data Scientist     │ Senior Data Scientist, - AI … │ McLean, VA           │ … │ year        │        153000.0 │               NULL │
│       7013 │ Data Engineer             │ Data Engineer                 │ Coppell, TX          │ … │ hour        │            NULL │ 59.785003662109375 │
│     873351 │ Data Analyst              │ Healthcare Data Analyst Nurse │ Elgin, TX            │ … │ year        │         77000.0 │               NULL │
│        ·   │      ·                    │               ·               │     ·                │ … │ ·           │              ·  │                 ·  │
│        ·   │      ·                    │               ·               │     ·                │ … │ ·           │              ·  │                 ·  │
│        ·   │      ·                    │               ·               │     ·                │ … │ ·           │              ·  │                 ·  │
│    1053215 │ Data Engineer             │ Azure Data Engineer - Consul… │ Bengaluru, Karnatak… │ … │ NULL        │            NULL │               NULL │
│    1112360 │ Data Analyst              │ Business Data Analyst         │ Glasgow, United Kin… │ … │ NULL        │            NULL │               NULL │
│      19079 │ Data Scientist            │ Data Scientist Direct Hire (… │ Columbia, TN         │ … │ NULL        │            NULL │               NULL │
│     124978 │ Data Analyst              │ Data Analyst | Python & R     │ Singapore            │ … │ NULL        │            NULL │               NULL │
│     666295 │ Data Engineer             │ Data Engineer                 │ İstanbul, Türkiye    │ … │ NULL        │            NULL │               NULL │
│      25600 │ Senior Data Engineer      │ Senior Cloud Data Engineer @… │ Anywhere             │ … │ NULL        │            NULL │               NULL │
│      12441 │ Data Engineer             │ Sr. Data Engineer             │ Anywhere             │ … │ NULL        │            NULL │               NULL │
│    1112542 │ Data Analyst              │ Analista De Datos             │ Bogotá, Bogota, Col… │ … │ NULL        │            NULL │               NULL │
│     996277 │ Data Scientist            │ Data Scientist                │ Porto, Portugal      │ … │ NULL        │            NULL │               NULL │
│     162883 │ Data Engineer             │ Data Engineer – Tableau       │ Toronto, ON, Canada  │ … │ NULL        │            NULL │               NULL │
│       6069 │ Data Analyst              │ Data Analyst                  │ Hemel Hempstead, Un… │ … │ NULL        │            NULL │               NULL │
│     951741 │ Software Engineer         │ Senior Automation Engineer    │ Anywhere             │ … │ NULL        │            NULL │               NULL │
│     110921 │ Senior Data Engineer      │ Senior Data Engineer          │ New York, NY         │ … │ NULL        │            NULL │               NULL │
│       5850 │ Data Scientist            │ Data Scientist                │ A Coruña, Spain      │ … │ NULL        │            NULL │               NULL │
│     233290 │ Data Analyst              │ Analyst, Data II              │ Mooresville, IN      │ … │ NULL        │            NULL │               NULL │
│      29600 │ Senior Data Scientist     │ Sr. Data Scientist || Reston… │ Anywhere             │ … │ NULL        │            NULL │               NULL │
│    1113016 │ Data Engineer             │ Junior Data Engineer          │ Anywhere             │ … │ NULL        │            NULL │               NULL │
│    1113071 │ Data Analyst              │ Data Analyst - 3rd Shift      │ Bacolod, Negros Occ… │ … │ NULL        │            NULL │               NULL │
│      26558 │ Data Analyst              │ Data Analyst (Global Remote)  │ Lisbon, Portugal     │ … │ NULL        │            NULL │               NULL │
│     248923 │ Data Analyst              │ Business Data Analyst (M/F/d) │ Porto, Portugal      │ … │ NULL        │            NULL │               NULL │
└────────────┴───────────────────────────┴───────────────────────────────┴──────────────────────┴───┴─────────────┴─────────────────┴────────────────────┘
  371784 rows (40 shown)                                      use .last to show entire result                                       14 columns (7 shown)

SELECT * FROM jobs_2023
INTERSECT ALL
SELECT * FROM jobs_2024;

(INTERSECT)

┌────────────┬───────────────────────────┬──────────────────────────────────┬──────────────────────┬───┬─────────────┬─────────────────┬─────────────────┐
│ company_id │      job_title_short      │            job_title             │     job_location     │ … │ salary_rate │ salary_year_avg │ salary_hour_avg │
│   int32    │          varchar          │             varchar              │       varchar        │ … │   varchar   │     double      │     double      │
├────────────┼───────────────────────────┼──────────────────────────────────┼──────────────────────┼───┼─────────────┼─────────────────┼─────────────────┤
│     589394 │ Business Analyst          │ Business Intelligence (Remote)   │ Philippines          │ … │ NULL        │            NULL │            NULL │
│     589394 │ Business Analyst          │ HR Reports Analyst               │ Batangas, Philippin… │ … │ NULL        │            NULL │            NULL │
│     589632 │ Data Scientist            │ Data Scientist                   │ Canada               │ … │ NULL        │            NULL │            NULL │
│     589754 │ Data Scientist            │ Data Science Manager – ZS Disco… │ Chicago, IL          │ … │ year        │        220000.0 │            NULL │
│     589863 │ Data Engineer             │ Data Engineer @ Stx Next         │ Poland               │ … │ NULL        │            NULL │            NULL │
│     590487 │ Data Engineer             │ Data Cabling Engineer            │ Luton, UK            │ … │ NULL        │            NULL │            NULL │
│     590565 │ Data Engineer             │ Data Engineer | Integrated Inve… │ United Kingdom       │ … │ NULL        │            NULL │            NULL │
│     590632 │ Data Engineer             │ Data Engineer, Asset Management  │ Singapore            │ … │ NULL        │            NULL │            NULL │
│     590767 │ Data Analyst              │ Business Data Analyst (f/m/d)    │ Porto, Portugal      │ … │ NULL        │            NULL │            NULL │
│     590788 │ Data Analyst              │ Data Analyst                     │ Maastricht, Netherl… │ … │ NULL        │            NULL │            NULL │
│     591189 │ Data Analyst              │ Senior Business and Data Analyst │ Anywhere             │ … │ NULL        │            NULL │            NULL │
│     591244 │ Senior Data Engineer      │ Senior Data Engineer             │ United Kingdom       │ … │ NULL        │            NULL │            NULL │
│     591566 │ Data Scientist            │ Director, Data Science - B2B Ma… │ Anywhere             │ … │ NULL        │            NULL │            NULL │
│     591695 │ Data Engineer             │ Data Engineer                    │ Hamburg, Germany     │ … │ NULL        │            NULL │            NULL │
│     591716 │ Data Analyst              │ Data Lead Operations             │ Amsterdam, Netherla… │ … │ NULL        │            NULL │            NULL │
│     591759 │ Senior Data Scientist     │ Senior data scientist remote co… │ Manizales, Caldas, … │ … │ NULL        │            NULL │            NULL │
│     591802 │ Data Scientist            │ Data Scientist (unpaid)          │ Anywhere             │ … │ NULL        │            NULL │            NULL │
│     591866 │ Data Engineer             │ Data Engineer                    │ Vancouver, BC, Cana… │ … │ NULL        │            NULL │            NULL │
│     591883 │ Data Engineer             │ Data Engineer                    │ Italy                │ … │ NULL        │            NULL │            NULL │
│     591883 │ Data Engineer             │ Data Engineer - Data Integration │ West Bengal, India   │ … │ NULL        │            NULL │            NULL │
│         ·  │      ·                    │          ·                       │       ·              │ … │ ·           │              ·  │              ·  │
│         ·  │      ·                    │          ·                       │       ·              │ … │ ·           │              ·  │              ·  │
│         ·  │      ·                    │          ·                       │       ·              │ … │ ·           │              ·  │              ·  │
│       7808 │ Data Analyst              │ Data Quality Analyst             │ United Kingdom       │ … │ NULL        │            NULL │            NULL │
│       7808 │ Data Engineer             │ Data Engineer                    │ 's-Hertogenbosch, N… │ … │ NULL        │            NULL │            NULL │
│       7808 │ Data Engineer             │ Data Engineer                    │ United Kingdom       │ … │ NULL        │            NULL │            NULL │
│       7808 │ Data Engineer             │ Data Engineer                    │ United Kingdom       │ … │ NULL        │            NULL │            NULL │
│       7808 │ Data Engineer             │ Data Engineer (Trading/Investme… │ Amsterdam, Netherla… │ … │ NULL        │            NULL │            NULL │
│       7808 │ Data Engineer             │ Data Engineer - GCP              │ Île-de-France, Fran… │ … │ NULL        │            NULL │            NULL │
│       7808 │ Data Engineer             │ Gcp Data Engineer                │ Birmingham, United … │ … │ NULL        │            NULL │            NULL │
│       7808 │ Data Scientist            │ Data Team Lead                   │ Strasbourg, France   │ … │ NULL        │            NULL │            NULL │
│       7808 │ Senior Data Engineer      │ Azure Data Engineer - Senior Le… │ Nottingham, United … │ … │ NULL        │            NULL │            NULL │
│       7808 │ Senior Data Engineer      │ Senior Data Engineer             │ Manchester, UK       │ … │ NULL        │            NULL │            NULL │
│       7808 │ Senior Data Scientist     │ Senior Data Scientist - Python,… │ London, UK           │ … │ NULL        │            NULL │            NULL │
│       7811 │ Data Engineer             │ Lead Data Engineer               │ United Kingdom       │ … │ NULL        │            NULL │            NULL │
│       7811 │ Data Scientist            │ Senior Software Developer - AI … │ United Kingdom       │ … │ NULL        │            NULL │            NULL │
│       7815 │ Data Engineer             │ Lead Data Engineer               │ Lancaster, United K… │ … │ NULL        │            NULL │            NULL │
│       7816 │ Data Engineer             │ AI Data Engineer                 │ London, United King… │ … │ NULL        │            NULL │            NULL │
│       7816 │ Machine Learning Engineer │ AI Engineer                      │ London, United King… │ … │ NULL        │            NULL │            NULL │
│       7817 │ Business Analyst          │ 2025 Business Digital Analyst A… │ Glasgow, United Kin… │ … │ NULL        │            NULL │            NULL │
│       7817 │ Data Engineer             │ Data Engineer                    │ Abu Dhabi - United … │ … │ NULL        │            NULL │            NULL │
│       7817 │ Machine Learning Engineer │ Machine Learning Data Science  … │ Thermal, CA          │ … │ NULL        │            NULL │            NULL │
│       7817 │ Software Engineer         │ Mid Level SW Engineer            │ Vancouver, BC, Cana… │ … │ NULL        │            NULL │            NULL │
└────────────┴───────────────────────────┴──────────────────────────────────┴──────────────────────┴───┴─────────────┴─────────────────┴─────────────────┘
  483959 rows (40 shown)                                      use .last to show entire result                                       14 columns (7 shown)


SELECT 
    jpf.*,
    cd.*
FROM data_jobs.job_postings_fact AS jpf
LEFT JOIN data_jobs.company_dim AS cd
    ON jpf.company_id = cd.company_id
LIMIT 10;

(TERMINAL)
┌────────┬────────────┬───────────────────────┬───┬──────────────────────┬──────────────────────┬──────────────────────┬──────────────────────┐
│ job_id │ company_id │    job_title_short    │ … │         name         │         link         │     link_google      │      thumbnail       │
│ int32  │   int32    │        varchar        │ … │       varchar        │       varchar        │       varchar        │       varchar        │
├────────┼────────────┼───────────────────────┼───┼──────────────────────┼──────────────────────┼──────────────────────┼──────────────────────┤
│ 127473 │       8226 │ Senior Data Scientist │ … │ Honeywell            │ http://www.honeywel… │ https://www.google.… │ https://encrypted-t… │
│ 127474 │     127474 │ Data Analyst          │ … │ springheadtechnolog… │ NULL                 │ https://www.google.… │ https://encrypted-t… │
│ 127475 │      21010 │ Data Scientist        │ … │ Transunion           │ http://www.transuni… │ https://www.google.… │ https://encrypted-t… │
│ 127476 │      32805 │ Data Scientist        │ … │ Bloom                │ NULL                 │ https://www.google.… │ https://encrypted-t… │
│ 127477 │       4997 │ Data Scientist        │ … │ Technojobs           │ NULL                 │ https://www.google.… │ https://encrypted-t… │
│ 127478 │       4678 │ Data Scientist        │ … │ Foss                 │ http://www.foss.dk/  │ https://www.google.… │ https://encrypted-t… │
│ 127479 │       8337 │ Data Engineer         │ … │ LHH                  │ NULL                 │ https://www.google.… │ https://encrypted-t… │
│ 127480 │     127480 │ Data Engineer         │ … │ Prosum               │ NULL                 │ https://www.google.… │ https://encrypted-t… │
│ 127481 │       7172 │ Data Engineer         │ … │ Georgia IT, Inc.     │ NULL                 │ https://www.google.… │ https://encrypted-t… │
│ 127482 │     127482 │ Data Engineer         │ … │ West Advanced Techn… │ NULL                 │ https://www.google.… │ https://encrypted-t… │
└────────┴────────────┴───────────────────────┴───┴──────────────────────┴──────────────────────┴──────────────────────┴──────────────────────┘
  10 rows                                        use .last to show entire result                                         21 columns (7 shown)

DESCRIBE
SELECT 
    jpf.*,
    cd.*
FROM data_jobs.job_postings_fact AS jpf
LEFT JOIN data_jobs.company_dim AS cd
    ON jpf.company_id = cd.company_id
LIMIT 10;

(TERMINAL)

┌──────────────────────────────────────────────────────────────────────────────────────┐
│                                       Describe                                       │
│                                                                                      │
│ job_id                integer   not null    company_id            integer            │
│ job_title_short       varchar               job_title             varchar            │
│ job_location          varchar               job_via               varchar            │
│ job_schedule_type     varchar               job_work_from_home    boolean            │
│ search_location       varchar               job_posted_date       timestamp          │
│ job_no_degree_mention boolean               job_health_insurance  boolean            │
│ job_country           varchar               salary_rate           varchar            │
│ salary_year_avg       double                salary_hour_avg       double             │
│ company_id            integer   not null    name                  varchar            │
│ link                  varchar               link_google           varchar            │
│ thumbnail             varchar                                                        │
└──────────────────────────────────────────────────────────────────────────────────────┘

CREATE TABLE staging.job_postings_flat AS company_name
FROM data_jobs.job_postings_fact AS jpf
LEFT JOIN data_jobs.company_dim AS cd
    ON jpf.company_id = cd.company_id;

SELECT * 
FROM staging.job_postings_flat
LIMIT 10;

SELECT 
    jpf.*
FROM staging.job_postings_flat AS jpf 
JOIN staging.priority_roles AS r 
    ON jpf.job_title_short = r.role_name
WHERE r.priority_lvl = 1;

(TERMINAL)

┌─────────┬────────────┬──────────────────────┬───┬──────────────────────┬──────────────────────┬──────────────────────┬──────────────────────┐
│ job_id  │ company_id │   job_title_short    │ … │         name         │         link         │     link_google      │      thumbnail       │
│  int32  │   int32    │       varchar        │ … │       varchar        │       varchar        │       varchar        │       varchar        │
├─────────┼────────────┼──────────────────────┼───┼──────────────────────┼──────────────────────┼──────────────────────┼──────────────────────┤
│    4618 │       4618 │ Data Engineer        │ … │ Resume Library       │ https://www.resume-… │ https://www.google.… │ https://encrypted-t… │
│    4635 │       4635 │ Senior Data Engineer │ … │ Cox Automotive       │ http://www.coxautoi… │ https://www.google.… │ NULL                 │
│    4656 │       4656 │ Data Engineer        │ … │ Tata Consultancy Se… │ http://www.tcs.com/  │ https://www.google.… │ https://encrypted-t… │
│    4657 │       4657 │ Data Engineer        │ … │ Business & Decision  │ http://www.hub-sale… │ https://www.google.… │ https://encrypted-t… │
│    4658 │       4658 │ Data Engineer        │ … │ Link Consulting      │ http://www.linkcons… │ https://www.google.… │ NULL                 │
│    4659 │       4659 │ Senior Data Engineer │ … │ IBM                  │ http://www.ibm.com/  │ https://www.google.… │ https://encrypted-t… │
│    4664 │       4659 │ Data Engineer        │ … │ IBM                  │ http://www.ibm.com/  │ https://www.google.… │ https://encrypted-t… │
│    4665 │       4665 │ Data Engineer        │ … │ SAFRAN               │ http://www.safran-g… │ https://www.google.… │ NULL                 │
│    4666 │       4666 │ Data Engineer        │ … │ CGI France           │ NULL                 │ https://www.google.… │ https://encrypted-t… │
│    4668 │       4668 │ Data Engineer        │ … │ RAILENIUM            │ http://www.i-trans.… │ https://www.google.… │ https://encrypted-t… │
│    4670 │       4670 │ Data Engineer        │ … │ La Relève            │ NULL                 │ https://www.google.… │ https://encrypted-t… │
│    4681 │       4681 │ Data Engineer        │ … │ NNE A/S              │ http://www.nne.com/  │ https://www.google.… │ NULL                 │
│    4682 │       4682 │ Data Engineer        │ … │ Novo Nordisk A/S     │ http://www.novonord… │ https://www.google.… │ https://encrypted-t… │
│    4683 │       4683 │ Data Engineer        │ … │ Maandag® Poland      │ NULL                 │ https://www.google.… │ NULL                 │
│    4684 │       4684 │ Data Engineer        │ … │ Avanade Poland       │ NULL                 │ https://www.google.… │ NULL                 │
│    4689 │       4689 │ Data Engineer        │ … │ Standard Chartered … │ http://www.sc.com/   │ https://www.google.… │ https://encrypted-t… │
│    4697 │       4697 │ Senior Data Engineer │ … │ Truecaller           │ http://www.truecall… │ https://www.google.… │ https://encrypted-t… │
│    4699 │       4699 │ Data Engineer        │ … │ Spiff                │ http://www.spiff.co… │ https://www.google.… │ https://encrypted-t… │
│    4700 │       4700 │ Data Engineer        │ … │ IMPLEMENTAR Consult… │ NULL                 │ https://www.google.… │ NULL                 │
│    4701 │       4701 │ Data Engineer        │ … │ Confidencial         │ NULL                 │ https://www.google.… │ NULL                 │
│      ·  │         ·  │       ·              │ … │ ·                    │  ·                   │          ·           │  ·                   │
│      ·  │         ·  │       ·              │ … │ ·                    │  ·                   │          ·           │  ·                   │
│      ·  │         ·  │       ·              │ … │ ·                    │  ·                   │          ·           │  ·                   │
│ 1505952 │     844793 │ Data Engineer        │ … │ Quality Technology … │ http://www.qtsdatac… │ https://www.google.… │ https://encrypted-t… │
│ 1505953 │     177965 │ Data Engineer        │ … │ TechnoGen            │ http://www.syscomte… │ https://www.google.… │ https://encrypted-t… │
│ 1505954 │      48303 │ Senior Data Engineer │ … │ Huntington National… │ http://www.huntingt… │ https://www.google.… │ NULL                 │
│ 1505955 │     165084 │ Data Engineer        │ … │ Ursus Inc            │ NULL                 │ https://www.google.… │ https://encrypted-t… │
│ 1505956 │       4830 │ Data Engineer        │ … │ Capital One          │ http://www.capitalo… │ https://www.google.… │ NULL                 │
│ 1505962 │    1370818 │ Senior Data Engineer │ … │ UnifyCX              │ NULL                 │ NULL                 │ https://serpapi.com… │
│ 1505963 │     166267 │ Data Engineer        │ … │ Saxon Global         │ NULL                 │ https://www.google.… │ https://encrypted-t… │
│ 1505964 │    1424107 │ Senior Data Engineer │ … │ KHEY DiGiT           │ NULL                 │ NULL                 │ https://serpapi.com… │
│ 1505965 │    1370818 │ Data Engineer        │ … │ UnifyCX              │ NULL                 │ NULL                 │ https://serpapi.com… │
│ 1505970 │      81716 │ Data Engineer        │ … │ univativ GmbH        │ NULL                 │ https://www.google.… │ https://encrypted-t… │
│ 1505974 │     781430 │ Senior Data Engineer │ … │ Prgx Global, Inc     │ http://www.prgx.com/ │ https://www.google.… │ https://encrypted-t… │
│ 1505980 │     364434 │ Data Engineer        │ … │ Systems Plus Transf… │ NULL                 │ https://www.google.… │ NULL                 │
│ 1505981 │    1505981 │ Data Engineer        │ … │ Start-up innovante … │ NULL                 │ NULL                 │ NULL                 │
│ 1505997 │    1031664 │ Data Engineer        │ … │ ZOOLA TECH POLAND s… │ NULL                 │ https://www.google.… │ NULL                 │
│ 1506004 │     698626 │ Data Engineer        │ … │ Integral Solutions   │ NULL                 │ https://www.google.… │ NULL                 │
│ 1506011 │      52148 │ Data Engineer        │ … │ ALTEN Polska         │ NULL                 │ https://www.google.… │ https://encrypted-t… │
│ 1506042 │       4631 │ Data Engineer        │ … │ Thermo Fisher Scien… │ https://www.thermof… │ https://www.google.… │ https://encrypted-t… │
│ 1506043 │       9502 │ Data Engineer        │ … │ Microsoft            │ http://www.microsof… │ https://www.google.… │ https://encrypted-t… │
│ 1506044 │      36059 │ Senior Data Engineer │ … │ Hewlett Packard      │ NULL                 │ https://www.google.… │ https://encrypted-t… │
│ 1506053 │    1320330 │ Data Engineer        │ … │ The Automobile Asso… │ NULL                 │ NULL                 │ NULL                 │
└─────────┴────────────┴──────────────────────┴───┴──────────────────────┴──────────────────────┴──────────────────────┴──────────────────────┘
  483252 rows (40 shown)                                 use .last to show entire result                                 21 columns (7 shown)

CREATE VIEW staging.priority_jobs_flat_view
SELECT 
    jpf.*
FROM staging.job_postings_flat AS jpf 
JOIN staging.priority_roles AS r 
    ON jpf.job_title_short = r.role_name
WHERE r.priority_lvl = 1;

SELECT COUNT(*) 
FROM staging.priority_jobs_flat_view;

(TERMINAL)

┌──────────────┐
│ count_star() │
│    int64     │
├──────────────┤
│       483252 │

SELECT 
    job_title_short,
    COUNT(*) AS job_count
FROM staging.priority_jobs_flat_view
GROUP BY job_title_short
ORDER BY job_count DESC; 

(TERMINAL)

┌──────────────────────┬───────────┐
│   job_title_short    │ job_count │
│       varchar        │   int64   │
├──────────────────────┼───────────┤
│ Data Engineer        │    391957 │
│ Senior Data Engineer │     91295 │
└──────────────────────┴───────────┘

SELECT * 
FROM staging.priority_jobs_flat_view
WHERE job_title_short = 'Senior Data Engineer';

(TERMINAL)

┌─────────┬────────────┬──────────────────────┬───┬──────────────────────┬──────────────────────┬──────────────────────┬──────────────────────┐
│ job_id  │ company_id │   job_title_short    │ … │         name         │         link         │     link_google      │      thumbnail       │
│  int32  │   int32    │       varchar        │ … │       varchar        │       varchar        │       varchar        │       varchar        │
├─────────┼────────────┼──────────────────────┼───┼──────────────────────┼──────────────────────┼──────────────────────┼──────────────────────┤
│ 1176959 │     112099 │ Senior Data Engineer │ … │ Vaxowave             │ NULL                 │ https://www.google.… │ https://encrypted-t… │
│ 1176965 │    1037152 │ Senior Data Engineer │ … │ Cut+Dry              │ http://www.cutanddr… │ https://www.google.… │ https://encrypted-t… │
│ 1176966 │      17043 │ Senior Data Engineer │ … │ Centraprise          │ NULL                 │ https://www.google.… │ https://encrypted-t… │
│ 1176969 │     434918 │ Senior Data Engineer │ … │ Inmeta               │ NULL                 │ https://www.google.… │ https://encrypted-t… │
│ 1176982 │     179275 │ Senior Data Engineer │ … │ CHARLES & KEITH GRO… │ http://www.charlesk… │ https://www.google.… │ https://encrypted-t… │
│ 1176995 │     368642 │ Senior Data Engineer │ … │ Phaidon London- Glo… │ NULL                 │ https://www.google.… │ NULL                 │
│ 1177010 │     865878 │ Senior Data Engineer │ … │ VENRUP               │ NULL                 │ https://www.google.… │ https://encrypted-t… │
│ 1177074 │     752574 │ Senior Data Engineer │ … │ Disruptive DataTech  │ NULL                 │ https://www.google.… │ NULL                 │
│ 1177094 │       6249 │ Senior Data Engineer │ … │ Visa                 │ http://usa.visa.com/ │ https://www.google.… │ https://encrypted-t… │
│ 1177133 │      53533 │ Senior Data Engineer │ … │ Ivy CompTech         │ NULL                 │ https://www.google.… │ NULL                 │
│ 1177185 │      85203 │ Senior Data Engineer │ … │ Sensorfact           │ http://www.sensorfa… │ https://www.google.… │ https://encrypted-t… │
│ 1177204 │     738454 │ Senior Data Engineer │ … │ ThreatXIntel         │ NULL                 │ https://www.google.… │ NULL                 │
│ 1177209 │       8055 │ Senior Data Engineer │ … │ Macquarie Group Lim… │ http://www.macquari… │ https://www.google.… │ NULL                 │
│ 1177223 │     142435 │ Senior Data Engineer │ … │ TRIA                 │ NULL                 │ https://www.google.… │ https://encrypted-t… │
│ 1177255 │     873310 │ Senior Data Engineer │ … │ OTIP Group of Compa… │ NULL                 │ https://www.google.… │ NULL                 │
│ 1177260 │      19048 │ Senior Data Engineer │ … │ LSEG (London Stock … │ http://www.lseg.com/ │ https://www.google.… │ https://encrypted-t… │
│ 1177265 │      79913 │ Senior Data Engineer │ … │ Zapier               │ http://zapier.com/   │ https://www.google.… │ https://encrypted-t… │
│ 1177269 │       9912 │ Senior Data Engineer │ … │ TikTok               │ NULL                 │ https://www.google.… │ https://encrypted-t… │
│ 1177300 │     615348 │ Senior Data Engineer │ … │ CLC Talent           │ NULL                 │ https://www.google.… │ https://encrypted-t… │
│ 1177343 │     308992 │ Senior Data Engineer │ … │ KellyMitchell Group  │ NULL                 │ https://www.google.… │ https://encrypted-t… │
│    ·    │        ·   │          ·           │ … │ ·                    │  ·                   │          ·           │  ·                   │
│    ·    │        ·   │          ·           │ … │ ·                    │  ·                   │          ·           │  ·                   │
│    ·    │        ·   │          ·           │ … │ ·                    │  ·                   │          ·           │  ·                   │
│ 1505580 │     423302 │ Senior Data Engineer │ … │ virtusa              │ http://www.virtusa.… │ https://www.google.… │ NULL                 │
│ 1505599 │     176398 │ Senior Data Engineer │ … │ Aimpoint Digital     │ NULL                 │ https://www.google.… │ NULL                 │
│ 1505602 │     725777 │ Senior Data Engineer │ … │ Sd Solutions         │ NULL                 │ https://www.google.… │ https://encrypted-t… │
│ 1505606 │     583126 │ Senior Data Engineer │ … │ Provectus            │ http://www.provectu… │ https://www.google.… │ https://encrypted-t… │
│ 1505614 │     613747 │ Senior Data Engineer │ … │ Technique Solaire    │ http://www.techniqu… │ https://www.google.… │ NULL                 │
│ 1505655 │      39342 │ Senior Data Engineer │ … │ Creditas             │ http://www.creditas… │ https://www.google.… │ https://encrypted-t… │
│ 1505734 │      12969 │ Senior Data Engineer │ … │ Confluent            │ http://www.confluen… │ https://www.google.… │ https://encrypted-t… │
│ 1505770 │     593444 │ Senior Data Engineer │ … │ Oxa                  │ NULL                 │ https://www.google.… │ https://encrypted-t… │
│ 1505778 │    1505778 │ Senior Data Engineer │ … │ Weekday Ai           │ NULL                 │ NULL                 │ NULL                 │
│ 1505833 │    1227613 │ Senior Data Engineer │ … │ State Street Intern… │ NULL                 │ NULL                 │ https://serpapi.com… │
│ 1505851 │    1112871 │ Senior Data Engineer │ … │ Psd Group            │ NULL                 │ https://www.google.… │ NULL                 │
│ 1505929 │     166267 │ Senior Data Engineer │ … │ Saxon Global         │ NULL                 │ https://www.google.… │ https://encrypted-t… │
│ 1505941 │       6069 │ Senior Data Engineer │ … │ Insight Global       │ http://www.insightg… │ https://www.google.… │ NULL                 │
│ 1505942 │     480892 │ Senior Data Engineer │ … │ Jobleads-US          │ NULL                 │ https://www.google.… │ NULL                 │
│ 1505951 │     584682 │ Senior Data Engineer │ … │ Kantar Retail        │ NULL                 │ https://www.google.… │ NULL                 │
│ 1505954 │      48303 │ Senior Data Engineer │ … │ Huntington National… │ http://www.huntingt… │ https://www.google.… │ NULL                 │
│ 1505962 │    1370818 │ Senior Data Engineer │ … │ UnifyCX              │ NULL                 │ NULL                 │ https://serpapi.com… │
│ 1505964 │    1424107 │ Senior Data Engineer │ … │ KHEY DiGiT           │ NULL                 │ NULL                 │ https://serpapi.com… │
│ 1505974 │     781430 │ Senior Data Engineer │ … │ Prgx Global, Inc     │ http://www.prgx.com/ │ https://www.google.… │ https://encrypted-t… │
│ 1506044 │      36059 │ Senior Data Engineer │ … │ Hewlett Packard      │ NULL                 │ https://www.google.… │ https://encrypted-t… │
└─────────┴────────────┴──────────────────────┴───┴──────────────────────┴──────────────────────┴──────────────────────┴──────────────────────┘
  91295 rows (40 shown)                                 use .last to show entire result                                  21 columns (7 shown)

CREATE TEMPORARY TABLE staging.senior_jobs_flat_temp AS 
SELECT * 
FROM staging.priority_jobs_flat_view
WHERE job_title_short = 'Senior Data Engineer';

SELECT COUNT(*) FROM staging.job_postings_flat;
┌────────────────┐
│  count_star()  │
│     int64      │
├────────────────┤
│    1615930     │
│ (1.62 million) │
└────────────────┘

SELECT COUNT(*) FROM staging.priority_jobs_flat_view;

(TERMINAL)

┌──────────────┐
│ count_star() │
│    int64     │
├──────────────┤
│       483252 │
└──────────────┘

SELECT COUNT(*) FROM senior_jobs_flat_temp;

(TERMINAL)

│ count_star() │
│    int64     │
├──────────────┤
│        91295 │
└──────────────┘

DELETE FROM staging.job_postings_flat
WHERE job_posted_date < '2024-01-01'; 

TRUNCATE TABLE staging.job_postings_flat;

SELECT * FROM staging.job_postings_flat;

(TERMINAL)
┌────────┬────────────┬─────────────────┬───────────┬──────────────┬───┬──────────────┬─────────┬─────────┬─────────────┬───────────┐
│ job_id │ company_id │ job_title_short │ job_title │ job_location │ … │ company_id_1 │  name   │  link   │ link_google │ thumbnail │
│ int32  │   int32    │     varchar     │  varchar  │   varchar    │ … │    int32     │ varchar │ varchar │   varchar   │  varchar  │
└────────┴────────────┴─────────────────┴───────────┴──────────────┴───┴──────────────┴─────────┴─────────┴─────────────┴───────────┘
                                                               0 rows                        

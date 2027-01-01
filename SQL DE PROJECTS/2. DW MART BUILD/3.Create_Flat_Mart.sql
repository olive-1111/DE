CREATE SCHEMA flat_mart;

SELECT 
    jpf.job_id, 
    jpf.job_title_short,
    jpf.job_title,
    jpf.job_location,
    jpf.job_via,
    jpf.job_schedule_type,
    jpf.job_work_from_home,
    jpf.search_location,
    jpf.job_posted_date,
    jpf.job_no_degree_mention,
    jpf.job_health_insurance,
    jpf.job_country,
    jpf.salary_rate,
    jpf.salary_year_avg,
    jpf.salary_hour_avg,
    cd.company_id,
    cd.name AS company_name,
    ARRAY_AGG(
        STRUCT_PACK(
            type := sd.type,
            name := sd.skills 
        )
    ) AS skills_and_types 
FROM
    job_postings_fact AS jpf 
LEFT JOIN 
    company_dim AS cd 
    ON jpf.company_id = cd.company_id
LEFT JOIN 
    skills_job_dim AS sjd 
    ON jpf.job_id = sjd.job_id 
LEFT JOIN 
    skills_dim AS sd 
    ON sjd.skill_id = sd.skill_id
GROUP BY ALL;

(TERMINAL)

┌─────────┬───────────────────────────┬────────────────────────────────┬──────────────────────┬───┬────────────┬──────────────┬──────────────────────┐
│ job_id  │      job_title_short      │           job_title            │     job_location     │ … │ company_id │ company_name │   skills_and_types   │
│  int64  │          varchar          │            varchar             │       varchar        │ … │   int64    │   varchar    │ struct("type" varch… │
├─────────┼───────────────────────────┼────────────────────────────────┼──────────────────────┼───┼────────────┼──────────────┼──────────────────────┤
│ 1547824 │ Data Analyst              │ Marketing Reporting Analyst -… │ Munich, Germany      │ … │       NULL │ NULL         │ [{'type': programmi… │
│ 1547886 │ Data Scientist            │ Computer System Validation Sp… │ Madrid, Spain        │ … │       NULL │ NULL         │ [{'type': libraries… │
│ 1548285 │ Senior Data Engineer      │ Senior Data Engineer           │ Amsterdam, Netherla… │ … │       NULL │ NULL         │ [{'type': libraries… │
│ 1548396 │ Data Analyst              │ Sr. Data Analyst               │ Brazil               │ … │       NULL │ NULL         │ [{'type': async, 'n… │
│ 1548407 │ Data Scientist            │ Data Scientist II - Platform … │ Lisbon, Portugal (+… │ … │       NULL │ NULL         │ [{'type': other, 'n… │
│ 1548520 │ Data Analyst              │ Data Analyst, Python Programm… │ Ukraine              │ … │       NULL │ NULL         │ [{'type': programmi… │
│ 1548706 │ Data Scientist            │ Python SQL ML                  │ Edmonton, AB, Canada │ … │       NULL │ NULL         │ [{'type': databases… │
│ 1548878 │ Senior Data Scientist     │ Senior Data Science Manager    │ San Antonio, TX      │ … │       NULL │ NULL         │ [{'type': programmi… │
│ 1549034 │ Business Analyst          │ Cost Analyst                   │ Hilversum, Netherla… │ … │       NULL │ NULL         │ [{'type': analyst_t… │
│ 1549125 │ Data Engineer             │ Data Engineer                  │ New Haven, CT        │ … │       NULL │ NULL         │ [{'type': cloud, 'n… │
│ 1549140 │ Data Engineer             │ BI Data Engineer - MS Dynamic… │ Newcastle upon Tyne… │ … │       NULL │ NULL         │ [{'type': programmi… │
│ 1549182 │ Machine Learning Engineer │ Vision and Learning Engineer   │ Spain                │ … │       NULL │ NULL         │ [{'type': programmi… │
│ 1549198 │ Business Analyst          │ Senior Manual QA Engineer      │ Serbia               │ … │       NULL │ NULL         │ [{'type': other, 'n… │
│ 1549242 │ Senior Data Scientist     │ Senior Scientist, Computer Vi… │ Princeton, NJ        │ … │       NULL │ NULL         │ [{'type': libraries… │
│ 1549518 │ Data Engineer             │ Head of Data Engineering       │ Stratford-upon-Avon… │ … │       NULL │ NULL         │ [{'type': cloud, 'n… │
│ 1547779 │ Software Engineer         │ AI Powered Software Engineeri… │ Portugal             │ … │       NULL │ NULL         │ [{'type': NULL, 'na… │
│ 1547803 │ Data Scientist            │ Data Scientist (Technical Lea… │ Trenton, NJ          │ … │       NULL │ NULL         │ [{'type': NULL, 'na… │
│ 1548170 │ Senior Data Analyst       │ Senior Data Analyst Lead       │ Frisco, TX           │ … │       NULL │ NULL         │ [{'type': NULL, 'na… │
│ 1548671 │ Senior Data Engineer      │ Senior Data Engineer           │ Christiansted, St C… │ … │       NULL │ NULL         │ [{'type': NULL, 'na… │
│ 1548823 │ Senior Data Scientist     │ Data Governance and Analytics… │ Lisbon, Portugal     │ … │       NULL │ NULL         │ [{'type': NULL, 'na… │
│     ·   │       ·                   │               ·                │        ·             │ … │          · │  ·           │      ·               │
│     ·   │       ·                   │               ·                │        ·             │ … │          · │  ·           │      ·               │
│     ·   │       ·                   │               ·                │        ·             │ … │          · │  ·           │      ·               │
│  205798 │ Data Scientist            │ Data Scientist Consultant. Jo… │ Riverdale Park, MD   │ … │       4594 │ Guidehouse   │ [{'type': programmi… │
│  223627 │ Data Scientist            │ Data Scientist/ Analyst        │ Santa Fe, NM         │ … │       4594 │ Guidehouse   │ [{'type': other, 'n… │
│  227247 │ Data Analyst              │ Data Analyst                   │ Plano, TX            │ … │       4602 │ Diverse Lynx │ [{'type': programmi… │
│  234893 │ Data Scientist            │ Cleared Data Scientist         │ Washington, DC       │ … │       4594 │ Guidehouse   │ [{'type': analyst_t… │
│  242223 │ Senior Data Scientist     │ Senior Data Scientist          │ McLean, VA           │ … │       4594 │ Guidehouse   │ [{'type': programmi… │
│  235956 │ Data Engineer             │ Ingénieur Big Data             │ Tunis, Tunisia       │ … │       NULL │ NULL         │ [{'type': NULL, 'na… │
│  235970 │ Data Engineer             │ Assistant Engineer – Gis/Surv… │ Lusaka, Zambia       │ … │       NULL │ NULL         │ [{'type': NULL, 'na… │
│  236349 │ Senior Data Analyst       │ Manager, Healthcare Analytics  │ Irving, TX           │ … │       NULL │ NULL         │ [{'type': NULL, 'na… │
│  236738 │ Machine Learning Engineer │ Process Engineer               │ Basrah, Iraq         │ … │       NULL │ NULL         │ [{'type': NULL, 'na… │
│  237074 │ Data Analyst              │ Data Analyst - Supply Chain O… │ Fort Worth, TX       │ … │       NULL │ NULL         │ [{'type': NULL, 'na… │
│  237227 │ Data Analyst              │ Systems Data Analyst (004412)  │ Australia            │ … │       NULL │ NULL         │ [{'type': NULL, 'na… │
│  237568 │ Data Engineer             │ Lead Data Engineer - Fraud Da… │ Cincinnati, OH       │ … │       NULL │ NULL         │ [{'type': NULL, 'na… │
│  238125 │ Business Analyst          │ Analyst - Finalta              │ Budapest, Hungary    │ … │       NULL │ NULL         │ [{'type': NULL, 'na… │
│  238742 │ Data Analyst              │ Sr Operations Data Analyst     │ Estero, FL           │ … │       NULL │ NULL         │ [{'type': NULL, 'na… │
│  238935 │ Data Analyst              │ Entry level - Business Data A… │ Anywhere             │ … │       NULL │ NULL         │ [{'type': NULL, 'na… │
│  242269 │ Data Analyst              │ Cyber Security - Data Protect… │ Edinburgh, United K… │ … │       NULL │ NULL         │ [{'type': NULL, 'na… │
│  242674 │ Data Engineer             │ Data Engineer, Omnia AI        │ Montreal, QC, Canada │ … │       NULL │ NULL         │ [{'type': NULL, 'na… │
│  242856 │ Software Engineer         │ Performance analyst            │ Innlandet, Norway    │ … │       NULL │ NULL         │ [{'type': NULL, 'na… │
│  185892 │ Data Analyst              │ Marketing Data Analyst         │ Austin, TX           │ … │       4598 │ Aquent       │ [{'type': NULL, 'na… │
│  146008 │ Senior Data Scientist     │ Senior Data and Digitization … │ Saudi Arabia         │ … │       4598 │ Aquent       │ [{'type': NULL, 'na… │
└─────────┴───────────────────────────┴────────────────────────────────┴──────────────────────┴───┴────────────┴──────────────┴──────────────────────┘
  1.62 million rows (40 shown, 1615930 total)                          use .last to show entire result                          18 columns (7 shown)


CREATE SCHEMA IF NOT EXISTS flat_mart;

CREATE OR REPLACE TABLE flat_mart.job_postings AS
SELECT 
    jpf.job_id, 
    jpf.job_title_short,
    jpf.job_title,
    jpf.job_location,
    jpf.job_via,
    jpf.job_schedule_type,
    jpf.job_work_from_home,
    jpf.search_location,
    jpf.job_posted_date,
    jpf.job_no_degree_mention,
    jpf.job_health_insurance,
    jpf.job_country,
    jpf.salary_rate,
    jpf.salary_year_avg,
    jpf.salary_hour_avg,
    cd.company_id,
    cd.name AS company_name,
    ARRAY_AGG(
        STRUCT_PACK(
            type := sd.type,
            name := sd.skills 
        )
    ) AS skills_and_types 
FROM
    job_postings_fact AS jpf 
LEFT JOIN 
    company_dim AS cd 
    ON jpf.company_id = cd.company_id
LEFT JOIN 
    skills_job_dim AS sjd 
    ON jpf.job_id = sjd.job_id 
LEFT JOIN 
    skills_dim AS sd 
    ON sjd.skill_id = sd.skill_id
GROUP BY ALL;

DROP SCHEMA IF EXISTS flat_mart CASCADE;

SELECT COUNT (*) FROM flat_mart.job_postings;

(TERMINAL)

┌────────────────┐
│  count_star()  │
│     int64      │
├────────────────┤
│    1615930     │
│ (1.62 million) │
└────────────────┘

SELECT 'Flat Mart Job Postings' AS table_name, COUNT (*) AS record_count FROM flat_mart.job_postings;

(TERMINAL)

┌────────────────────────┬──────────────┐
│       table_name       │ record_count │
│        varchar         │    int64     │
├────────────────────────┼──────────────┤
│ Flat Mart Job Postings │      1615930 │
└────────────────────────┴──────────────┘

SELECT '=== Flat Mart Sample ===' AS info; 

(TERMINAL)

┌──────────────────────────┐
│           info           │
│         varchar          │
├──────────────────────────┤
│ === Flat Mart Sample === │
└──────────────────────────┘

SELECT * FROM flat_mart.job_postings LIMIT 10; 

(TERMINAL)

┌─────────┬───────────────────────┬────────────────────────────────────┬──────────────────────┬───┬────────────┬──────────────┬──────────────────────┐
│ job_id  │    job_title_short    │             job_title              │     job_location     │ … │ company_id │ company_name │   skills_and_types   │
│  int64  │        varchar        │              varchar               │       varchar        │ … │   int64    │   varchar    │ struct("type" varch… │
├─────────┼───────────────────────┼────────────────────────────────────┼──────────────────────┼───┼────────────┼──────────────┼──────────────────────┤
│ 1200082 │ Data Engineer         │ Data Engineer Python,aws Remote    │ Paris, France        │ … │       NULL │ NULL         │ [{'type': cloud, 'n… │
│ 1200118 │ Senior Data Scientist │ Senior Principal Data Scientist    │ London, United King… │ … │       NULL │ NULL         │ [{'type': programmi… │
│ 1200122 │ Software Engineer     │ Senior Software Engineer - Financ… │ Poland               │ … │       NULL │ NULL         │ [{'type': programmi… │
│ 1200127 │ Data Analyst          │ Data Analyst/ Engineer             │ Anywhere             │ … │       NULL │ NULL         │ [{'type': other, 'n… │
│ 1200214 │ Data Analyst          │ IT Business Systems Analyst Data   │ NULL                 │ … │       NULL │ NULL         │ [{'type': databases… │
│ 1200308 │ Data Analyst          │ Internship 2024, Data Analyst GWM… │ Zürich, Switzerland  │ … │       NULL │ NULL         │ [{'type': other, 'n… │
│ 1200351 │ Data Scientist        │ Principal Data Scientist (f/m/d)   │ Berlin, Germany      │ … │       NULL │ NULL         │ [{'type': analyst_t… │
│ 1200369 │ Senior Data Engineer  │ Sr. Data Engineer – SQL Server – … │ Lakeland, FL         │ … │       NULL │ NULL         │ [{'type': programmi… │
│ 1200482 │ Data Scientist        │ Junior Data Scientist              │ Sioux Falls, SD      │ … │       NULL │ NULL         │ [{'type': libraries… │
│ 1200680 │ Data Scientist        │ Epidemiologist (Data Scientist) (… │ Atlanta, GA          │ … │       NULL │ NULL         │ [{'type': programmi… │
└─────────┴───────────────────────┴────────────────────────────────────┴──────────────────────┴───┴────────────┴──────────────┴──────────────────────┘
  10 rows                                            use .last to show entire result                                            18 columns (7 shown)

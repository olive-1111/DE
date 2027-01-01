SELECT
    cd.name AS company_name,
    COUNT (jpf.*) AS posting_count
FROM job_postings_fact AS jpf
LEFT JOIN company_dim AS cd 
    ON jpf.company_id = cd.company_id
GROUP BY company_name;

(TERMINAL)

┌───────────────────────────────────┬───────────────┐
│           company_name            │ posting_count │
│              varchar              │     int64     │
├───────────────────────────────────┼───────────────┤
│ EDI Staffing                      │            28 │
│ eTeam Inc.                        │            83 │
│ Bridge Technologies and Solutions │             8 │
│ ApTask                            │           291 │
│ EY                                │          2688 │
│ The Hong Kong Jockey Club         │            83 │
│ Berner Kantonalbank AG            │            19 │
│ Vesta                             │             6 │
│ University of Virginia            │            30 │
│ Sterling Engineering, Inc.        │            15 │
│ Elevation Recruitment Group       │            45 │
│ National Grid                     │           234 │
│ Emotiv Technical Recruitment Ltd  │             7 │
│ Adlib Recruitment                 │            24 │
│ Unum                              │            91 │
│ The Flatiron School               │             2 │
│ Alcatel-Lucent Group              │            34 │
│ BNP Paribas Fortis                │            45 │
│ AMAG Group AG                     │             8 │
│ Turnberry Solutions, Inc          │            11 │
│            ·                      │             · │
│            ·                      │             · │
│            ·                      │             · │
│ EML (Employers Mutual Limited)    │             1 │
│ บริษัท ฟอลคอนประกันภัย จำกัด (มหาชน)    │             1 │
│ inspHire                          │             1 │
│ Solar Company                     │             1 │
│ LocationHealth                    │             1 │
│ DTS                               │             1 │
│ Cybozu                            │             1 │
│ Campari Australia                 │             1 │
│ Mediabrands Italy                 │             1 │
│ Burger Support                    │             1 │
│ FDC                               │             1 │
│ Servicesource                     │             1 │
│ Client Of CIHR Consultants        │             1 │
│ บริษัท ไทยวาโก้ จำกัด (มหาชน)          │             1 │
│ Paragon Skills                    │             1 │
│ Government Relations Services     │             1 │
│ 디우스                            │             1 │
│ A2B                               │             1 │
│ Mtn Group                         │             1 │
│ Instigate Agency                  │             1 │
└───────────────────────────────────┴───────────────┘
  215940 rows (40 shown)                  2 columns

SELECT
    cd.name AS company_name,
    COUNT (jpf.*) AS posting_count
FROM job_postings_fact AS jpf
LEFT JOIN company_dim AS cd 
    ON jpf.company_id = cd.company_id
WHERE jpf.job_country = 'United States'
GROUP BY cd.name
HAVING count(jpf.job_id) > 3000
ORDER BY posting_count DESC
LIMIT 10; 

(TERMINAL)

┌─────────────────────┬───────────────┐
│    company_name     │ posting_count │
│       varchar       │     int64     │
├─────────────────────┼───────────────┤
│ beBee Careers       │         10507 │
│ Capital One         │          5765 │
│ Dice                │          5491 │
│ Booz Allen Hamilton │          4156 │
│ Insight Global      │          3757 │
│ Walmart             │          3391 │
│ Jobs via Dice       │          3312 │
│ SynergisticIT       │          3258 │
└─────────────────────┴───────────────┘

EXPLAIN
SELECT
    cd.name AS company_name,
    COUNT (jpf.*) AS posting_count
FROM job_postings_fact AS jpf
LEFT JOIN company_dim AS cd 
    ON jpf.company_id = cd.company_id
GROUP BY company_name;

(TERMINAL)

┌───────────────────────────────────────────┬───────────────┐
│               company_name                │ posting_count │
│                  varchar                  │     int64     │
├───────────────────────────────────────────┼───────────────┤
│ Novartis                                  │           588 │
│ MetroWest Medical Center                  │             7 │
│ Adsearch                                  │           125 │
│ Capgemini                                 │          3249 │
│ Supportiv                                 │             3 │
│ TheWiseSeeker                             │            34 │
│ Rijksoverheid                             │            26 │
│ Hospice Admin- Finance                    │             1 │
│ Automobile Club of Southern California    │            39 │
│ EnVu                                      │             1 │
│ Scaleneworks US                           │             1 │
│ GFT Technologies SE                       │           185 │
│ Microgaming Asia Pte. Ltd.                │             3 │
│ Gametion Global Technologies Pte. Limited │             6 │
│ Standard Chartered Bank Singapore         │            25 │
│ Bigtapp Pte. Ltd.                         │             1 │
│ Gmp Technologies  Pte Ltd                 │            14 │
│ Aicadium Singapore Pte. Ltd.              │            11 │
│ Jobtech Pte. Ltd.                         │            18 │
│ Quess Corp Limited                        │           152 │
│        ·                                  │             · │
│        ·                                  │             · │
│        ·                                  │             · │
│ Diligencia Data                           │             1 │
│ TekLeaders                                │             1 │
│ Justice and Home Affairs                  │             1 │
│ Elgebra LLC                               │             1 │
│ LogicManager, Inc                         │             1 │
│ บริษัท พนัส แอสเซมบลีย์ จำกัด                    │             1 │
│ Invovia                                   │             1 │
│ Lefit Recruitment & Interim               │             1 │
│ ConsultMyApp                              │             1 │
│ Succes Jobs                               │             1 │
│ Bomag GmbH                                │             1 │
│ Kingfisher Plc.                           │             2 │
│ Travelers Europe                          │             1 │
│ Adaptyv Bio                               │             1 │
│ Biocells Discoveries                      │             1 │
│ EarthStream Global Limited Careers        │             1 │
│ UNIVERSAL PRODUCT SOLUTIONS LIMITED       │             1 │
│ 北京博迅尼科科技有限公司                  │             1 │
│ Công ty TNHH Phần Mềm Dsoft               │             1 │
│ Placement Adda : IT Training Institute    │             1 │
└───────────────────────────────────────────┴───────────────┘
  215940 rows (40 shown)                          2 columns

SELECT
    cd.name AS company_name,
    COUNT (jpf.*) AS posting_count
FROM job_postings_fact AS jpf
LEFT JOIN company_dim AS cd 
    ON jpf.company_id = cd.company_id
WHERE jpf.job_country = 'United States'
GROUP BY cd_name
HAVING count(jpf.job_id) > 3000
ORDER BY posting_count DESC
LIMIT 10; 

(TERMINAL)

┌─────────────────────┬───────────────┐
│    company_name     │ posting_count │
│       varchar       │     int64     │
├─────────────────────┼───────────────┤
│ beBee Careers       │         10507 │
│ Capital One         │          5765 │
│ Dice                │          5491 │
│ Booz Allen Hamilton │          4156 │
│ Insight Global      │          3757 │
│ Walmart             │          3391 │
│ Jobs via Dice       │          3312 │
│ SynergisticIT       │          3258 │
└─────────────────────┴───────────────┘
SELECT 
    jpf.*,
    cd.*
FROM job_postings_fact AS jpf 
LEFT JOIN company_dim AS cd 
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

SELECT 
     job_id,
     job_title_short,
     name AS company_name,
     job_Location
FROM job_postings_fact AS jpf 
LEFT JOIN company_dim AS cd 
    ON jpf.company_id = cd.company_id 
LIMIT 10;

(TERMINAL)
┌────────┬───────────────────────┬──────────────────────────────────┬─────────────────────────────┐
│ job_id │    job_title_short    │           company_name           │        job_location         │
│ int32  │        varchar        │             varchar              │           varchar           │
├────────┼───────────────────────┼──────────────────────────────────┼─────────────────────────────┤
│ 348935 │ Data Scientist        │ Curate Partners                  │ Anywhere                    │
│ 348936 │ Senior Data Scientist │ Salesforce                       │ Atlanta, GA                 │
│ 348937 │ Data Engineer         │ Enterprise Solutions Inc.        │ Jersey City, NJ             │
│ 348938 │ Data Engineer         │ Prosum                           │ Anywhere                    │
│ 348939 │ Senior Data Engineer  │ Oreva Technologies, Inc.         │ Anywhere                    │
│ 348940 │ Data Engineer         │ Prosum                           │ Newton, MA                  │
│ 348941 │ Senior Data Scientist │ Visa                             │ Bengaluru, Karnataka, India │
│ 348942 │ Data Engineer         │ GlobalLogic Technologies Pvt Ltd │ Noida, Uttar Pradesh, India │
│ 348943 │ Data Analyst          │ Emergitel                        │ Canada                      │
│ 348944 │ Data Engineer         │ CGI                              │ Anywhere                    │
└────────┴───────────────────────┴──────────────────────────────────┴─────────────────────────────┘
  10 rows 

SELECT 
    jpf.job_id,
    jpf.job_title_short,
    cd.company_id
    cd.name AS company_name,
    jpf.job_Location
FROM job_postings_fact AS jpf 
LEFT JOIN company_dim AS cd 
    ON jpf.company_id = cd.company_id 
LIMIT 10;

(TERMINAL)
┌────────┬─────────────────────┬────────────┬────────────────────────┬───────────────────┐
│ job_id │   job_title_short   │ company_id │      company_name      │   job_location    │
│ int32  │       varchar       │   int32    │        varchar         │      varchar      │
├────────┼─────────────────────┼────────────┼────────────────────────┼───────────────────┤
│   4593 │ Data Analyst        │       4593 │ Metasys Technologies   │ New York, NY      │
│   4594 │ Data Analyst        │       4594 │ Guidehouse             │ Washington, DC    │
│   4595 │ Data Analyst        │       4595 │ Protask                │ Fairfax, VA       │
│   4596 │ Senior Data Analyst │       4596 │ Atria Wealth Solutions │ Worcester, MA     │
│   4597 │ Data Analyst        │       4597 │ ICONMA, LLC            │ Sunnyvale, CA     │
│   4598 │ Data Analyst        │       4598 │ Aquent                 │ Torrance, CA      │
│   4599 │ Data Analyst        │       4599 │ Adyen                  │ San Francisco, CA │
│   4600 │ Data Analyst        │       4600 │ Albertsons Companies   │ Pleasanton, CA    │
│   4601 │ Senior Data Analyst │       4601 │ Panda Restaurant Group │ Rosemead, CA      │
│   4602 │ Business Analyst    │       4602 │ Diverse Lynx           │ Thousand Oaks, CA │
└────────┴─────────────────────┴────────────┴────────────────────────┴───────────────────┘
  10 rows                                                                      5 columns

  SELECT 
    COUNT(*)
  FROM 
    job_postings_fact;

 ┌────────────────┐
│  count_star()  │
│     int64      │
├────────────────┤
│    1615930     │
│ (1.62 million) │
└────────────────┘

SELECT 
    jpf.job_id,
    jpf.job_title_short,
    cd.company_id
    cd.name AS company_name,
    jpf.job_Location
FROM job_postings_fact AS jpf 
RIGHT JOIN company_dim AS cd 
    ON jpf.company_id = cd.company_id; 

(TERMINAL)
─────────┬───────────────────────────┬────────────┬─────────────────────────────────────────────┬────────────────────────────┐
│ job_id  │      job_title_short      │ company_id │                company_name                 │        job_location        │
│  int32  │          varchar          │   int32    │                   varchar                   │          varchar           │
├─────────┼───────────────────────────┼────────────┼─────────────────────────────────────────────┼────────────────────────────┤
│  127473 │ Senior Data Scientist     │       8226 │ Honeywell                                   │ Charlotte, NC              │
│  127474 │ Data Analyst              │     127474 │ springheadtechnologies                      │ Anywhere                   │
│  127475 │ Data Scientist            │      21010 │ Transunion                                  │ Atlanta, GA                │
│  127476 │ Data Scientist            │      32805 │ Bloom                                       │ Bagsværd, Denmark          │
│  127477 │ Data Scientist            │       4997 │ Technojobs                                  │ Copenhagen, Denmark        │
│  127478 │ Data Scientist            │       4678 │ Foss                                        │ Denmark                    │
│  127479 │ Data Engineer             │       8337 │ LHH                                         │ Anywhere                   │
│  127480 │ Data Engineer             │     127480 │ Prosum                                      │ Santa Monica, CA           │
│  127481 │ Data Engineer             │       7172 │ Georgia IT, Inc.                            │ Anywhere                   │
│  127482 │ Data Engineer             │     127482 │ West Advanced Technologies (WATI)           │ Sacramento, CA             │
│  127483 │ Senior Data Scientist     │       5336 │ Allied Irish Bank                           │ Dublin, Ireland            │
│  127484 │ Data Engineer             │      19533 │ Altamira                                    │ Arlington, VA              │
│  127485 │ Data Engineer             │      17936 │ The Mom Project                             │ Beaverton, OR              │
│  127486 │ Data Scientist            │     127486 │ Asseco PST                                  │ Portugal                   │
│  127487 │ Data Scientist            │      34789 │ Randstad Portugal                           │ Lisbon, Portugal           │
│  127488 │ Business Analyst          │       8877 │ Olisipo                                     │ Lisbon, Portugal           │
│  127489 │ Data Analyst              │     127489 │ Rwc IT                                      │ Anywhere                   │
│  127490 │ Data Analyst              │     127490 │ mrosupply                                   │ Argentina                  │
│  127491 │ Data Scientist            │       5548 │ Accenture                                   │ Buenos Aires, Argentina    │
│  127492 │ Data Scientist            │       6383 │ Nestlé                                      │ Buenos Aires, Argentina    │
│     ·   │       ·                   │         ·  │   ·                                         │    ·                       │
│     ·   │       ·                   │         ·  │   ·                                         │    ·                       │
│     ·   │       ·                   │         ·  │   ·                                         │    ·                       │
│ 1046334 │ Data Engineer             │       6366 │ Apex Systems                                │ Anywhere                   │
│ 1046335 │ Data Engineer             │    1046335 │ Delta Dental of Washington                  │ Spokane, WA                │
│ 1046336 │ Data Engineer             │       4656 │ Tata Consultancy Services                   │ Sunnyvale, CA              │
│ 1046337 │ Data Engineer             │       4988 │ Motion Recruitment                          │ Anywhere                   │
│ 1046338 │ Senior Data Engineer      │    1046338 │ Alt                                         │ Anywhere                   │
│ 1046339 │ Data Engineer             │     656256 │ SightSpectrum                               │ Elkridge, MD               │
│ 1046340 │ Senior Data Engineer      │     113609 │ Agile Tech Labs                             │ Detroit, MI                │
│ 1046341 │ Data Engineer             │     908503 │ HatchPros                                   │ Jersey City, NJ            │
│ 1046342 │ Data Engineer             │      34112 │ Envision Technology Solutions               │ McLean, VA                 │
│ 1046343 │ Machine Learning Engineer │      23720 │ Menhir Financial                            │ Anywhere                   │
│ 1046344 │ Data Scientist            │       5558 │ NEORIS                                      │ Peru                       │
│ 1046345 │ Data Scientist            │    1046345 │ T D Newton                                  │ Mumbai, Maharashtra, India │
│ 1046346 │ Data Analyst              │     580173 │ Cedeo                                       │ Tremblay-en-France, France │
│ 1046347 │ Data Scientist            │       5527 │ Free-Work (ex Freelance-info Carriere-info) │ Paris, France              │
│ 1046348 │ Data Scientist            │    1046348 │ CVM Data Sciences                           │ Toronto, ON, Canada        │
│ 1046349 │ Machine Learning Engineer │    1046349 │ Limitless Staffing                          │ Toronto, ON, Canada        │
│ 1046350 │ Machine Learning Engineer │      32775 │ Hopper                                      │ Anywhere                   │
│ 1046351 │ Data Scientist            │     173276 │ Jooble                                      │ London, United Kingdom     │
│ 1046352 │ Senior Data Scientist     │     173276 │ Jooble                                      │ London, United Kingdom     │
│ 1046353 │ Data Engineer             │      64405 │ Ashdown Group                               │ Surbiton, UK               │
└─────────┴───────────────────────────┴────────────┴─────────────────────────────────────────────┴────────────────────────────┘
  1.62 million rows (40 shown, 1615930 total)                    use .last to show entire result                    5 columns

SELECT 
    jpf.job_id,
    jpf.job_title_short,
    cd.company_id,
    cd.name AS company_name,
    jpf.job_Location
FROM job_postings_fact AS jpf 
INNER JOIN company_dim AS cd 
    ON jpf.company_id = cd.company_id; 

(TERMINAL)
┌────────┬───────────────────────┬────────────┬─────────────────────────────────────┬──────────────────────┐
│ job_id │    job_title_short    │ company_id │            company_name             │     job_location     │
│ int32  │        varchar        │   int32    │               varchar               │       varchar        │
├────────┼───────────────────────┼────────────┼─────────────────────────────────────┼──────────────────────┤
│   4593 │ Data Analyst          │       4593 │ Metasys Technologies                │ New York, NY         │
│   4594 │ Data Analyst          │       4594 │ Guidehouse                          │ Washington, DC       │
│   4595 │ Data Analyst          │       4595 │ Protask                             │ Fairfax, VA          │
│   4596 │ Senior Data Analyst   │       4596 │ Atria Wealth Solutions              │ Worcester, MA        │
│   4597 │ Data Analyst          │       4597 │ ICONMA, LLC                         │ Sunnyvale, CA        │
│   4598 │ Data Analyst          │       4598 │ Aquent                              │ Torrance, CA         │
│   4599 │ Data Analyst          │       4599 │ Adyen                               │ San Francisco, CA    │
│   4600 │ Data Analyst          │       4600 │ Albertsons Companies                │ Pleasanton, CA       │
│   4601 │ Senior Data Analyst   │       4601 │ Panda Restaurant Group              │ Rosemead, CA         │
│   4602 │ Business Analyst      │       4602 │ Diverse Lynx                        │ Thousand Oaks, CA    │
│   4603 │ Data Analyst          │       4603 │ Range Generation Next LLC           │ Vandenberg AFB, CA   │
│   4604 │ Data Analyst          │       4604 │ Stanford University Lee Lab         │ Stanford, CA         │
│   4605 │ Data Analyst          │       4605 │ CYNET SYSTEMS                       │ Irvine, CA           │
│   4606 │ Data Analyst          │       4606 │ Trident Consulting                  │ San Jose, CA         │
│   4607 │ Data Analyst          │       4607 │ EDI Staffing                        │ Fullerton, CA        │
│   4608 │ Data Analyst          │       4608 │ Workway                             │ Pasadena, CA         │
│   4609 │ Data Analyst          │       4609 │ Omega Solutions                     │ Santa Clara, CA      │
│   4610 │ Data Analyst          │       4610 │ ByteDance                           │ San Francisco, CA    │
│   4611 │ Data Analyst          │       4611 │ Tekfortune Inc.                     │ Sunnyvale, CA        │
│   4612 │ Data Analyst          │       4612 │ VLink Inc.                          │ Los Angeles, CA      │
│     ·  │      ·                │         ·  │     ·                               │      ·               │
│     ·  │      ·                │         ·  │     ·                               │      ·               │
│     ·  │      ·                │         ·  │     ·                               │      ·               │
│ 471795 │ Data Scientist        │      73054 │ Chicago Public Schools              │ Chicago, IL          │
│ 471796 │ Business Analyst      │      73054 │ Chicago Public Schools              │ Chicago, IL          │
│ 471797 │ Senior Data Analyst   │       6584 │ Leidos                              │ Fairview Heights, IL │
│ 471798 │ Senior Data Analyst   │     471798 │ Kronos Incorporated                 │ Weston, FL           │
│ 471799 │ Business Analyst      │      15858 │ Franklin Templeton                  │ Fort Lauderdale, FL  │
│ 471800 │ Business Analyst      │     471800 │ Terumo Aortic                       │ Sunrise, FL          │
│ 471801 │ Data Scientist        │       6104 │ Spotify                             │ New York, NY         │
│ 471802 │ Data Scientist        │       6104 │ Spotify                             │ New York, NY         │
│ 471803 │ Data Scientist        │       4867 │ Harnham                             │ New York, NY         │
│ 471804 │ Data Scientist        │      20802 │ Sanofi U.S.                         │ Bridgewater, NJ      │
│ 471805 │ Data Scientist        │       6074 │ Booz Allen Hamilton                 │ Arlington, VA        │
│ 471806 │ Data Scientist        │       6074 │ Booz Allen Hamilton                 │ Chantilly, VA        │
│ 471807 │ Data Scientist        │       4832 │ Ford Motor Company                  │ Dearborn, MI         │
│ 471808 │ Data Scientist        │      17729 │ Glocomms                            │ San Francisco, CA    │
│ 471809 │ Data Scientist        │     186668 │ Tik Tok                             │ San Jose, CA         │
│ 471810 │ Data Scientist        │     289986 │ Locke Solutions                     │ Houston, TX          │
│ 471811 │ Data Scientist        │      95691 │ The Georgia Tech Research Institute │ Dayton, OH           │
│ 471812 │ Data Scientist        │     101468 │ Axient                              │ Huntsville, AL       │
│ 471813 │ Senior Data Scientist │     383752 │ Spanx                               │ Atlanta, GA          │
│ 471814 │ Senior Data Scientist │      84131 │ Lockheed Martin Corporation         │ Fayetteville, NC     │
└────────┴───────────────────────┴────────────┴─────────────────────────────────────┴──────────────────────┘
  1.62 million rows (40 shown, 1615930 total)          use .last to show entire result           5 columns

SELECT 
    jpf.job_id,
    jpf.job_title_short,
    cd.company_id,
    cd.name AS company_name,
    jpf.job_Location
FROM job_postings_fact AS jpf 
FULL OUTER JOIN company_dim AS cd 
    ON jpf.company_id = cd.company_id; 

(TERMINAL)  
┌─────────┬───────────────────────────┬────────────┬─────────────────────────────────────────────┬────────────────────────────────────────────┐
│ job_id  │      job_title_short      │ company_id │                company_name                 │                job_location                │
│  int32  │          varchar          │   int32    │                   varchar                   │                  varchar                   │
├─────────┼───────────────────────────┼────────────┼─────────────────────────────────────────────┼────────────────────────────────────────────┤
│  348935 │ Data Scientist            │      16825 │ Curate Partners                             │ Anywhere                                   │
│  348936 │ Senior Data Scientist     │       6242 │ Salesforce                                  │ Atlanta, GA                                │
│  348937 │ Data Engineer             │      16050 │ Enterprise Solutions Inc.                   │ Jersey City, NJ                            │
│  348938 │ Data Engineer             │     127480 │ Prosum                                      │ Anywhere                                   │
│  348939 │ Senior Data Engineer      │     344367 │ Oreva Technologies, Inc.                    │ Anywhere                                   │
│  348940 │ Data Engineer             │     127480 │ Prosum                                      │ Newton, MA                                 │
│  348941 │ Senior Data Scientist     │       6249 │ Visa                                        │ Bengaluru, Karnataka, India                │
│  348942 │ Data Engineer             │     112273 │ GlobalLogic Technologies Pvt Ltd            │ Noida, Uttar Pradesh, India                │
│  348943 │ Data Analyst              │     278932 │ Emergitel                                   │ Canada                                     │
│  348944 │ Data Engineer             │       5386 │ CGI                                         │ Anywhere                                   │
│  348945 │ Data Engineer             │      98019 │ Collabera Technologies Private Limited Inc. │ Mandaluyong, Metro Manila, Philippines     │
│  348946 │ Data Analyst              │      54246 │ United Overseas Bank Limited                │ Kuala Lumpur, Federal Territory of Kuala … │
│  348947 │ Data Engineer             │     348947 │ ADQA México                                 │ Mexico City, CDMX, Mexico                  │
│  348948 │ Senior Data Engineer      │      86962 │ MIcompany                                   │ Amsterdam, Netherlands                     │
│  348949 │ Data Engineer             │     348949 │ BIGorillas                                  │ Utrecht, Netherlands                       │
│  348950 │ Data Scientist            │      36462 │ freenet DLS GmbH                            │ Hamburg, Germany                           │
│  348951 │ Data Scientist            │     348951 │ Fraunhofer Gesellschaft                     │ Sankt Augustin, Germany                    │
│  348952 │ Data Engineer             │       5915 │ EPAM Systems                                │ Germany                                    │
│  348953 │ Senior Data Analyst       │       9771 │ Quantium                                    │ Johannesburg, South Africa                 │
│  348954 │ Data Analyst              │     348954 │ A2MAC1 - Decode the future                  │ Boulogne-Billancourt, France               │
│     ·   │      ·                    │        ·   │          ·                                  │              ·                             │
│     ·   │      ·                    │        ·   │          ·                                  │              ·                             │
│     ·   │      ·                    │        ·   │          ·                                  │              ·                             │
│ 1275954 │ Data Engineer             │    1245882 │ Skyline Enterprises                         │ Bathsheba, Saint Joseph Barbados           │
│ 1275955 │ Machine Learning Engineer │      45358 │ FM Global                                   │ North Providence, RI                       │
│ 1275956 │ Data Engineer             │      34577 │ INSPYR Solutions                            │ Seattle, WA                                │
│ 1275957 │ Software Engineer         │     675794 │ Hitachi Ltd.                                │ India                                      │
│ 1275958 │ Software Engineer         │     675794 │ Hitachi Ltd.                                │ India                                      │
│ 1275959 │ Senior Data Engineer      │      10069 │ Luxoft                                      │ New Delhi, Delhi, India                    │
│ 1275960 │ Data Engineer             │      11743 │ Photon                                      │ Bengaluru, Karnataka, India                │
│ 1275961 │ Data Engineer             │       5548 │ Accenture                                   │ Bengaluru, Karnataka, India                │
│ 1275962 │ Data Engineer             │      11743 │ Photon                                      │ Bengaluru, Karnataka, India                │
│ 1275963 │ Data Engineer             │       5548 │ Accenture                                   │ Bengaluru, Karnataka, India                │
│ 1275964 │ Senior Data Engineer      │      10069 │ Luxoft                                      │ New Delhi, Delhi, India                    │
│ 1275965 │ Data Engineer             │      14843 │ Seventh Contact Hiring Solutions            │ Anywhere                                   │
│ 1275966 │ Data Engineer             │      13338 │ Mastercard                                  │ Pune, Maharashtra, India                   │
│ 1275967 │ Data Engineer             │      13338 │ Mastercard                                  │ Pune, Maharashtra, India                   │
│ 1275968 │ Data Engineer             │      14843 │ Seventh Contact Hiring Solutions            │ Anywhere                                   │
│ 1275969 │ Business Analyst          │       5297 │ Snowflake                                   │ Mumbai, Maharashtra, India                 │
│ 1275970 │ Data Analyst              │     662746 │ BMG Outsourcing                             │ Angeles, Pampanga, Philippines             │
│ 1275971 │ Data Analyst              │      62913 │ JK Network Services                         │ Pasay, Metro Manila, Philippines           │
│ 1275972 │ Data Analyst              │       5817 │ Shell                                       │ Makati, Metro Manila, Philippines          │
│ 1275973 │ Data Analyst              │     893630 │ MSCI Careers                                │ Manila, Metro Manila, Philippines          │
└─────────┴───────────────────────────┴────────────┴─────────────────────────────────────────────┴────────────────────────────────────────────┘
  1.62 million rows (40 shown, 1615930 total)                            use .last to show entire result                            5 columns

SELECT 
    jpf.job_id,
    jpf.job_title_short,
    sjd.skill_id,
    sd.skills
FROM job_postings_fact AS jpf
LEFT JOIN skills_job_dim AS sjd 
    ON jpf.job_id = sjd.job_id
LEFT JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id
LIMIT 10;

(TERMINAL)
┌────────┬─────────────────────┬──────────┬─────────┐
│ job_id │   job_title_short   │ skill_id │ skills  │
│ int32  │       varchar       │  int32   │ varchar │
├────────┼─────────────────────┼──────────┼─────────┤
│   4593 │ Data Analyst        │        0 │ sql     │
│   4594 │ Data Analyst        │        0 │ sql     │
│   4594 │ Data Analyst        │        1 │ python  │
│   4594 │ Data Analyst        │        2 │ r       │
│   4595 │ Data Analyst        │        0 │ sql     │
│   4596 │ Senior Data Analyst │        0 │ sql     │
│   4597 │ Data Analyst        │        0 │ sql     │
│   4597 │ Data Analyst        │        1 │ python  │
│   4599 │ Data Analyst        │        2 │ r       │
│   4599 │ Data Analyst        │        1 │ python  │
└────────┴─────────────────────┴──────────┴─────────┘
  10 rows                                 4 columns

SELECT 
    jpf.job_id,
    jpf.job_title_short,
    sjd.skill_id,
    sd.skills
FROM job_postings_fact AS jpf
LEFT JOIN skills_job_dim AS sjd 
    ON jpf.job_id = sjd.job_id
LEFT JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id;

(TERMINAL)
────────┬──────────────────────┬──────────┬─────────┐
│ job_id │   job_title_short    │ skill_id │ skills  │
│ int32  │       varchar        │  int32   │ varchar │
├────────┼──────────────────────┼──────────┼─────────┤
│   4593 │ Data Analyst         │        0 │ sql     │
│   4594 │ Data Analyst         │        0 │ sql     │
│   4594 │ Data Analyst         │        1 │ python  │
│   4594 │ Data Analyst         │        2 │ r       │
│   4595 │ Data Analyst         │        0 │ sql     │
│   4596 │ Senior Data Analyst  │        0 │ sql     │
│   4597 │ Data Analyst         │        0 │ sql     │
│   4597 │ Data Analyst         │        1 │ python  │
│   4599 │ Data Analyst         │        2 │ r       │
│   4599 │ Data Analyst         │        1 │ python  │
│   4599 │ Data Analyst         │        0 │ sql     │
│   4600 │ Data Analyst         │        0 │ sql     │
│   4600 │ Data Analyst         │        1 │ python  │
│   4600 │ Data Analyst         │        2 │ r       │
│   4604 │ Data Analyst         │        3 │ go      │
│   4604 │ Data Analyst         │        1 │ python  │
│   4604 │ Data Analyst         │        4 │ matlab  │
│   4607 │ Data Analyst         │        0 │ sql     │
│   4607 │ Data Analyst         │        5 │ crystal │
│   4610 │ Data Analyst         │        0 │ sql     │
│     ·  │      ·               │        · │  ·      │
│     ·  │      ·               │        · │  ·      │
│     ·  │      ·               │        · │  ·      │
│ 224089 │ Data Analyst         │     NULL │ NULL    │
│ 224122 │ Cloud Engineer       │     NULL │ NULL    │
│ 224294 │ Data Scientist       │     NULL │ NULL    │
│ 224317 │ Senior Data Engineer │     NULL │ NULL    │
│ 224352 │ Data Scientist       │     NULL │ NULL    │
│ 224362 │ Data Analyst         │     NULL │ NULL    │
│ 224507 │ Data Scientist       │     NULL │ NULL    │
│ 224633 │ Business Analyst     │     NULL │ NULL    │
│ 224680 │ Data Analyst         │     NULL │ NULL    │
│ 224701 │ Data Scientist       │     NULL │ NULL    │
│ 224758 │ Data Scientist       │     NULL │ NULL    │
│ 224997 │ Data Engineer        │     NULL │ NULL    │
│ 225052 │ Data Scientist       │     NULL │ NULL    │
│ 225104 │ Data Analyst         │     NULL │ NULL    │
│ 225145 │ Data Engineer        │     NULL │ NULL    │
│ 225225 │ Business Analyst     │     NULL │ NULL    │
│ 225374 │ Data Analyst         │     NULL │ NULL    │
│ 225445 │ Data Engineer        │     NULL │ NULL    │
│ 225627 │ Data Engineer        │     NULL │ NULL    │
│ 225994 │ Cloud Engineer       │     NULL │ NULL    │
└────────┴──────────────────────┴──────────┴─────────┘
  7.48 million rows                        4 columns
  40 shown                             7478801 total

SELECT 
    jpf.job_id,
    jpf.job_title_short,
    sjd.skill_id,
    sd.skills
FROM job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd 
    ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id;

(TERMINAL)
┌─────────┬──────────────────────┬──────────┬────────────┐
│ job_id  │   job_title_short    │ skill_id │   skills   │
│  int32  │       varchar        │  int32   │  varchar   │
├─────────┼──────────────────────┼──────────┼────────────┤
│    4593 │ Data Analyst         │        0 │ sql        │
│    4594 │ Data Analyst         │        0 │ sql        │
│    4594 │ Data Analyst         │        1 │ python     │
│    4594 │ Data Analyst         │        2 │ r          │
│    4595 │ Data Analyst         │        0 │ sql        │
│    4596 │ Senior Data Analyst  │        0 │ sql        │
│    4597 │ Data Analyst         │        0 │ sql        │
│    4597 │ Data Analyst         │        1 │ python     │
│    4599 │ Data Analyst         │        2 │ r          │
│    4599 │ Data Analyst         │        1 │ python     │
│    4599 │ Data Analyst         │        0 │ sql        │
│    4600 │ Data Analyst         │        0 │ sql        │
│    4600 │ Data Analyst         │        1 │ python     │
│    4600 │ Data Analyst         │        2 │ r          │
│    4604 │ Data Analyst         │        3 │ go         │
│    4604 │ Data Analyst         │        1 │ python     │
│    4604 │ Data Analyst         │        4 │ matlab     │
│    4607 │ Data Analyst         │        0 │ sql        │
│    4607 │ Data Analyst         │        5 │ crystal    │
│    4610 │ Data Analyst         │        0 │ sql        │
│      ·  │      ·               │        · │  ·         │
│      ·  │      ·               │        · │  ·         │
│      ·  │      ·               │        · │  ·         │
│ 1274222 │ Data Engineer        │      234 │ confluence │
│ 1274225 │ Data Engineer        │      233 │ jira       │
│ 1274225 │ Data Engineer        │      234 │ confluence │
│ 1274295 │ Data Engineer        │      233 │ jira       │
│ 1274298 │ Data Engineer        │      233 │ jira       │
│ 1274329 │ Data Engineer        │      237 │ airtable   │
│ 1274333 │ Data Engineer        │      237 │ airtable   │
│ 1274369 │ Senior Data Engineer │      233 │ jira       │
│ 1274369 │ Senior Data Engineer │      234 │ confluence │
│ 1274370 │ Senior Data Engineer │      233 │ jira       │
│ 1274370 │ Senior Data Engineer │      234 │ confluence │
│ 1274392 │ Data Engineer        │      233 │ jira       │
│ 1274392 │ Data Engineer        │      234 │ confluence │
│ 1274443 │ Data Analyst         │      235 │ planner    │
│ 1274447 │ Data Analyst         │      235 │ planner    │
│ 1274453 │ Data Scientist       │      233 │ jira       │
│ 1274453 │ Data Scientist       │      240 │ asana      │
│ 1274511 │ Data Analyst         │      239 │ trello     │
│ 1274512 │ Business Analyst     │      240 │ asana      │
│ 1274563 │ Data Engineer        │      233 │ jira       │
└─────────┴──────────────────────┴──────────┴────────────┘
  7.19 million rows (40 shown, 7193426 total)  4 columns
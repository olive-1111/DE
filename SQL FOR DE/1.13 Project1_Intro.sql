SELECT DISTINCT
    job_title_short,
    job_country
FROM 
    job_postings_fact;

(TERMINAL)

┌───────────────────────────┬───────────────────────────────────┐
│      job_title_short      │            job_country            │
│          varchar          │              varchar              │
├───────────────────────────┼───────────────────────────────────┤
│ Senior Data Scientist     │ Italy                             │
│ Data Scientist            │ Thailand                          │
│ Data Scientist            │ Singapore                         │
│ Machine Learning Engineer │ Costa Rica                        │
│ Data Scientist            │ Portugal                          │
│ Data Scientist            │ Sweden                            │
│ Senior Data Scientist     │ Brazil                            │
│ Senior Data Analyst       │ Australia                         │
│ Data Engineer             │ Israel                            │
│ Data Engineer             │ Switzerland                       │
│ Data Analyst              │ Macedonia (FYROM)                 │
│ Data Scientist            │ Romania                           │
│ Machine Learning Engineer │ Mexico                            │
│ Data Analyst              │ Zimbabwe                          │
│ Business Analyst          │ Egypt                             │
│ Senior Data Scientist     │ Sudan                             │
│ Machine Learning Engineer │ Spain                             │
│ Senior Data Engineer      │ Serbia                            │
│ Data Analyst              │ Austria                           │
│ Data Scientist            │ Bulgaria                          │
│       ·                   │    ·                              │
│       ·                   │    ·                              │
│       ·                   │    ·                              │
│ Machine Learning Engineer │ Jamaica                           │
│ Senior Data Engineer      │ Congo, Democratic Republic of the │
│ Cloud Engineer            │ Benin                             │
│ Machine Learning Engineer │ Guatemala                         │
│ Data Engineer             │ Réunion                           │
│ Machine Learning Engineer │ Senegal                           │
│ Data Engineer             │ Gambia                            │
│ Senior Data Engineer      │ Botswana                          │
│ Cloud Engineer            │ Bosnia and Herzegovina            │
│ Senior Data Engineer      │ Burkina Faso                      │
│ Senior Data Scientist     │ Barbados                          │
│ Business Analyst          │ Lesotho                           │
│ Senior Data Scientist     │ Kyrgyzstan                        │
│ Machine Learning Engineer │ Côte d'Ivoire                     │
│ Business Analyst          │ Benin                             │
│ Senior Data Engineer      │ Guyana                            │
│ Senior Data Engineer      │ Mongolia                          │
│ Machine Learning Engineer │ Togo                              │
│ Machine Learning Engineer │ Cayman Islands                    │
│ Machine Learning Engineer │ Northern Mariana Islands          │
└───────────────────────────┴───────────────────────────────────┘
  1565 rows (40 shown)                                2 columns

SELECT DISTINCT
    job_country
FROM 
    job_postings_fact;

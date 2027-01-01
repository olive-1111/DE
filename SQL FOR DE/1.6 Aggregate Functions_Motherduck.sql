SELECT 
  COUNT (*)
FROM 
  job_postings_fact

   1615930

  SELECT 
  COUNT (*)
FROM 
  job_postings_fact
WHERE 
  job_title_short = 'Data Engineer'

  1615930

  SELECT 
  COUNT (salary_year_avg)
FROM 
  job_postings_fact
WHERE 
  job_title_short = 'Data Engineer'

  10551

  SELECT 
  COUNT (DISTINCT job_title_short)
FROM 
  job_postings_fact

  10

  SELECT 
  SUM(salary_year_avg)
FROM 
  job_postings_fact

  6316436155.609375

  SELECT 
  SUM(salary_year_avg) / COUNT(salary_year_avg)
FROM 
  job_postings_fact

  123788.58142141996

SELECT 
  SUM(salary_year_avg) / COUNT(salary_year_avg),
  AVG(salary_year_avg)
FROM 
  job_postings_fact

  SUM(salary_year_avg) / COUNT(salary_year_avg)                              AVG(salary_year_avg)
             123788.58142141996	                                              123788.58142141996

SELECT 
  job_country,
  AVG(salary_year_avg)
FROM
  job_postings_fact
GROUP BY 
  job_country
ORDER BY
  AVG(salary_year_avg) DESC 

job_country                     AVG(salary_year_avg)
Panama	                        279012.57352941175
Belarus                                  	272500
Congo, Democratic Republic of the	229676.47727272726
Curaçao	                                   228000
Northern Mariana Islands	             220271.75
Somalia	212000
Russia	200778
Mali	194375
Bahamas	190077.4659090909
Barbados	183381.66666666666
	165383.34677419355
Cayman Islands	162142.85714285713
Guadeloupe	159033.33333333334
Malawi	155129.26923076922
Palestine	152950
Côte d'Ivoire	147500
Jamaica	147030
Czechia	144919.723880597
Guyana	144285.7142857143
Namibia	142107.14285714287
Guam	140314.0497485632
Canada	135600.4049376235
Sudan	134167.41171064982
U.S. Virgin Islands	131178.67987175708
Laos	127500
Japan	126821.21052631579
United States	125925.2543025391
Australia	124249.46674502212
Mexico	123669.31962025317
Dominican Republic	123487.5
South Korea	123386.43292682926
Suriname	122949.16294642857
Trinidad and Tobago	120765.72222222222
Brazil	115350.93150684932
Saudi Arabia	114827.5
Portugal	114706.20394736843
Ireland	114448.69444444444
Moldova	114000
Germany	113503.37463556851
Albania	112976.25
Norway	112734.10714285714
Singapore	112581.08280254777
Costa Rica	112435.25438596492
Guatemala	112333.33333333333
Croatia	111652.84
Netherlands	111468.1875
Bulgaria	111362.6914893617
Macedonia (FYROM)	111296.875
United Kingdom	111259.16959064327
Sweden	110176.34939759035

SELECT 
  job_country,
  job_title_short,
  AVG(salary_year_avg) AS avg_salary
FROM
  job_postings_fact
GROUP BY 
  job_country, 
  job_title_short
ORDER BY
  avg_salary DESC 

job_country    job_title_short          avg_salary
Belarus     	Data Analyst	        400000
Panama	        Data Engineer	        383573.6842105263
South Africa	Senior Data Scientist	328709.125
Russia	        Data Scientist	        285000
Russia	        Cloud Engineer	        280000
Cayman Islands	Machine Learning Engineer	275000
Northern Mariana Islands	Machine Learning Engineer	275000
Congo, Democratic Republic of the	Software Engineer	275000
Barbados	Senior Data Scientist	270000
Guyana	Business Analyst	264000
Curaçao	Business Analyst	264000
Jamaica	Data Engineer	264000
Panama	Data Scientist	260900
Malawi	Data Engineer	240895
Guadeloupe	Software Engineer	240833.33333333334
Russia	Software Engineer	240000
Czechia	Senior Data Engineer	239433.33333333334
Indonesia	Software Engineer	232600
Cayman Islands	Cloud Engineer	230000
Cayman Islands	Software Engineer	230000
Somalia	Business Analyst	229000
Palestine	Software Engineer	227500
Bahamas	Machine Learning Engineer	225500
Cayman Islands	Data Scientist	225000
Jamaica	Data Scientist	225000
Guadeloupe	Machine Learning Engineer	225000
Dominican Republic	Software Engineer	225000
	Machine Learning Engineer	224166.66666666666
Bahamas	Data Engineer	219405.5
Barbados	Software Engineer	215000
Ecuador	Senior Data Engineer	214000
Barbados	Machine Learning Engineer	210000
Russia	Business Analyst	207500
Dominican Republic	Cloud Engineer	207500
Bahamas	Software Engineer	207423.07692307694
Colombia	Machine Learning Engineer	207250
Puerto Rico	Senior Data Scientist	204333.33333333334
Uruguay	Data Scientist	202500
Northern Mariana Islands	Data Scientist	202029
Argentina	Cloud Engineer	200750
Malta	Machine Learning Engineer	200000
Mali	Machine Learning Engineer	200000
Trinidad and Tobago	Software Engineer	200000
	Software Engineer	198709.4375
Somalia	Software Engineer	195000
Zimbabwe	Software Engineer	195000
South Korea	Data Engineer	194375
Slovenia	Data Analyst	192000
Papua New Guinea	Senior Data Engineer	192000
Albania	Data Engineer	192000

SELECT 
  job_country,
  job_title_short,
  MIN(salary_year_avg) AS min_salary,
  AVG(salary_year_avg) AS avg_salary,
  MAX(salary_year_avg) AS max_salary 
FROM
  job_postings_fact
GROUP BY 
  job_country, 
  job_title_short
ORDER BY
  avg_salary DESC 

job_country  job_title_short  min_salary    avg_salary   max_salary
Belarus     	Data Analyst	400000	     400000     	400000
Panama	        Data Engineer	120250	383573.6842105263	445000
South Africa	Senior Data Scientist	96215.5	328709.125	890000
Russia	      Data Scientist	250000	      285000	    320000
Russia	      Cloud Engineer	280000	      280000	    280000
Congo   	Software Engineer	275000	      275000	    275000
Northern Mariana Islands	Machine Learning Engineer	275000	275000	275000
Cayman Islands	Machine Learning Engineer	275000	275000	275000
Barbados	Senior Data Scientist	270000	270000	270000
Guyana	Business Analyst	264000	264000	264000
Curaçao	Business Analyst	264000	264000	264000
Jamaica	Data Engineer	264000	264000	264000
Panama	Data Scientist	76800	260900	445000
Malawi	Data Engineer	240895	240895	240895
Guadeloupe	Software Engineer	202500	240833.33333333334	270000
Russia	Software Engineer	160000	240000	320000
Czechia	Senior Data Engineer	89100	239433.33333333334	800000
Indonesia	Software Engineer	123000	232600	260000
Cayman Islands	Cloud Engineer	230000	230000	230000
Cayman Islands	Software Engineer	230000	230000	230000
Somalia	Business Analyst	229000	229000	229000
Palestine	Software Engineer	227500	227500	227500
Bahamas	Machine Learning Engineer	170000	225500	275000
Cayman Islands	Data Scientist	225000	225000	225000
Dominican Republic	Software Engineer	225000	225000	225000
Guadeloupe	Machine Learning Engineer	225000	225000	225000
Jamaica	Data Scientist	225000	225000	225000
	Machine Learning Engineer	210000	224166.66666666666	275000
Bahamas	Data Engineer	208114	219405.5	284016
Barbados	Software Engineer	205000	215000	220000
Ecuador	Senior Data Engineer	214000	214000	214000
Barbados	Machine Learning Engineer	210000	210000	210000
Dominican Republic	Cloud Engineer	207500	207500	207500
Russia	Business Analyst	25000	207500	390000
Bahamas	Software Engineer	145000	207423.07692307694	250000
Colombia	Machine Learning Engineer	166000	207250	249000
Puerto Rico	Senior Data Scientist	90000	204333.33333333334	375000
Uruguay	Data Scientist	202500	202500	202500
Northern Mariana Islands	Data Scientist	202029	202029	202029
Argentina	Cloud Engineer	197500	200750	204000
Malta	Machine Learning Engineer	200000	200000	200000
Trinidad and Tobago	Software Engineer	200000	200000	200000
Mali	Machine Learning Engineer	160000	200000	220000
	Software Engineer	90000	198709.4375	270000
Zimbabwe	Software Engineer	195000	195000	195000
Somalia	Software Engineer	195000	195000	195000
South Korea	Data Engineer	64800	194375	445000
Albania	Data Engineer	192000	192000	192000
Papua New Guinea	Senior Data Engineer	192000	192000	192000
Curaçao	Software Engineer	192000	192000	192000

  SELECT 
  job_title_short,
  AVG(salary_year_avg) AS avg_salary,
  MEDIAN(salary_year_avg) AS median_salary,
  MAX(salary_year_avg) AS max_salary 
FROM
  job_postings_fact
GROUP BY 
  job_title_short
ORDER BY
  avg_salary DESC 

job_title_short            avg_salary         median_salary   max_salary
Senior Data Scientist	156390.76072875268	     156500     	890000
Senior Data Engineer	149222.25039026805	     147500     	800000
Software Engineer	    141513.2694569867	     144000	        425000
Machine Learning Engineer	137331.7497598857	 135000	        875000
Data Engineer	        134867.11449966236	    130000	        640000
Data Scientist	        134324.05013149753	        125320	    960000
Cloud Engineer	      122463.74657534246	        120000	    305000
Senior Data Analyst	  115799.54319535152	        110000	    425000
Business Analyst	  98660.39627134302	        91575	        390000
Data Analyst	      93223.1844804113	        90000	        650000

  SELECT 
  job_title_short,
  AVG(salary_year_avg) AS avg_salary,
  MEDIAN(salary_year_avg) AS median_salary,
  MAX(salary_year_avg) AS max_salary 
FROM
  job_postings_fact
GROUP BY 
  job_title_short
HAVING 
  MEDIAN(salary_year_avg) > 100000
ORDER BY
  avg_salary DESC 

job_title_short            avg_salary         median_salary   max_salary
Senior Data Scientist	156390.76072875268	    156500	        890000
Senior Data Engineer	149222.25039026805	    147500      	800000
Software Engineer	    141513.2694569867	    144000	        425000
Machine Learning Engineer	137331.7497598857	135000	        875000
Data Engineer	        134867.11449966236	    130000	        640000
Data Scientist	        134324.05013149753	    125320      	960000
Cloud Engineer	        122463.74657534246	    120000	        305000
Senior Data Analyst 	115799.54319535152	    110000	        425000
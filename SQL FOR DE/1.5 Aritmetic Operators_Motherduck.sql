SELECT 
  job_id,
  job_title_short,
  salary_year_avg,
  salary_hour_avg
FROM 
  job_postings_fact
WHERE 
  salary_year_avg IS NOT NULL OR salary_hour_avg IS NOT NULL

job_id  job_title_short    salary_year_avg      salary_hour_avg
4610	Data Analyst		                           20               
4651	Data Scientist	        110000	
4699	Data Engineer	        65000	
4804	Business Analyst	    90000	
4810	Data Analyst	        55000	
4828	Data Scientist		                             20
4833	Data Scientist	        120531	
4846	Data Engineer	        300000	
5089	Data Analyst	        51000	
5123	Data Scientist	        133500	
5321	Data Analyst	        77500	
5325	Data Scientist	        125000	
5326	Data Scientist	        202500	
5330	Data Engineer	        165000	
5333	Senior Data Engineer	105000	
5369	Data Engineer	        175000	
5578	Data Scientist	        175000	
5720	Data Analyst		                            15
6065	Data Analyst		                            35.75
6186	Data Analyst	        81167	
6351	Data Engineer	        165000	
6440	Data Scientist	        113000	
6585	Data Scientist	        129982	
6629	Senior Data Engineer	137150	
7013	Data Analyst	92500	
7228	Data Analyst	                                	36
7415	Data Analyst	                                	55
7494	Data Engineer		                                64.5
8092	Data Scientist		                                20
8231	Data Scientist	52000	
8469	Data Scientist	123500	
8474	Data Engineer	144481.5	
8506	Senior Data Analyst	170000	
8510	Data Scientist	210000	
8637	Data Scientist		20
8643	Data Analyst	90000	
8698	Senior Data Scientist	222589	
8720	Data Engineer	125000	
8830	Data Engineer	125000	

  SELECT 
  job_id,
  job_title_short,
  salary_hour_avg
FROM 
  job_postings_fact
WHERE 
  salary_hour_avg IS NOT NULL

job_id  job_title_short    salary_hour_avg  
4610	Data Analyst	        20
4828	Data Scientist	        20
5720	Data Analyst	        15
6065	Data Analyst	    35.75
7228	Data Analyst	    36
7415	Data Analyst	    55
7494	Data Engineer	    64.5
8092	Data Scientist	    20
8637	Data Scientist	    20
9740	Data Engineer	    25.5
9848	Data Engineer	    70
9905	Data Engineer	    28.5
9935	Data Engineer	    62.5
10108	Senior Data Analyst	    13
10502	Data Analyst	        60
10873	Data Scientist	        55
10949	Data Analyst	        20
11544	Senior Data Analyst	    112.5
11635	Data Engineer	62.5
11636	Data Engineer	65
11734	Data Analyst	72.5
11775	Senior Data Engineer	72.5
11954	Data Analyst	47.5
11962	Data Analyst	39.34999847412109
12065	Data Analyst	31.5
12067	Data Analyst	24.599998474121094
12076	Data Analyst	45
12099	Data Scientist	17.5049991607666
12151	Data Analyst	50
12176	Data Analyst	20.5
12285	Data Analyst	42.5
12291	Data Analyst	22.61000061035156
12429	Data Analyst	30
12459	Data Scientist	52.5
12539	Data Analyst	33.5
12551	Data Analyst	24
12558	Senior Data Analyst	24
12560	Data Analyst	24
12566	Data Analyst	24
12568	Data Analyst	24
12572	Senior Data Analyst	24
12573	Senior Data Analyst	24
12580	Data Analyst	24

  SELECT 
  job_id,
  job_title_short,
  salary_hour_avg * .80 AS salary_hour_min,
  salary_hour_avg,
  salary_hour_avg * 1.2 AS salary_hour_max
FROM 
  job_postings_fact
WHERE 
  salary_hour_avg IS NOT NULL

job_id  job_title_short    salary_hour_min    salary_hour_avg   salary_hour_max 
4610	Data Analyst	        16	                20	            24
4828	Data Scientist	        16	                20	            24
5720	Data Analyst	        12	                15	            18
6065	Data Analyst	       28.6	               35.75	        42.9
7228	Data Analyst	       28.8	                36	          43.199999999999996
7415	Data Analyst	44	55	66
7494	Data Engineer	51.6	64.5	77.39999999999999
8092	Data Scientist	16	20	24
8637	Data Scientist	16	20	24
9740	Data Engineer	20.400000000000002	25.5	30.599999999999998
9848	Data Engineer	56	70	84
9905	Data Engineer	22.8	28.5	34.199999999999996
9935	Data Engineer	50	62.5	75
10108	Senior Data Analyst	10.4	13	15.6
10502	Data Analyst	48	60	72
10873	Data Scientist	44	55	66
10949	Data Analyst	16	20	24
11544	Senior Data Analyst	90	112.5	135
11635	Data Engineer	50	62.5	75
11636	Data Engineer	52	65	78
11734	Data Analyst	58	72.5	87
11775	Senior Data Engineer	58	72.5	87
11954	Data Analyst	38	47.5	57
11962	Data Analyst	31.47999877929687	39.34999847412109	47.2199981689453
12065	Data Analyst	25.200000000000003	31.5	37.8
12067	Data Analyst	19.679998779296877	24.599998474121094	29.51999816894531
12076	Data Analyst	36	45	54
12099	Data Scientist	14.003999328613283	17.5049991607666	21.00599899291992
12151	Data Analyst	40	50	60
12176	Data Analyst	16.400000000000002	20.5	24.599999999999998
12285	Data Analyst	34	42.5	51
12291	Data Analyst	18.08800048828125	22.61000061035156	27.13200073242187
12429	Data Analyst	24	30	36
12459	Data Scientist	42	52.5	63
12539	Data Analyst	26.8	33.5	40.199999999999996
12551	Data Analyst	19.200000000000003	24	28.799999999999997
12558	Senior Data Analyst	19.200000000000003	24	28.799999999999997
12560	Data Analyst	19.200000000000003	24	28.799999999999997
12566	Data Analyst	19.200000000000003	24	28.799999999999997
12568	Data Analyst	19.200000000000003	24	28.799999999999997
12572	Senior Data Analyst	19.200000000000003	24	28.799999999999997
12573	Senior Data Analyst	19.200000000000003	24	28.799999999999997
12580	Data Analyst	19.200000000000003	24	28.799999999999997
12581	Data Analyst	19.200000000000003	24	28.799999999999997
12587	Data Analyst	19.200000000000003	24	28.799999999999997
12591	Data Analyst	19.200000000000003	24	28.799999999999997

  SELECT 
  job_id,
  job_title_short,
  salary_hour_avg,
  salary_year_avg / (52 * 40)  AS hourly_year_salary
FROM 
  job_postings_fact
WHERE 
  salary_year_avg IS NOT NULL OR salary_hour_avg IS NOT NULL 

job_id   job_title_short    salary_hour_avg              hourly_year_salary
4610	Data Analyst	          20	                        NULL
4651	Data Scientist		      NULL                     52.88461538461539
4699	Data Engineer		      NULL                          31.25
4804	Business Analyst		  NULL                       43.26923076923077
4810	Data Analyst		      NULL                       26.442307692307693
4828	Data Scientist	           20                            NULL	
4833	Data Scientist		57.947596153846156
4846	Data Engineer		144.23076923076923
5089	Data Analyst		24.51923076923077
5123	Data Scientist		64.1826923076923
5321	Data Analyst		37.25961538461539
5325	Data Scientist		60.09615384615385
5326	Data Scientist		97.35576923076923
5330	Data Engineer		79.32692307692308
5333	Senior Data Engineer		50.48076923076923
5369	Data Engineer		84.13461538461539
5578	Data Scientist		84.13461538461539
5720	Data Analyst	15	
6065	Data Analyst	35.75	
6186	Data Analyst		39.02259615384615
6351	Data Engineer		79.32692307692308
6440	Data Scientist		54.32692307692308
6585	Data Scientist		62.49134615384615
6629	Senior Data Engineer		65.9375
7013	Data Analyst		44.47115384615385
7228	Data Analyst	36	
7415	Data Analyst	55	
7494	Data Engineer	64.5	
8092	Data Scientist	20	
8231	Data Scientist		25
8469	Data Scientist		59.375
8474	Data Engineer		69.46225961538461
8506	Senior Data Analyst		81.73076923076923
8510	Data Scientist		100.96153846153847
8637	Data Scientist	20	
8643	Data Analyst		43.26923076923077
8698	Senior Data Scientist		107.0139423076923
8720	Data Engineer		60.09615384615385
8830	Data Engineer		60.09615384615385
8841	Data Analyst		49.894711538461536
8844	Senior Data Scientist		84.13461538461539
8853	Data Scientist		68.02884615384616
8857	Senior Data Engineer		58.880048076923075
8968	Data Scientist		72.11538461538461
  
  SELECT 3 % 2
  1
  
  SELECT 10 % 2
  0
  
  SELECT 
  job_id,
  job_title_short,
  salary_year_avg
FROM 
  job_postings_fact
WHERE 
  salary_year_avg IS NOT NULL 

job_id     job_title_short         salary_year_avg
4651	Data Scientist	                110000
4699	Data Engineer	                65000
4804	Business Analyst	            90000
4810	Data Analyst	                55000
4833	Data Scientist              	120531
4846	Data Engineer	                300000
5089	Data Analyst	                51000
5123	Data Scientist              	133500
5321	Data Analyst                	77500
5325	Data Scientist              	125000
5326	Data Scientist              	202500
5330	Data Engineer               	165000
5333	Senior Data Engineer        	105000
5369	Data Engineer	                175000
5578	Data Scientist	                175000
6186	Data Analyst	81167
6351	Data Engineer	165000
6440	Data Scientist	113000
6585	Data Scientist	129982
6629	Senior Data Engineer	137150
7013	Data Analyst	92500
8231	Data Scientist	52000
8469	Data Scientist	123500
8474	Data Engineer	144481.5
8506	Senior Data Analyst	170000
8510	Data Scientist	210000
8643	Data Analyst	90000
8698	Senior Data Scientist	222589
8720	Data Engineer	125000
8830	Data Engineer	125000
8841	Data Analyst	103781
8844	Senior Data Scientist	175000
8853	Data Scientist	141500
8857	Senior Data Engineer	122470.5
8968	Data Scientist	150000
9006	Data Analyst	111202
9059	Data Analyst	100500
9192	Data Scientist	192000
9285	Senior Data Engineer	150000
9311	Data Scientist	375000
9425	Senior Data Analyst	115000
9580	Data Engineer	150000
9586	Data Analyst	125000
9588	Data Analyst	90000
9592	Senior Data Scientist	222589
9597	Data Scientist	175000

  SELECT 
  job_id,
  job_title_short,
  salary_year_avg,
  salary_year_avg % 1000
FROM 
  job_postings_fact
WHERE 
  salary_year_avg IS NOT NULL 

job_id   job_title_short   salary_year_avg       salary_year_avg % 1000
4651	Data Scientist	    110000	                    0
4699	Data Engineer	    65000	                    0
4804	Business Analyst	90000	                    0
4810	Data Analyst	    55000	                    0
4833	Data Scientist	    120531	                    531
4846	Data Engineer	    300000	                    0
5089	Data Analyst	    51000	                    0
5123	Data Scientist	    133500	                    500
5321	Data Analyst	    77500	                    500
5325	Data Scientist	    125000	                     0
5326	Data Scientist	    202500	                    500
5330	Data Engineer	    165000	                     0
5333	Senior Data Engineer	105000	                 0
5369	Data Engineer	175000	0
5578	Data Scientist	175000	0
6186	Data Analyst	81167	167
6351	Data Engineer	165000	0
6440	Data Scientist	113000	0
6585	Data Scientist	129982	982
6629	Senior Data Engineer	137150	150
7013	Data Analyst	92500	500
8231	Data Scientist	52000	0
8469	Data Scientist	123500	500
8474	Data Engineer	144481.5	481.5
8506	Senior Data Analyst	170000	0
8510	Data Scientist	210000	0
8643	Data Analyst	90000	0
8698	Senior Data Scientist	222589	589
8720	Data Engineer	125000	0
8830	Data Engineer	125000	0
8841	Data Analyst	103781	781
8844	Senior Data Scientist	175000	0
8853	Data Scientist	141500	500
8857	Senior Data Engineer	122470.5	470.5
8968	Data Scientist	150000	0
9006	Data Analyst	111202	202
9059	Data Analyst	100500	500
9192	Data Scientist	192000	0
9285	Senior Data Engineer	150000	0
9311	Data Scientist	375000	0
9425	Senior Data Analyst	115000	0
9580	Data Engineer	150000	0
9586	Data Analyst	125000	0

  SELECT 
  job_id,
  job_title_short,
  salary_year_avg,
  salary_year_avg % 1000
FROM 
  job_postings_fact
WHERE 
  salary_year_avg IS NOT NULL 
  AND salary_year_avg % 1000

job_id   job_title_short   salary_year_avg      salary_year_avg % 1000
4833	Data Scientist	    120531	                531
5123	Data Scientist	    133500	                500
5321	Data Analyst	    77500	                500
5326	Data Scientist	    202500	                500
6186	Data Analyst	    81167	                167
6585	Data Scientist	    129982	                982
6629	Senior Data Engineer	137150          	150
7013	Data Analyst	        92500	            500
8469	Data Scientist	        123500	            500
8474	Data Engineer	        144481.5	        481.5
8698	Senior Data Scientist	222589	            589
8841	Data Analyst	         103781	            781
8853	Data Scientist	        141500	            500
8857	Senior Data Engineer	122470.5	        470.5
9006	Data Analyst	        111202	            202
9059	Data Analyst	        100500	            500
9592	Senior Data Scientist	222589	            589
9902	Data Scientist	        101950	            950
9903	Data Analyst	77500	500
9904	Senior Data Engineer	202500	500
9912	Data Scientist	161955.5	955.5
9915	Data Analyst	146100	100
9936	Data Engineer	123600	600
9977	Data Analyst	111202	202
9989	Data Analyst	100500	500
10091	Data Analyst	100500	500
10106	Data Analyst	218500	500
10111	Data Scientist	101950	950
10112	Data Analyst	138615	615
10116	Data Engineer	123600	600
10249	Software Engineer	99150	150
10250	Data Engineer	146100	100
10325	Data Engineer	137320.3125	320.3125
10327	Data Engineer	96760.5	760.5
10329	Business Analyst	87500	500
10335	Data Analyst	111202	202
10340	Data Scientist	202500	500
10354	Software Engineer	79200	200
10361	Senior Data Engineer	56700	700
10377	Data Engineer	98301.5	301.5
10423	Senior Data Scientist	105515	515
10428	Data Analyst	188675	675
10440	Data Scientist	184500	500
10501	Data Analyst	57500	500

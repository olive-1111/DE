SELECT 
  job_id,
  job_title_short,
  job_location, 
  job_via,
  salary_year_avg
FROM 
  job_postings_fact

job_id	job_title_short	job_location	job_via	             salary_year_avg
4593	Data Analyst	New York, NY	via CareerBuilder	
4594	Data Analyst	Washington, DC	via CareerBuilder	
4595	Data Analyst	Fairfax, VA	via CareerBuilder	
4596	Senior Data Analyst	Worcester, MA	via LinkedIn	
4597	Data Analyst	Sunnyvale, CA	via CareerBuilder	
4598	Data Analyst	Torrance, CA	via Recruit.net	
4599	Data Analyst	San Francisco, CA	via Jora	
4600	Data Analyst	Pleasanton, CA	via Recruit.net	
4601	Senior Data Analyst	Rosemead, CA	via Talent.com	
4602	Business Analyst	Thousand Oaks, CA	via CareerBuilder	
4603	Data Analyst	Vandenberg AFB, CA	via Tarta.ai	
4604	Data Analyst	Stanford, CA	via Recruit.net	
4605	Data Analyst	Irvine, CA	via CareerBuilder	
4606	Data Analyst	San Jose, CA	via CareerBuilder	
4607	Data Analyst	Fullerton, CA	via CareerBuilder	
4608	Data Analyst	Pasadena, CA	via CareerBuilder	
4609	Data Analyst	Santa Clara, CA	via CareerBuilder	
4610	Data Analyst	San Francisco, CA	via RectDuty	
4611	Data Analyst	Sunnyvale, CA	via CareerBuilder	
4612	Data Analyst	Los Angeles, CA	via CareerBuilder	
4613	Data Analyst	Fremont, CA	via CareerBuilder	
4614	Data Analyst	Sunnyvale, CA	via CareerBuilder	
4615	Business Analyst	Foster City, CA	via CareerBuilder	
4616	Data Analyst	Dallas, TX	via CareerBuilder	
4617	Data Analyst	Austin, TX	via CareerBuilder	
4618	Data Engineer	Austin, TX	via Mendeley	
4619	Data Analyst	Irving, TX	via CareerBuilder	
4620	Data Analyst	Irving, TX	via Tarta.ai	
4621	Data Analyst	Richardson, TX	via CareerBuilder	
4622	Data Analyst	Austin, TX	via CareerBuilder	
4623	Data Analyst	Dallas, TX	via CareerBuilder	
4624	Data Analyst	San Antonio, TX	via CareerBuilder	
4625	Data Analyst	Austin, TX	via CareerBuilder	
4626	Data Analyst	Austin, TX	via CareerBuilder	
4627	Senior Data Analyst	Chicago, IL	via Mendeley	
4628	Senior Data Analyst	Parnell, IA	via Mendeley	
4629	Data Analyst	West Lafayette, IN	via CareerBuilder	
4630	Business Analyst	Princeton, IN	via CareerBuilder	
4631	Data Analyst	Portage, MI	via Recruit.net	
4632	Data Analyst	Milwaukee, WI	via LinkedIn	
4633	Data Analyst	Palm Beach Gardens, FL	via CareerBuilder	
4634	Senior Data Analyst	Clearwater, FL	via Recruit.net	
4635	Senior Data Engineer	Gainesville, FL	via Talent.com	
4636	Data Analyst	Orlando, FL	via CareerBuilder	
4637	Data Analyst	Orlando, FL	via CareerBuilder	
4638	Data Scientist	New York, NY	via Employee Benefit News Jobs Job Search	
4639	Data Scientist	Anywhere	via CareerBuilder	
4640	Data Scientist	Vienna, VA	via CareerBuilder	
4641	Data Scientist	Washington, DC	via Recruit.net	
4642	Data Scientist	Edison, NJ	via CareerBuilder	
4643	Data Scientist	Raritan, NJ	via CareerBuilder	
4644	Data Scientist	Anywhere	via CareerBuilder	
4645	Senior Data Scientist	Philadelphia, PA	via CareerBuilder	
4646	Data Scientist	Washington, DC	via CareerBuilder	
4647	Data Scientist	Cambridge, MA	via CareerBuilder	
4648	Data Scientist	Irvine, CA	via CareerBuilder	
4649	Data Scientist	San Jose, CA	via CareerBuilder	
4650	Senior Data Scientist	Los Angeles, CA	via Mendeley	
4651	Data Scientist	Calabasas, CA	via Recruit.net	                  110000
4652	Data Scientist	San Francisco, CA	via Karkidi	
4653	Data Scientist	San Francisco, CA	via Mendeley	
4654	Data Scientist	San Francisco, CA	via Mendeley	
4655	Data Scientist	Elk Grove, CA	via CareerBuilder	
4656	Data Engineer	Paris, France	via Recruit.net	
4657	Data Engineer	France	via Jobrapido.com	
4658	Data Engineer	Paris, France	via Jobrapido.com	
4659	Senior Data Engineer	Bois-Colombes, France	via Recruit.net	
4660	Senior Data Analyst	Los Angeles, CA	via Karkidi	
4661	Data Scientist	San Jose, CA	via CareerBuilder	
4662	Senior Data Scientist	Santa Monica, CA	via Karkidi	
4663	Data Scientist	California	via CareerBuilder	
4664	Data Engineer	Strasbourg, France	via Recruit.net	
4665	Data Engineer	France	via Jobrapido.com	
4666	Data Engineer	Paris, France	via Recruit.net	
4667	Data Scientist	ÃŽle-de-France, France	via Recruit.net	
4668	Data Engineer	Paris, France	via Talent.com	
4669	Data Scientist	Remote, OR	via CareerBuilder	
4670	Data Engineer	Paris, France	via Recruit.net	
4671	Data Scientist	Oregon	via Recruit.net	
4672	Data Scientist	Lehi, UT	via Karkidi	
4673	Data Scientist	Anywhere	via Recruit.net	
4674	Data Analyst	Pakistan	via Laimoon.com	
4675	Data Scientist	Dallas, TX	via CareerBuilder	
4676	Data Scientist	United States	via WJTV Jobs	
4677	Business Analyst	Copenhagen, Denmark	via BeBee	
4678	Data Scientist	HillerÃ¸d, Denmark	via BeBee	
4679	Data Scientist	Copenhagen, Denmark	via BeBee	
4680	Data Scientist	Lyngby, Denmark	via BeBee	
4681	Data Engineer	Copenhagen, Denmark	via BeBee	
4682	Data Engineer	Copenhagen, Denmark	via BeBee	
4683	Data Engineer	Denmark	via BeBee	
4684	Data Engineer	Denmark	via BeBee	
4685	Data Scientist	Singapore	via Recruit.net	
4686	Senior Data Scientist	Singapore	via Jobrapido.com	
4687	Data Analyst	Singapore	via Karkidi	
4688	Data Scientist	Singapore	via Recruit.net	
4689	Data Engineer	Singapore	via Recruit.net	
4690	Data Analyst	Brussels, Belgium	via Nieuwejobs	
4691	Data Analyst	Genk, Belgium	via Nieuwejobs	

SELECT 
  job_id,
  job_title_short,
  job_location, 
  job_via,
  salary_year_avg
FROM 
  job_postings_fact
WHERE
  job_location = 'Anywhere'

  job_id	job_title_short	job_location	job_via	                     salary_year_avg
4639	Data Scientist	Anywhere	via CareerBuilder	
4644	Data Scientist	Anywhere	via CareerBuilder	
4673	Data Scientist	Anywhere	via Recruit.net	
4700	Data Engineer	Anywhere	via Empleos | Fidanto	
4705	Data Analyst	Anywhere	via EMPREGO	
4792	Senior Data Scientist	Anywhere	via LinkedIn	
4793	Data Engineer	Anywhere	via CareerBuilder	
4804	Business Analyst	Anywhere	via Goodwin Recruiting | Job Board	90000
4849	Data Engineer	Anywhere	via CareerBuilder	
4989	Software Engineer	Anywhere	via EchoJobs	
5003	Data Scientist	Anywhere	via Indeed	
5081	Business Analyst	Anywhere	via Latest Jobs In Ghana 2022	
5108	Data Engineer	Anywhere	via Indeed	
5124	Data Scientist	Anywhere	via Indeed	
5155	Data Engineer	Anywhere	via LinkedIn Pakistan	
5326	Data Scientist	Anywhere	via Indeed	202500
5334	Senior Data Engineer	Anywhere	via ZipRecruiter	
5538	Senior Data Engineer	Anywhere	via HelloWork	
5572	Data Analyst	Anywhere	via Snagajob	
5592	Data Analyst	Anywhere	via LinkedIn	
5700	Data Engineer	Anywhere	via LinkedIn	
5732	Data Analyst	Anywhere	via LinkedIn	
5747	Data Analyst	Anywhere	via Indeed	
5778	Data Scientist	Anywhere	via LinkedIn	
5786	Senior Data Engineer	Anywhere	via LinkedIn	
5789	Data Scientist	Anywhere	via LinkedIn	
5800	Business Analyst	Anywhere	via LinkedIn	
5807	Senior Data Engineer	Anywhere	via MotherWorks	
5855	Data Engineer	Anywhere	via LinkedIn	
5860	Data Engineer	Anywhere	via LinkedIn	
5863	Data Analyst	Anywhere	via Snagajob	
5880	Senior Data Engineer	Anywhere	via LinkedIn	
5897	Data Scientist	Anywhere	via LinkedIn	
5915	Business Analyst	Anywhere	via LinkedIn Belarus	
5936	Senior Data Engineer	Anywhere	via Linkedin	
5950	Data Analyst	Anywhere	via LinkedIn	
5992	Senior Data Scientist	Anywhere	via Startup Jobs	
5993	Data Scientist	Anywhere	via Snagajob	
5994	Senior Data Scientist	Anywhere	via LinkedIn	
6011	Senior Data Scientist	Anywhere	via Startup Jobs	
6019	Senior Data Scientist	Anywhere	via LinkedIn	
6026	Cloud Engineer	Anywhere	via LinkedIn	
6027	Data Analyst	Anywhere	via CV-Library	
6040	Data Analyst	Anywhere	via LinkedIn	
6053	Data Engineer	Anywhere	via LinkedIn	
6061	Data Engineer	Anywhere	via LinkedIn	
6062	Data Engineer	Anywhere	via LinkedIn	
6076	Data Scientist	Anywhere	via LinkedIn	
6089	Senior Data Scientist	Anywhere	via LinkedIn	
6106	Data Engineer	Anywhere	via Totaljobs	
6133	Senior Data Engineer	Anywhere	via Indeed	
6181	Data Engineer	Anywhere	via LinkedIn	
6353	Data Engineer	Anywhere	via LinkedIn	
6440	Data Scientist	Anywhere	via Indeed	113000
6443	Data Engineer	Anywhere	via LinkedIn	
6455	Data Engineer	Anywhere	via LinkedIn	
6520	Data Scientist	Anywhere	via ZipRecruiter	
6586	Senior Data Scientist	Anywhere	via Built In	
6782	Data Engineer	Anywhere	via Indeed	
6787	Machine Learning Engineer	Anywhere	via EchoJobs	
6958	Senior Data Analyst	Anywhere	via MySmartPros	
6959	Data Analyst	Anywhere	via MySmartPros	
6960	Data Scientist	Anywhere	via MySmartPros	
6961	Data Scientist	Anywhere	via MySmartPros	
6962	Data Scientist	Anywhere	via MySmartPros	
6963	Data Scientist	Anywhere	via MySmartPros	
6967	Data Engineer	Anywhere	via Indeed	
7028	Senior Data Engineer	Anywhere	via LinkedIn	
7080	Data Analyst	Anywhere	via LinkedIn Hungary	
7172	Data Analyst	Anywhere	via LinkedIn	
7177	Data Analyst	Anywhere	via LinkedIn	
7203	Data Analyst	Anywhere	via LinkedIn	
7314	Data Scientist	Anywhere	via LinkedIn	
7360	Business Analyst	Anywhere	via LinkedIn	
7397	Data Scientist	Anywhere	via LinkedIn	
7398	Data Scientist	Anywhere	via LinkedIn	
7441	Senior Data Scientist	Anywhere	via Bigfoot Biomedical - Talentify	
7452	Data Scientist	Anywhere	via LinkedIn	
7469	Data Scientist	Anywhere	via ZipRecruiter	
7470	Data Scientist	Anywhere	via LinkedIn	
7472	Data Scientist	Anywhere	via LinkedIn	
7492	Data Engineer	Anywhere	via LinkedIn	
7508	Data Engineer	Anywhere	via LinkedIn	
7519	Data Engineer	Anywhere	via LinkedIn	
7556	Data Engineer	Anywhere	via LinkedIn	
7577	Data Analyst	Anywhere	via LinkedIn	
7605	Data Engineer	Anywhere	via LinkedIn	
7632	Data Engineer	Anywhere	via LinkedIn	
7731	Data Analyst	Anywhere	via Recruit.net	
7758	Data Analyst	Anywhere	via Recruit.net	
7759	Data Analyst	Anywhere	via Recruit.net	
7765	Senior Data Analyst	Anywhere	via Recruit.net	
7787	Data Scientist	Anywhere	via Recruit.net	
7796	Senior Data Scientist	Anywhere	via Recruit.net	
7813	Senior Data Engineer	Anywhere	via Recruit.net	
7815	Data Engineer	Anywhere	via Recruit.net	
7817	Data Engineer	Anywhere	via Recruit.net	
7828	Data Engineer	Anywhere	via Recruit.net	
7830	Data Engineer	Anywhere	via Recruit.net	
7835	Data Engineer	Anywhere	via Recruit.net	
7844	Data Engineer	Anywhere	via Recruit.net	

SELECT 
  job_id,
  job_title_short,
  job_location, 
  job_via,
  salary_year_avg,
  job_work_from_home
FROM 
  job_postings_fact
WHERE
  job_work_from_home = TRUE

 job_id	job_title_short	job_location	job_via	            salary_year_avg   job_work_from_home
  4639	Data Scientist	Anywhere	via CareerBuilder		                        true
4644	Data Scientist	Anywhere	via CareerBuilder		                        true
4673	Data Scientist	Anywhere	via Recruit.net		                            true
4700	Data Engineer	Anywhere	via Empleos | Fidanto	                    	true
4705	Data Analyst	Anywhere	via EMPREGO		                                true
4792	Senior Data Scientist	Anywhere	via LinkedIn	                    	true
4793	Data Engineer	Anywhere	via CareerBuilder		                        true
4804	Business Analyst	Anywhere	via Goodwin Recruiting | Job Board	90000	true
4849	Data Engineer	Anywhere	via CareerBuilder		true
4989	Software Engineer	Anywhere	via EchoJobs		true
5003	Data Scientist	Anywhere	via Indeed		true
5081	Business Analyst	Anywhere	via Latest Jobs In Ghana 2022		true
5108	Data Engineer	Anywhere	via Indeed		true
5124	Data Scientist	Anywhere	via Indeed		true
5155	Data Engineer	Anywhere	via LinkedIn Pakistan		true
5326	Data Scientist	Anywhere	via Indeed	202500	true
5334	Senior Data Engineer	Anywhere	via ZipRecruiter		true
5538	Senior Data Engineer	Anywhere	via HelloWork		true
5572	Data Analyst	Anywhere	via Snagajob		true
5592	Data Analyst	Anywhere	via LinkedIn		true
5700	Data Engineer	Anywhere	via LinkedIn		true
5732	Data Analyst	Anywhere	via LinkedIn		true
5747	Data Analyst	Anywhere	via Indeed		true
5778	Data Scientist	Anywhere	via LinkedIn		true
5786	Senior Data Engineer	Anywhere	via LinkedIn		true
5789	Data Scientist	Anywhere	via LinkedIn		true
5800	Business Analyst	Anywhere	via LinkedIn		true
5807	Senior Data Engineer	Anywhere	via MotherWorks		true
5855	Data Engineer	Anywhere	via LinkedIn		true
5860	Data Engineer	Anywhere	via LinkedIn		true
5863	Data Analyst	Anywhere	via Snagajob		true
5880	Senior Data Engineer	Anywhere	via LinkedIn		true
5897	Data Scientist	Anywhere	via LinkedIn		true
5915	Business Analyst	Anywhere	via LinkedIn Belarus		true
5936	Senior Data Engineer	Anywhere	via Linkedin		true
5950	Data Analyst	Anywhere	via LinkedIn		true
5992	Senior Data Scientist	Anywhere	via Startup Jobs		true
5993	Data Scientist	Anywhere	via Snagajob		true
5994	Senior Data Scientist	Anywhere	via LinkedIn		true
6011	Senior Data Scientist	Anywhere	via Startup Jobs		true
6019	Senior Data Scientist	Anywhere	via LinkedIn		true
6026	Cloud Engineer	Anywhere	via LinkedIn		true
6027	Data Analyst	Anywhere	via CV-Library		true
6040	Data Analyst	Anywhere	via LinkedIn		true
6053	Data Engineer	Anywhere	via LinkedIn		true
6061	Data Engineer	Anywhere	via LinkedIn		true
6062	Data Engineer	Anywhere	via LinkedIn		true
6076	Data Scientist	Anywhere	via LinkedIn		true
6089	Senior Data Scientist	Anywhere	via LinkedIn		true
6106	Data Engineer	Anywhere	via Totaljobs		true
6133	Senior Data Engineer	Anywhere	via Indeed		true
6181	Data Engineer	Anywhere	via LinkedIn		true
6353	Data Engineer	Anywhere	via LinkedIn		true
6440	Data Scientist	Anywhere	via Indeed	113000	true
6443	Data Engineer	Anywhere	via LinkedIn		true
6455	Data Engineer	Anywhere	via LinkedIn		true
6520	Data Scientist	Anywhere	via ZipRecruiter		true
6586	Senior Data Scientist	Anywhere	via Built In		true
6782	Data Engineer	Anywhere	via Indeed		true
6787	Machine Learning Engineer	Anywhere	via EchoJobs		true
6958	Senior Data Analyst	Anywhere	via MySmartPros		true
6959	Data Analyst	Anywhere	via MySmartPros		true
6960	Data Scientist	Anywhere	via MySmartPros		true
6961	Data Scientist	Anywhere	via MySmartPros		true
6962	Data Scientist	Anywhere	via MySmartPros		true
6963	Data Scientist	Anywhere	via MySmartPros		true
6967	Data Engineer	Anywhere	via Indeed		true
7028	Senior Data Engineer	Anywhere	via LinkedIn		true
7080	Data Analyst	Anywhere	via LinkedIn Hungary		true
7172	Data Analyst	Anywhere	via LinkedIn		true
7177	Data Analyst	Anywhere	via LinkedIn		true
7203	Data Analyst	Anywhere	via LinkedIn		true
7314	Data Scientist	Anywhere	via LinkedIn		true

SELECT 
  job_id,
  job_title_short,
  job_location, 
  job_via,
  salary_year_avg,
  job_schedule_type
FROM 
  job_postings_fact
WHERE 
  job_schedule_type = 'Contractor'

 job_id	   job_title_short	 job_location	job_via	     salary_year_avg       job_schedule_type
4626	Data Analyst	Austin, TX	via CareerBuilder		                        Contractor
4644	Data Scientist	Anywhere	via CareerBuilder		                        Contractor
4645	Senior Data Scientist	Philadelphia, PA	via CareerBuilder		        Contractor
4671	Data Scientist	Oregon	via Recruit.net		                                Contractor
4675	Data Scientist	Dallas, TX	via CareerBuilder	                        	Contractor
4755	Data Scientist	Ireland	via Laimoon.com		                                Contractor
4787	Data Analyst	Amarillo, TX	via CareerBuilder	                    	Contractor
4820	Data Scientist	Arlington, VA	via Recruit.net		                        Contractor
4823	Data Scientist	Charlottesville, VA	via Learn4Good.com		                Contractor
5003	Data Scientist	Anywhere	via Indeed		                                Contractor
5098	Data Scientist	Phoenix, AZ	via BeBee		                                Contractor
5147	Data Analyst	Villenave-d'Ornon, France	via BeBee		                Contractor
5148	Data Analyst	Antony, France	via BeBee		Contractor
5196	Data Analyst	Amman, Jordan	via BeBee		Contractor
5378	Data Engineer	Toronto, ON, Canada	via Indeed		Contractor
5414	Data Analyst	Senai, Johor, Malaysia	via BeBee Malaysia		Contractor
5450	Data Analyst	Greystones, County Wicklow, Ireland	via BeBee Ireland		Contractor
5463	Software Engineer	Lancy, Switzerland	via BeBee Schweiz		Contractor
5502	Data Scientist	Winnipeg, MB, Canada	via BeBee Canada		Contractor
5545	Data Engineer	Singapore	via BeBee Singapore		Contractor
5686	Senior Data Engineer	Granollers, Spain	via Jobitur		Contractor
5861	Data Analyst	Plano, TX	via LinkedIn		Contractor
5934	Software Engineer	Lisbon, Portugal	via BeBee Portugal		Contractor
6351	Data Engineer	Dearborn, MI	via Indeed	165000	Contractor
6432	Data Analyst	Newark, NJ	via Indeed		Contractor
6435	Data Analyst	New York, NY	via Trigyn Technologies		Contractor
6440	Data Scientist	Anywhere	via Indeed	113000	Contractor
6468	Business Analyst	Canada	via LinkedIn		Contractor
6571	Data Engineer	Singapore	via BeBee Singapore		Contractor
6574	Data Analyst	Columbia, MD	via Clearance Jobs		Contractor
6577	Data Analyst	Fort Belvoir, VA	via Clearance Jobs		Contractor
6583	Data Analyst	Rosslyn, VA	via Clearance Jobs		Contractor
6634	Data Analyst	Gloucester, UK	via LinkedIn		Contractor
7013	Data Analyst	California	via LinkedIn	92500	Contractor
7014	Data Scientist	Albany, NY	via IT Resource Solutions		Contractor
7114	Data Engineer	Windsor, ON, Canada	via LinkedIn		Contractor
7127	Business Analyst	Singapore	via LinkedIn		Contractor
7128	Data Analyst	Singapore	via LinkedIn		Contractor
7129	Data Engineer	Singapore	via LinkedIn		Contractor
7130	Data Scientist	Singapore	via LinkedIn		Contractor
7131	Data Engineer	Singapore	via LinkedIn		Contractor
7132	Data Engineer	Singapore	via LinkedIn		Contractor
7133	Data Engineer	Singapore	via LinkedIn		Contractor
7134	Data Engineer	Singapore	via LinkedIn		Contractor
7135	Data Engineer	Singapore	via LinkedIn		Contractor
7136	Data Engineer	Singapore	via LinkedIn		Contractor
7138	Data Engineer	Singapore	via LinkedIn		Contractor
7139	Data Engineer	Singapore	via LinkedIn		Contractor
7141	Data Engineer	Singapore	via LinkedIn		Contractor
7142	Data Engineer	Singapore	via LinkedIn		Contractor
7143	Machine Learning Engineer	Singapore	via LinkedIn		Contractor
7149	Data Analyst	New York, NY	via LinkedIn		Contractor
7150	Data Analyst	New York, NY	via LinkedIn		Contractor
7152	Senior Data Analyst	New York, NY	via LinkedIn		Contractor
7154	Data Analyst	Jersey City, NJ	via LinkedIn		Contractor
7156	Data Analyst	Teaneck, NJ	via LinkedIn		Contractor
7157	Data Analyst	Jersey City, NJ	via LinkedIn		Contractor
7159	Data Analyst	New York, NY	via LinkedIn		Contractor
7160	Senior Data Analyst	Newark, NJ	via LinkedIn		Contractor
7163	Data Analyst	New York, NY	via LinkedIn		Contractor
7165	Data Analyst	Florham Park, NJ	via LinkedIn		Contractor
7167	Data Analyst	Piscataway, NJ	via LinkedIn		Contractor
7169	Data Analyst	Summit, NJ	via LinkedIn		Contractor
7171	Senior Data Analyst	Stamford, CT	via LinkedIn		Contractor
7172	Data Analyst	Anywhere	via LinkedIn		Contractor
7173	Data Analyst	Florham Park, NJ	via LinkedIn		Contractor
7174	Data Analyst	Bridgewater Township, NJ	via LinkedIn		Contractor
7176	Data Analyst	Stamford, CT	via LinkedIn		Contractor
7179	Data Analyst	Valley Forge, PA	via LinkedIn		Contractor
7180	Software Engineer	New Jersey	via LinkedIn		Contractor
7181	Data Analyst	Wayne, PA	via LinkedIn		Contractor
7182	Data Analyst	Morris Plains, NJ	via LinkedIn		Contractor
7183	Data Analyst	Vienna, VA	via LinkedIn		Contractor
7184	Data Analyst	Woonsocket, RI	via LinkedIn		Contractor
7185	Data Analyst	Fairfax, VA	via LinkedIn		Contractor
7186	Data Analyst	Washington, DC	via LinkedIn		Contractor
7187	Data Analyst	McLean, VA	via LinkedIn		Contractor
7190	Data Analyst	Washington, DC	via LinkedIn		Contractor

SELECT 
  job_id,
  job_title_short,
  job_location, 
  job_via,
  salary_year_avg,
  job_schedule_type
FROM 
  job_postings_fact
WHERE 
  salary_year_avg > 100000

job_id	 job_title_short	 job_location	job_via	     salary_year_avg       job_schedule_type
4651	Data Scientist	Calabasas, CA	via Recruit.net	    110000	                Full-time
4833	Data Scientist	Burnsville, MN	via Recruit.net	    120531	                Full-time
4846	Data Engineer	Boston, NY	via Recruit.net	        300000	                 Full-time
5123	Data Scientist	Carnegie, PA	via Indeed	        133500	                 Full-time
5325	Data Scientist	Torrance, CA	via Indeed	        125000	                 Full-time
5326	Data Scientist	Anywhere	via Indeed	            202500	                Full-time
5330	Data Engineer	Arlington, VA	via Indeed	        165000	                Full-time
5333	Senior Data Engineer	Northampton, MA	via Indeed	105000	                Full-time
5369	Data Engineer	San Jose, CA	via Indeed	        175000	                Full-time
5578	Data Scientist	Irvine, CA	via Ladders	            175000	                Full-time
6351	Data Engineer	Dearborn, MI	via Indeed	165000	Contractor
6440	Data Scientist	Anywhere	via Indeed	113000	Contractor
6585	Data Scientist	Texas	via Built In	129982	Full-time
6629	Senior Data Engineer	Los Angeles, CA	via Adzuna	137150	Full-time
8469	Data Scientist	Lexington, MA	via Indeed	123500	Full-time
8474	Data Engineer	St. Louis, MO	via Indeed	144481.5	Full-time
8506	Senior Data Analyst	Chicago, IL	via Indeed	170000	Full-time
8510	Data Scientist	San Jose, CA	via Indeed	210000	Full-time
8698	Senior Data Scientist	Teterboro, NJ	via KSNT Jobs	222589	Full-time
8720	Data Engineer	Goleta, CA	via Ladders	125000	Full-time
8830	Data Engineer	San Francisco, CA	via Ladders	125000	Full-time
8841	Data Analyst	St. Charles, IL	via KSNT Jobs	103781	Full-time
8844	Senior Data Scientist	Santa Clara, CA	via Ladders	175000	Full-time
8853	Data Scientist	Mt Vernon, AL	via ComputerWork	141500	Full-time
8857	Senior Data Engineer	Carpentersville, IL	via JobServe	122470.5	Full-time
8968	Data Scientist	Charlotte, NC	via Ladders	150000	Full-time
9006	Data Analyst	Amsterdam, Netherlands	via Ai-Jobs.net	111202	Full-time
9059	Data Analyst	Kuala Lumpur, Federal Territory of Kuala Lumpur, Malaysia	via Ai-Jobs.net	100500	Full-time
9192	Data Scientist	London, UK	via Ai-Jobs.net	192000	Full-time
9285	Senior Data Engineer	Jersey City, NJ	via Ladders	150000	Full-time
9311	Data Scientist	Wilmington, MA	via Ladders	375000	Full-time
9425	Senior Data Analyst	Tampa, FL	via Ladders	115000	Full-time
9580	Data Engineer	Beaverton, OR	via Ladders	150000	Full-time
9586	Data Analyst	Washington, DC	via Ladders	125000	Full-time
9592	Senior Data Scientist	McLean, VA	via KHON2 Jobs	222589	Full-time
9597	Data Scientist	Stamford, CT	via LinkedIn	175000	Full-time
9612	Data Engineer	Springfield, VA	via Ladders	115000	Full-time
9720	Senior Data Analyst	Austin, TX	via Ladders	115000	Full-time
9832	Data Scientist	Boston, MA	via WREG Jobs	110000	Full-time
9834	Senior Data Scientist	Santa Monica, CA	via WREG Jobs	215000	Full-time
9835	Data Scientist	San Diego, CA	via WREG Jobs	230000	Full-time
9846	Senior Data Engineer	New York, NY	via WREG Jobs	190000	Full-time
9902	Data Scientist	South Carolina	via WREG Jobs	101950	Full-time
9904	Senior Data Engineer	Raleigh, NC	via WJHL Jobs	202500	Full-time
9912	Data Scientist	Mountain View, CA	via LinkedIn	161955.5	Full-time
9915	Data Analyst	The Colony, TX	via My Valley Jobs Today	146100	Full-time
9936	Data Engineer	Goodyear, AZ	via WREG Jobs	123600	Full-time
9977	Data Analyst	Montrouge, France	via Ai-Jobs.net	111202	Full-time
9989	Data Analyst	Singapore	via Ai-Jobs.net	100500	Full-time
10025	Data Scientist	Boston, MA	via Central Illinois Proud Jobs	162000	Full-time
10091	Data Analyst	Chile	via Ai-Jobs.net	100500	Full-time
10106	Data Analyst	Chantilly, VA	via WREG Jobs	218500	Full-time
10111	Data Scientist	Texas	via Adzuna	101950	Full-time
10112	Data Analyst	Lancaster, TX	via Big Country Jobs	138615	Full-time
10116	Data Engineer	Glendale, AZ	via Adzuna	123600	Full-time
10223	Data Scientist	Washington, DC	via Indeed	155000	Full-time
10229	Senior Data Analyst	New York, NY	via WREG Jobs	105000	Full-time
10250	Data Engineer	Hickory Creek, TX	via KSNT Jobs	146100	Full-time
10325	Data Engineer	Anywhere	via Indeed	137320.3125	Full-time
10335	Data Analyst	Chicago, IL	via Ai-Jobs.net	111202	Full-time
10340	Data Scientist	Mountain View, CA	via IT JobServe	202500	Full-time
10423	Senior Data Scientist	Texas	via Big Country Jobs	105515	Full-time
10428	Data Analyst	Arverne, NY	via My ArkLaMiss Jobs	188675	Full-time
10440	Data Scientist	San Jose, CA	via Indeed	184500	Full-time
10503	Data Scientist	Trenton, NJ	via Indeed	125000	Full-time
10504	Senior Data Scientist	Framingham, MA	via Indeed	155000	Full-time
10507	Data Engineer	Anywhere	via ZipRecruiter	192500	Full-time
10536	Senior Data Analyst	Texas	via WRIC Jobs	126815	Full-time
10550	Data Scientist	Chicago, IL	via Ai-Jobs.net	157500	Full-time
10552	Senior Data Engineer	St. Louis, MO	via My ArkLaMiss Jobs	122470.5	Full-time
10886	Data Scientist	Anywhere	via Recruit.net	134000	Full-time
10900	Data Engineer	Redwood City, CA	via Recruit.net	135000	Contractor
10903	Data Engineer	New York, NY	via Talent.com	130000	Full-time
11127	Data Engineer	Cleveland, OH	via Dice	102500	Full-time
11171	Data Engineer	St Elizabeth, MO	via Big Country Jobs	122470.5	Full-time
11177	Data Analyst	New Port Richey, FL	via Big Country Jobs	101540	Full-time
11193	Data Scientist	Manchester, UK	via Ai-Jobs.net	157500	Full-time
11232	Data Engineer	Crystal River, FL	via KHON2 Jobs	137610	Full-time
11242	Data Scientist	Calabasas, CA	via Ai-Jobs.net	110000	Full-time
11245	Data Analyst	St. Charles, IL	via WJTV Jobs	181425	Full-time
11329	Data Analyst	Anywhere	via Indeed	140000	Full-time
11332	Data Analyst	Irving, TX	via Ladders	150000	Full-time
11335	Data Scientist	New York, NY	via Indeed	137000	Full-time
11338	Senior Data Scientist	San Francisco, CA	via IT JobServe	145000	Full-time
11415	Data Analyst	St. Petersburg, FL	via WOWKtv Jobs	105515	Full-time
11463	Senior Data Analyst	Mansfield, TX	via Big Country Jobs	112025	Full-time
11466	Data Scientist	Chicago, IL	via DirectlyApply	122500	Full-time
11480	Data Scientist	Bengaluru, Karnataka, India	via Ai-Jobs.net	157500	Full-time
11546	Senior Data Scientist	Newtown Square, PA	via Indeed	120000	Full-time
11602	Senior Data Analyst	Boston, MA	via LinkedIn	105000	Full-time


SELECT 
  job_id,
  job_title_short,
  job_location, 
  job_via,
  salary_year_avg,
  job_schedule_type
FROM 
  job_postings_fact
WHERE 
  salary_year_avg <= 100000

job_id	 job_title_short	 job_location	job_via	     salary_year_avg       job_schedule_type
4699	Data Engineer	    Argentina	  via EchoJobs	      65000	               Full-time
4804	Business Analyst	Anywhere	via Goodwin Recruiting | Job Board	90000	Full-time
4810	Data Analyst	Atlanta, GA	via CareerBuilder	55000	Full-time
5089	Data Analyst	Gland, Switzerland	via Ai-Jobs.net	51000	Full-time
5321	Data Analyst	Washington, DC	via Indeed	77500	Full-time
6186	Data Analyst	New York, NY	via LinkedIn	81167	Full-time
7013	Data Analyst	California	via LinkedIn	92500	Contractor
8231	Data Scientist	Chapel Hill, NC	via Talent.com	52000	Full-time
8643	Data Analyst	Charlotte, NC	via Ladders	90000	Full-time
9588	Data Analyst	Oakland, CA	via Ladders	90000	Full-time
9707	Data Scientist	Towson, MD	via Ladders	90000	Full-time
9724	Senior Data Analyst	Fort Lauderdale, FL	via Ladders	90000	Full-time
9903	Data Analyst	Norfolk, VA	via Dice	77500	Full-time
9918	Business Analyst	Boca Raton, FL	via LinkedIn	80000	Full-time
10110	Data Analyst	Irving, TX	via Indeed	50000	Full-time
10249	Software Engineer	Atlanta, GA	via Ai-Jobs.net	99150	Full-time
10327	Data Engineer	Limassol, Cyprus	via Ai-Jobs.net	96760.5	Full-time
10329	Business Analyst	El Segundo, CA	via ZipRecruiter	87500	Full-time
10354	Software Engineer	Pune, Maharashtra, India	via Ai-Jobs.net	79200	Full-time
10361	Senior Data Engineer	Lisbon, Portugal	via Ai-Jobs.net	56700	Full-time
10377	Data Engineer	Paris, France	via Ai-Jobs.net	98301.5	Full-time
10501	Data Analyst	Thousand Oaks, CA	via ZipRecruiter	57500	Full-time
10913	Data Analyst	New York, NY	via Recruit.net	95000	Full-time
11018	Software Engineer	Durham, NC	via Talent.com	77300	Full-time
11129	Software Engineer	Pune, Maharashtra, India	via Ai-Jobs.net	79200	Full-time
11178	Data Analyst	St. Petersburg, FL	via Big Country Jobs	91960	Full-time
11241	Data Analyst	New York	via KHON2 Jobs	89830	Full-time
11252	Data Scientist	Chicago, IL	via Ladders	90000	Full-time
11422	Data Scientist	Cardiff, UK	via Ai-Jobs.net	88128	Full-time
11587	Software Engineer	Montrouge, France	via Ai-Jobs.net	79200	Full-time
11599	Data Analyst		via LinkedIn	97500	Full-time
11609	Data Analyst	Tampa, FL	via LinkedIn	52500	Full-time
11674	Data Engineer	Zwolle, Netherlands	via Ai-Jobs.net	98301.5	Full-time
11750	Senior Data Analyst	Odessa, FL	via JobServe	91960	Full-time
11757	Data Scientist	Anywhere	via Dice	65000	Contractor
11760	Data Scientist	San Diego, CA	via Indeed	99876.2734375	Full-time
11963	Data Analyst	Indianapolis, IN	via Indeed	54500	Full-time
12073	Data Analyst	Midland, TX	via Indeed	42500	Full-time
12104	Data Engineer	Luxembourg	via Ai-Jobs.net	56700	Full-time
12148	Data Analyst		via LinkedIn	50000	Full-time
12230	Data Engineer	Niort, France	via Ai-Jobs.net	98301.5	Full-time
12263	Data Analyst	Bridgewater Township, NJ	via Indeed	70000	Full-time
12265	Data Analyst	Herndon, VA	via Indeed	70000	Full-time
12274	Data Analyst	Orange, CA	via Robert Half	90000	Full-time
12310	Data Analyst	Gainesville, GA	via Dice	70000	Full-time
13154	Machine Learning Engineer	Berlin, Germany	via Ai-Jobs.net	89100	Full-time
13772	Business Analyst	Orange, CA	via Talent.com	68700	Full-time
13819	Data Analyst	Chicago, IL	via Indeed	55000	Full-time
13882	Data Analyst	Orange, CA	via LinkedIn	90000	Full-time
13896	Data Scientist	Ann Arbor, MI	via LinkedIn	82500	Full-time
13903	Business Analyst	Atlanta, GA	via LinkedIn	97500	Full-time
13990	Senior Data Analyst	Addison, TX	via Ladders	90000	Full-time
13993	Senior Data Analyst	Chicago, IL	via Ladders	90000	Full-time
14056	Senior Data Scientist	Tel Aviv-Yafo, Israel	via Ai-Jobs.net	79200	Full-time
14081	Data Analyst	Anywhere	via Indeed	90000	Full-time
14103	Data Scientist	Montreal, QC, Canada	via Ladders	90000	Full-time
14250	Data Analyst	Albany, NY	via Indeed	55000	Full-time
14409	Data Scientist	Hyderabad, Telangana, India	via Ai-Jobs.net	81000	Full-time
14517	Data Analyst	Baltimore, MD	via Indeed	64105	Full-time
14560	Senior Data Scientist	Tampa, FL	via Ladders	90000	Full-time
14710	Data Analyst	Anywhere	via IT JobServe	59000	Full-time
14830	Data Analyst	Santa Fe, NM	via IT JobServe	77250	Full-time
14981	Senior Data Analyst	Brambleton, VA	via ZipRecruiter	96500	Full-time
15014	Data Scientist	Tampa, FL	via Ladders	90000	Full-time
15668	Senior Data Analyst	New York, NY	via LinkedIn	92500	Full-time
15673	Data Analyst	Arlington Heights, IL	via ZipRecruiter	67500	Full-time
15729	Data Scientist	Paris, France	via Ai-Jobs.net	56700	Full-time
15802	Data Analyst	Lafayette, IN	via Indeed	45000	Full-time
15803	Data Analyst	Jefferson City, MO	via NARUC Career Center	53357	Full-time
15813	Machine Learning Engineer	San Diego, CA	via Ai-Jobs.net	44408.5	Full-time
15873	Data Scientist	Anywhere	via Indeed	82500	Contractor
15994	Data Analyst	Denton, TX	via Indeed	85000	Full-time
15995	Data Analyst	Denton, TX	via LinkedIn	87500	Full-time
16008	Data Analyst	Oklahoma	via LinkedIn	43000	Contractor
16201	Data Analyst	Anywhere	via LinkedIn	65000	Full-time
16381	Data Analyst	Bakersfield, CA	via ZipRecruiter	70000	Full-time
16392	Data Analyst	Anywhere	via ZipRecruiter	95000	Full-time
16440	Machine Learning Engineer	Amsterdam, Netherlands	via Ai-Jobs.net	69000	Full-time
16443	Data Analyst	Bogotá, Bogota, Colombia	via Ai-Jobs.net	45000	Full-time
16558	Machine Learning Engineer	Bengaluru, Karnataka, India	via Ai-Jobs.net	79200	Full-time
16656	Data Analyst	Anywhere	via ZipRecruiter	65000	Full-time
16730	Data Analyst	White Plains, NY	via Indeed	52500	Full-time
16731	Data Analyst	New York, NY	via My ArkLaMiss Jobs	62500	Full-time
16740	Data Analyst	Lewisville, TX	via LinkedIn	95000	Full-time
16745	Data Analyst	Tampa, FL	via My Valley Jobs Today	60000	Full-time
16801	Machine Learning Engineer	Anywhere	via Y Combinator	95000	Full-time
16832	Data Analyst	Milwaukee, WI	via Indeed	100000	Full-time
16841	Data Analyst	White, GA	via LinkedIn	68655.5	Full-time
16965	Data Analyst	Alpharetta, GA	via Indeed	80000	Full-time
17048	Data Analyst	Chicago, IL	via LinkedIn	100000	Full-time
17049	Data Analyst	Oak Creek, WI	via LinkedIn	85000	Full-time
17558	Cloud Engineer	Warsaw, Poland	via Ai-Jobs.net	89100	Full-time
17683	Data Engineer	Singapore	via Ai-Jobs.net	98301.5	Full-time
17694	Data Analyst	Muntinlupa, Metro Manila, Philippines	via Ai-Jobs.net	45000	Full-time
17773	Data Analyst	Lausanne, Switzerland	via Ai-Jobs.net	72900	Full-time
17787	Data Analyst	Anywhere	via Indeed	95680	Full-time
17844	Data Analyst	Singapore	via Ai-Jobs.net	45000	Full-time
17901	Software Engineer	London, UK	via Ai-Jobs.net	89100	Full-time
17929	Data Analyst	New York, NY	via Indeed	68328.546875	Full-time
17949	Senior Data Engineer	Rolling Meadows, IL	via Ladders	90000	Full-time
18008	Data Analyst	Juriquilla, Qro., Mexico	via Ai-Jobs.net	80850	Full-time

SELECT 
  job_id,
  job_title_short,
  job_location, 
  job_via,
  salary_year_avg,
FROM 
  job_postings_fact
WHERE 
  job_title_short = 'Data Engineer' AND job_work_from_home = TRUE

job_id	 job_title_short	 job_location	job_via	                salary_year_avg      
4700	Data Engineer	Anywhere	via Empleos | Fidanto	           NULL
4793	Data Engineer	Anywhere	via CareerBuilder	
4849	Data Engineer	Anywhere	via CareerBuilder	
5108	Data Engineer	Anywhere	via Indeed	
5155	Data Engineer	Anywhere	via LinkedIn Pakistan	
5700	Data Engineer	Anywhere	via LinkedIn	
5855	Data Engineer	Anywhere	via LinkedIn	
5860	Data Engineer	Anywhere	via LinkedIn	
6053	Data Engineer	Anywhere	via LinkedIn	
6061	Data Engineer	Anywhere	via LinkedIn	
6062	Data Engineer	Anywhere	via LinkedIn	
6106	Data Engineer	Anywhere	via Totaljobs	
6181	Data Engineer	Anywhere	via LinkedIn	
6353	Data Engineer	Anywhere	via LinkedIn	
6443	Data Engineer	Anywhere	via LinkedIn	
6455	Data Engineer	Anywhere	via LinkedIn	
6782	Data Engineer	Anywhere	via Indeed	
6967	Data Engineer	Anywhere	via Indeed	
7492	Data Engineer	Anywhere	via LinkedIn	
7508	Data Engineer	Anywhere	via LinkedIn	
7519	Data Engineer	Anywhere	via LinkedIn	
7556	Data Engineer	Anywhere	via LinkedIn	
7605	Data Engineer	Anywhere	via LinkedIn	
7632	Data Engineer	Anywhere	via LinkedIn	
7815	Data Engineer	Anywhere	via Recruit.net	
7817	Data Engineer	Anywhere	via Recruit.net	
7828	Data Engineer	Anywhere	via Recruit.net	
7830	Data Engineer	Anywhere	via Recruit.net	
7835	Data Engineer	Anywhere	via Recruit.net	
7844	Data Engineer	Anywhere	via Recruit.net	
7848	Data Engineer	Anywhere	via Recruit.net	
7849	Data Engineer	Anywhere	via Recruit.net	
7851	Data Engineer	Anywhere	via Recruit.net	
7856	Data Engineer	Anywhere	via Recruit.net	
7864	Data Engineer	Anywhere	via Recruit.net	
7870	Data Engineer	Anywhere	via Recruit.net	
7872	Data Engineer	Anywhere	via Recruit.net	
8129	Data Engineer	Anywhere	via EMPREGO	
8138	Data Engineer	Anywhere	via Confiz - Simplicant	
8156	Data Engineer	Anywhere	via TimesJobs	
8237	Data Engineer	Anywhere	via Recruit.net	
8255	Data Engineer	Anywhere	via Recruit.net	
8320	Data Engineer	Anywhere	via Recruit.net	
8321	Data Engineer	Anywhere	via Recruit.net	
8327	Data Engineer	Anywhere	via Recruit.net	
8328	Data Engineer	Anywhere	via Recruit.net	
8330	Data Engineer	Anywhere	via Recruit.net	
8335	Data Engineer	Anywhere	via Recruit.net	
8375	Data Engineer	Anywhere	via Empleos	
8394	Data Engineer	Anywhere	via LinkedIn	
8456	Data Engineer	Anywhere	via HelloWork	
8519	Data Engineer	Anywhere	via Linkedin	
8567	Data Engineer	Anywhere	via Indeed	
8616	Data Engineer	Anywhere	via Linkedin	
8646	Data Engineer	Anywhere	via LinkedIn	
8753	Data Engineer	Anywhere	via LinkedIn	
8764	Data Engineer	Anywhere	via LinkedIn	
8818	Data Engineer	Anywhere	via LinkedIn	
8871	Data Engineer	Anywhere	via LinkedIn	
8946	Data Engineer	Anywhere	via Snagajob	
8986	Data Engineer	Anywhere	via LinkedIn	
9001	Data Engineer	Anywhere	via LinkedIn	
9002	Data Engineer	Anywhere	via Adzuna.pl	
9189	Data Engineer	Anywhere	via LinkedIn	
9261	Data Engineer	Anywhere	via LinkedIn	
9442	Data Engineer	Anywhere	via LinkedIn	
9448	Data Engineer	Anywhere	via LinkedIn	
9486	Data Engineer	Anywhere	via Oikotie Työpaikat	
9555	Data Engineer	Anywhere	via LinkedIn	
9564	Data Engineer	Anywhere	via LinkedIn	
9582	Data Engineer	Anywhere	via LinkedIn	
9624	Data Engineer	Anywhere	via LinkedIn	
9628	Data Engineer	Anywhere	via LinkedIn	
9632	Data Engineer	Anywhere	via Only Data Jobs	
9647	Data Engineer	Anywhere	via Indeed	
9686	Data Engineer	Anywhere	via LinkedIn	
9687	Data Engineer	Anywhere	via LinkedIn	
9757	Data Engineer	Anywhere	via LinkedIn	
9758	Data Engineer	Anywhere	via Adzuna.pl	
9759	Data Engineer	Anywhere	via LinkedIn	
9799	Data Engineer	Anywhere	via LinkedIn	
9802	Data Engineer	Anywhere	via LinkedIn República Dominicana	
9848	Data Engineer	Anywhere	via LinkedIn	
9954	Data Engineer	Anywhere	via LinkedIn	
9956	Data Engineer	Anywhere	via LinkedIn	
9980	Data Engineer	Anywhere	via Indeed	
10002	Data Engineer	Anywhere	via LinkedIn	
10017	Data Engineer	Anywhere	via Indeed	
10030	Data Engineer	Anywhere	via LinkedIn	
10069	Data Engineer	Anywhere	via LinkedIn	
10081	Data Engineer	Anywhere	via LinkedIn	
10090	Data Engineer	Anywhere	via ZipRecruiter	
10325	Data Engineer	Anywhere	via Indeed	                                137320.3125
10350	Data Engineer	Anywhere	via LinkedIn	
10457	Data Engineer	Anywhere	via LinkedIn	
10472	Data Engineer	Anywhere	via LinkedIn	
10507	Data Engineer	Anywhere	via ZipRecruiter	                            192500


  SELECT 
  job_id,
  job_title_short,
  job_location, 
  job_via,
  salary_year_avg,
FROM 
  job_postings_fact
WHERE 
  job_location = 'Anywhere' 
  AND job_work_from_home = FALSE 

job_id	 job_title_short	 job_location	job_via	                salary_year_avg 
1113402	Senior Data Scientist	Anywhere	LinkedIn	                NULL
1115773	Senior Data Scientist	Anywhere	LinkedIn	
1118196	Senior Data Scientist	Anywhere	LinkedIn	
1120513	Senior Data Scientist	Anywhere	LinkedIn	
1122677	Senior Data Scientist	Anywhere	LinkedIn	
1123756	Senior Data Scientist	Anywhere	LinkedIn	
1124808	Senior Data Scientist	Anywhere	LinkedIn	
1126722	Senior Data Scientist	Anywhere	LinkedIn	
1129045	Senior Data Scientist	Anywhere	LinkedIn	
1131254	Senior Data Scientist	Anywhere	LinkedIn	
1133413	Senior Data Scientist	Anywhere	LinkedIn	
1135347	Senior Data Scientist	Anywhere	LinkedIn	
1136440	Senior Data Scientist	Anywhere	LinkedIn	
1137486	Senior Data Scientist	Anywhere	LinkedIn	
1139291	Senior Data Scientist	Anywhere	LinkedIn	
1141330	Senior Data Scientist	Anywhere	LinkedIn	
1143315	Senior Data Scientist	Anywhere	LinkedIn	
1145275	Senior Data Scientist	Anywhere	LinkedIn	
1147156	Senior Data Scientist	Anywhere	LinkedIn	
1149084	Senior Data Scientist	Anywhere	LinkedIn	
1150831	Senior Data Scientist	Anywhere	LinkedIn	
1152728	Senior Data Scientist	Anywhere	LinkedIn	
1154600	Senior Data Scientist	Anywhere	LinkedIn	
1156437	Senior Data Scientist	Anywhere	LinkedIn	
1158175	Senior Data Scientist	Anywhere	LinkedIn	
1159995	Senior Data Scientist	Anywhere	LinkedIn	
1161612	Senior Data Scientist	Anywhere	LinkedIn	
1163444	Senior Data Scientist	Anywhere	LinkedIn	
1165142	Senior Data Scientist	Anywhere	LinkedIn	
1166878	Senior Data Scientist	Anywhere	LinkedIn	
1170126	Senior Data Scientist	Anywhere	LinkedIn	
1171682	Senior Data Scientist	Anywhere	LinkedIn	
1173412	Senior Data Scientist	Anywhere	LinkedIn	
1175012	Senior Data Scientist	Anywhere	LinkedIn	
1176544	Senior Data Scientist	Anywhere	LinkedIn	
1179562	Senior Data Scientist	Anywhere	LinkedIn	
1180934	Senior Data Scientist	Anywhere	LinkedIn	
1182418	Senior Data Scientist	Anywhere	LinkedIn	
1183961	Senior Data Scientist	Anywhere	LinkedIn	
1185389	Senior Data Scientist	Anywhere	LinkedIn	
1188149	Senior Data Scientist	Anywhere	LinkedIn	
1189400	Senior Data Scientist	Anywhere	LinkedIn	
1190774	Senior Data Scientist	Anywhere	LinkedIn	
1192188	Senior Data Scientist	Anywhere	LinkedIn	
1193545	Senior Data Scientist	Anywhere	LinkedIn	
1196125	Senior Data Scientist	Anywhere	LinkedIn	
1197288	Senior Data Scientist	Anywhere	LinkedIn	
1198495	Senior Data Scientist	Anywhere	LinkedIn	
1199678	Senior Data Scientist	Anywhere	LinkedIn	
1200809	Senior Data Scientist	Anywhere	LinkedIn	
1207187	Senior Data Analyst	Anywhere	Snagajob	
1207190	Data Analyst	Anywhere	Snagajob	
1207279	Machine Learning Engineer	Anywhere	ZipRecruiter	
1207300	Data Scientist	Anywhere	ZipRecruiter	
1207323	Data Engineer	Anywhere	Snagajob	
1207336	Data Engineer	Anywhere	Chennai Tech & Startups	135000
1207338	Data Analyst	Anywhere	LinkedIn	
1207348	Data Engineer	Anywhere	LinkedIn	
1207352	Data Engineer	Anywhere	LinkedIn	
1207364	Data Engineer	Anywhere	Snagajob	
1207383	Data Engineer	Anywhere	LinkedIn	
1207385	Data Engineer	Anywhere	LinkedIn	
1207394	Business Analyst	Anywhere	LinkedIn	
1207416	Data Engineer	Anywhere	LinkedIn	100000
1207417	Data Engineer	Anywhere	Indeed	
1207420	Data Engineer	Anywhere	Indeed	
1207435	Data Engineer	Anywhere	LinkedIn	
1207451	Senior Data Engineer	Anywhere	LinkedIn	
1207482	Data Scientist	Anywhere	Jobgether	
1207484	Senior Data Scientist	Anywhere	Pangian.com	
1207493	Data Engineer	Anywhere	LinkedIn	
1207499	Data Scientist	Anywhere	Jobgether	77500
1207509	Data Engineer	Anywhere	Jobgether	
1207521	Business Analyst	Anywhere	LinkedIn	
1207528	Data Engineer	Anywhere	Get.It	
1207529	Data Engineer	Anywhere	Indeed	
1207531	Data Engineer	Anywhere	Indeed	
1207532	Data Engineer	Anywhere	Indeed	
1207533	Data Engineer	Anywhere	Indeed	
1207600	Data Engineer	Anywhere	LinkedIn	
1207604	Data Engineer	Anywhere	LinkedIn	
1207620	Business Analyst	Anywhere	Zippia	
1207655	Data Scientist	Anywhere	ZipRecruiter	
1207670	Data Analyst	Anywhere	Get.It	100000
1207686	Data Analyst	Anywhere	ZipRecruiter	91520
1207694	Senior Data Scientist	Anywhere	LinkedIn	
1207707	Software Engineer	Anywhere	ZipRecruiter	
1207709	Senior Data Scientist	Anywhere	LinkedIn	
1207832	Data Engineer	Anywhere	Upwork	
1207840	Data Engineer	Anywhere	ZipRecruiter	
1207853	Data Engineer	Anywhere	LinkedIn	
1207854	Data Engineer	Anywhere	LinkedIn	
1207883	Data Engineer	Anywhere	ZipRecruiter	
1207900	Data Engineer	Anywhere	ZipRecruiter	
1207903	Data Scientist	Anywhere	LinkedIn	
1207914	Data Engineer	Anywhere	LinkedIn	
1207917	Data Engineer	Anywhere	LinkedIn	
1207925	Data Analyst	Anywhere	LinkedIn	
1207934	Data Engineer	Anywhere	Indeed	
1207940	Data Engineer	Anywhere	LinkedIn	

  SELECT 
  job_id,
  job_title_short,
  job_location, 
  job_via,
  salary_year_avg
FROM 
  job_postings_fact
WHERE 
  job_title_short = 'Data Engineer' 
  OR job_title_short = 'Senior Data Engineer'

job_id	 job_title_short	 job_location	      job_via	                salary_year_avg 
4618	Data Engineer	Austin, TX	             via Mendeley	                 NULL
4635	Senior Data Engineer	Gainesville, FL	via Talent.com	
4656	Data Engineer	Paris, France	via Recruit.net	
4657	Data Engineer	France	via Jobrapido.com	
4658	Data Engineer	Paris, France	via Jobrapido.com	
4659	Senior Data Engineer	Bois-Colombes, France	via Recruit.net	
4664	Data Engineer	Strasbourg, France	via Recruit.net	
4665	Data Engineer	France	via Jobrapido.com	
4666	Data Engineer	Paris, France	via Recruit.net	
4668	Data Engineer	Paris, France	via Talent.com	
4670	Data Engineer	Paris, France	via Recruit.net	
4681	Data Engineer	Copenhagen, Denmark	via BeBee	
4682	Data Engineer	Copenhagen, Denmark	via BeBee	
4683	Data Engineer	Denmark	via BeBee	
4684	Data Engineer	Denmark	via BeBee	
4689	Data Engineer	Singapore	via Recruit.net	
4697	Senior Data Engineer	Stockholm, Sweden	via Functional Works - WorksHub	
4699	Data Engineer	Argentina	via EchoJobs	65000
4700	Data Engineer	Anywhere	via Empleos | Fidanto	
4701	Data Engineer	Buenos Aires, Argentina	via EMPREGO	
4711	Data Engineer	Spain	via Recruit.net	
4723	Data Engineer	Zaragoza, Spain	via Recruit.net	
4724	Data Engineer	Spain	via Recruit.net	
4725	Data Engineer	Madrid, Spain	via Recruit.net	
4726	Data Engineer	Málaga, Spain	via Recruit.net	
4727	Data Engineer	Spain	via Jobrapido.com	
4728	Data Engineer	Madrid, Spain	via Jobrapido.com	
4729	Data Engineer	Madrid, Spain	via Recruit.net	
4730	Data Engineer	Community of Madrid, Spain	via WhatJobs	
4731	Data Engineer	Barcelona, Spain	via Recruit.net	
4732	Senior Data Engineer	Spain	via Recruit.net	
4733	Data Engineer	Madrid, Spain	via Recruit.net	
4734	Data Engineer	Madrid, Spain	via Recruit.net	
4736	Data Engineer	Spain	via Recruit.net	
4738	Data Engineer	Prague, Czechia	via EMPREGO	
4742	Senior Data Engineer	Cairo, Egypt	via Bayt.com	
4760	Senior Data Engineer	Hong Kong	via Jobs In Hong Kong	
4761	Senior Data Engineer	Ho Chi Minh City, Vietnam	via Talent.com	
4765	Data Engineer	South Africa	via EMPREGO	
4777	Data Engineer	Sion, Switzerland	via Jobilize	
4778	Data Engineer	Zürich, Switzerland	via Jobilize	
4793	Data Engineer	Anywhere	via CareerBuilder	
4794	Data Engineer	Midvale, UT	via CareerBuilder	
4795	Data Engineer	Seattle, WA	via CareerBuilder	
4796	Data Engineer	New York, NY	via CareerBuilder	
4797	Data Engineer	Panama City, Panama	via EMPREGO	
4829	Senior Data Engineer	St. Louis, MO	via SWE Career Center - Society Of Women Engineers	
4830	Senior Data Engineer	Bridgewater, VA	via CareerBuilder	
4841	Senior Data Engineer	Durham, NC	via CareerBuilder	
4842	Senior Data Engineer	Chicago, IL	via CareerBuilder	
4843	Data Engineer	Cupertino, CA	via WJHL Jobs	
4844	Senior Data Engineer	Irving, TX	via CareerBuilder	
4845	Data Engineer	Reston, VA	via CareerBuilder	
4846	Data Engineer	Boston, NY	via Recruit.net	300000
4847	Data Engineer	Phoenix, AZ	via CareerBuilder	
4848	Data Engineer	Westlake Village, CA	via CareerBuilder	
4849	Data Engineer	Anywhere	via CareerBuilder	
4850	Data Engineer	New York, NY	via CareerBuilder	
4856	Data Engineer	Milan, Metropolitan City of Milan, Italy	via Sercanto	
4857	Data Engineer	Turin, Metropolitan City of Turin, Italy	via Jobrapido.com	
4863	Data Engineer	Bengaluru, Karnataka, India	via Karkidi	
4908	Data Engineer	Bristol, UK	via CW39 Jobs	
4909	Data Engineer	Bournemouth, UK	via KHON2 Jobs	
4910	Data Engineer	Liverpool, UK	via WJHL Jobs	
4911	Data Engineer	London, UK	via My Stateline Jobs	
4912	Data Engineer	Newcastle upon Tyne, UK	via CW39 Jobs	
4913	Data Engineer	Farnborough, UK	via WANE Jobs	
4914	Data Engineer	London, UK	via Big Country Jobs	
4915	Data Engineer	London, UK	via KSNT Jobs	
4916	Senior Data Engineer	Gaydon, Warwick, UK	via CW39 Jobs	
4917	Data Engineer	London, UK	via WJHL Jobs	
4918	Senior Data Engineer	Hastings, UK	via My ArkLaMiss Jobs	
4919	Senior Data Engineer	London, UK	via KHON2 Jobs	
4920	Data Engineer	London, UK	via WJHL Jobs	

SELECT 
  job_id,
  job_title_short,
  job_location, 
  job_via,
  salary_year_avg
FROM
  job_postings_fact
WHERE 
  salary_year_avg IS NOT NULL

job_id	 job_title_short	 job_location	      job_via	                salary_year_avg 
4651	Data Scientist	    Calabasas, CA	      via Recruit.net	            110000
4699	Data Engineer	Argentina	via EchoJobs	65000
4804	Business Analyst	Anywhere	via Goodwin Recruiting | Job Board	90000
4810	Data Analyst	Atlanta, GA	via CareerBuilder	55000
4833	Data Scientist	Burnsville, MN	via Recruit.net	120531
4846	Data Engineer	Boston, NY	via Recruit.net	300000
5089	Data Analyst	Gland, Switzerland	via Ai-Jobs.net	51000
5123	Data Scientist	Carnegie, PA	via Indeed	133500
5321	Data Analyst	Washington, DC	via Indeed	77500
5325	Data Scientist	Torrance, CA	via Indeed	125000
5326	Data Scientist	Anywhere	via Indeed	202500
5330	Data Engineer	Arlington, VA	via Indeed	165000
5333	Senior Data Engineer	Northampton, MA	via Indeed	105000
5369	Data Engineer	San Jose, CA	via Indeed	175000
5578	Data Scientist	Irvine, CA	via Ladders	175000
6186	Data Analyst	New York, NY	via LinkedIn	81167
6351	Data Engineer	Dearborn, MI	via Indeed	165000
6440	Data Scientist	Anywhere	via Indeed	113000
6585	Data Scientist	Texas	via Built In	129982
6629	Senior Data Engineer	Los Angeles, CA	via Adzuna	137150
7013	Data Analyst	California	via LinkedIn	92500
8231	Data Scientist	Chapel Hill, NC	via Talent.com	52000
8469	Data Scientist	Lexington, MA	via Indeed	123500
8474	Data Engineer	St. Louis, MO	via Indeed	144481.5
8506	Senior Data Analyst	Chicago, IL	via Indeed	170000
8510	Data Scientist	San Jose, CA	via Indeed	210000
8643	Data Analyst	Charlotte, NC	via Ladders	90000
8698	Senior Data Scientist	Teterboro, NJ	via KSNT Jobs	222589
8720	Data Engineer	Goleta, CA	via Ladders	125000
8830	Data Engineer	San Francisco, CA	via Ladders	125000
8841	Data Analyst	St. Charles, IL	via KSNT Jobs	103781
8844	Senior Data Scientist	Santa Clara, CA	via Ladders	175000
8853	Data Scientist	Mt Vernon, AL	via ComputerWork	141500
8857	Senior Data Engineer	Carpentersville, IL	via JobServe	122470.5
8968	Data Scientist	Charlotte, NC	via Ladders	150000
9006	Data Analyst	Amsterdam, Netherlands	via Ai-Jobs.net	111202
9059	Data Analyst	Kuala Lumpur, Federal Territory of Kuala Lumpur, Malaysia	via Ai-Jobs.net	100500
9192	Data Scientist	London, UK	via Ai-Jobs.net	192000
9285	Senior Data Engineer	Jersey City, NJ	via Ladders	150000
9311	Data Scientist	Wilmington, MA	via Ladders	375000
9425	Senior Data Analyst	Tampa, FL	via Ladders	115000
9580	Data Engineer	Beaverton, OR	via Ladders	150000
9586	Data Analyst	Washington, DC	via Ladders	125000
9588	Data Analyst	Oakland, CA	via Ladders	90000
9592	Senior Data Scientist	McLean, VA	via KHON2 Jobs	222589
9597	Data Scientist	Stamford, CT	via LinkedIn	175000
9612	Data Engineer	Springfield, VA	via Ladders	115000
9707	Data Scientist	Towson, MD	via Ladders	90000
9720	Senior Data Analyst	Austin, TX	via Ladders	115000
9724	Senior Data Analyst	Fort Lauderdale, FL	via Ladders	90000
9832	Data Scientist	Boston, MA	via WREG Jobs	110000
9834	Senior Data Scientist	Santa Monica, CA	via WREG Jobs	215000
9835	Data Scientist	San Diego, CA	via WREG Jobs	230000
9846	Senior Data Engineer	New York, NY	via WREG Jobs	190000
9902	Data Scientist	South Carolina	via WREG Jobs	101950
9903	Data Analyst	Norfolk, VA	via Dice	77500
9904	Senior Data Engineer	Raleigh, NC	via WJHL Jobs	202500
9912	Data Scientist	Mountain View, CA	via LinkedIn	161955.5
9915	Data Analyst	The Colony, TX	via My Valley Jobs Today	146100
9918	Business Analyst	Boca Raton, FL	via LinkedIn	80000
9936	Data Engineer	Goodyear, AZ	via WREG Jobs	123600
9977	Data Analyst	Montrouge, France	via Ai-Jobs.net	111202
9989	Data Analyst	Singapore	via Ai-Jobs.net	100500
10025	Data Scientist	Boston, MA	via Central Illinois Proud Jobs	162000
10091	Data Analyst	Chile	via Ai-Jobs.net	100500
10106	Data Analyst	Chantilly, VA	via WREG Jobs	218500
10110	Data Analyst	Irving, TX	via Indeed	50000
10111	Data Scientist	Texas	via Adzuna	101950
10112	Data Analyst	Lancaster, TX	via Big Country Jobs	138615
10116	Data Engineer	Glendale, AZ	via Adzuna	123600
10223	Data Scientist	Washington, DC	via Indeed	155000
10229	Senior Data Analyst	New York, NY	via WREG Jobs	105000
10249	Software Engineer	Atlanta, GA	via Ai-Jobs.net	99150
10250	Data Engineer	Hickory Creek, TX	via KSNT Jobs	146100
10325	Data Engineer	Anywhere	via Indeed	137320.3125
10327	Data Engineer	Limassol, Cyprus	via Ai-Jobs.net	96760.5
10329	Business Analyst	El Segundo, CA	via ZipRecruiter	87500
10335	Data Analyst	Chicago, IL	via Ai-Jobs.net	111202
10340	Data Scientist	Mountain View, CA	via IT JobServe	202500
10354	Software Engineer	Pune, Maharashtra, India	via Ai-Jobs.net	79200
10361	Senior Data Engineer	Lisbon, Portugal	via Ai-Jobs.net	56700
10377	Data Engineer	Paris, France	via Ai-Jobs.net	98301.5
10423	Senior Data Scientist	Texas	via Big Country Jobs	105515
10428	Data Analyst	Arverne, NY	via My ArkLaMiss Jobs	188675
10440	Data Scientist	San Jose, CA	via Indeed	184500
10501	Data Analyst	Thousand Oaks, CA	via ZipRecruiter	57500
10503	Data Scientist	Trenton, NJ	via Indeed	125000
10504	Senior Data Scientist	Framingham, MA	via Indeed	155000
10507	Data Engineer	Anywhere	via ZipRecruiter	192500
10536	Senior Data Analyst	Texas	via WRIC Jobs	126815
10550	Data Scientist	Chicago, IL	via Ai-Jobs.net	157500
10552	Senior Data Engineer	St. Louis, MO	via My ArkLaMiss Jobs	122470.5
10886	Data Scientist	Anywhere	via Recruit.net	134000
10900	Data Engineer	Redwood City, CA	via Recruit.net	135000
10903	Data Engineer	New York, NY	via Talent.com	130000
10913	Data Analyst	New York, NY	via Recruit.net	95000
11018	Software Engineer	Durham, NC	via Talent.com	77300
11127	Data Engineer	Cleveland, OH	via Dice	102500
11129	Software Engineer	Pune, Maharashtra, India	via Ai-Jobs.net	79200
11171	Data Engineer	St Elizabeth, MO	via Big Country Jobs	122470.5

 SELECT 
  job_id,
  job_title_short,
  job_location, 
  job_via,
  salary_year_avg,
FROM 
  job_postings_fact
WHERE NOT
  (job_location = 'Anywhere' 
  AND job_work_from_home = FALSE) 

job_id	 job_title_short	 job_location	      job_via	                salary_year_avg 
4593	Data Analyst	New York, NY	via CareerBuilder	
4594	Data Analyst	Washington, DC	via CareerBuilder	
4595	Data Analyst	Fairfax, VA	via CareerBuilder	
4596	Senior Data Analyst	Worcester, MA	via LinkedIn	
4597	Data Analyst	Sunnyvale, CA	via CareerBuilder	
4598	Data Analyst	Torrance, CA	via Recruit.net	
4599	Data Analyst	San Francisco, CA	via Jora	
4600	Data Analyst	Pleasanton, CA	via Recruit.net	
4601	Senior Data Analyst	Rosemead, CA	via Talent.com	
4602	Business Analyst	Thousand Oaks, CA	via CareerBuilder	
4603	Data Analyst	Vandenberg AFB, CA	via Tarta.ai	
4604	Data Analyst	Stanford, CA	via Recruit.net	
4605	Data Analyst	Irvine, CA	via CareerBuilder	
4606	Data Analyst	San Jose, CA	via CareerBuilder	
4607	Data Analyst	Fullerton, CA	via CareerBuilder	
4608	Data Analyst	Pasadena, CA	via CareerBuilder	
4609	Data Analyst	Santa Clara, CA	via CareerBuilder	
4610	Data Analyst	San Francisco, CA	via RectDuty	
4611	Data Analyst	Sunnyvale, CA	via CareerBuilder	
4612	Data Analyst	Los Angeles, CA	via CareerBuilder	
4613	Data Analyst	Fremont, CA	via CareerBuilder	
4614	Data Analyst	Sunnyvale, CA	via CareerBuilder	
4615	Business Analyst	Foster City, CA	via CareerBuilder	
4616	Data Analyst	Dallas, TX	via CareerBuilder	
4617	Data Analyst	Austin, TX	via CareerBuilder	
4618	Data Engineer	Austin, TX	via Mendeley	
4619	Data Analyst	Irving, TX	via CareerBuilder	
4620	Data Analyst	Irving, TX	via Tarta.ai	
4621	Data Analyst	Richardson, TX	via CareerBuilder	
4622	Data Analyst	Austin, TX	via CareerBuilder	
4623	Data Analyst	Dallas, TX	via CareerBuilder	
4624	Data Analyst	San Antonio, TX	via CareerBuilder	
4625	Data Analyst	Austin, TX	via CareerBuilder	
4626	Data Analyst	Austin, TX	via CareerBuilder	
4627	Senior Data Analyst	Chicago, IL	via Mendeley	
4628	Senior Data Analyst	Parnell, IA	via Mendeley	
4629	Data Analyst	West Lafayette, IN	via CareerBuilder	
4630	Business Analyst	Princeton, IN	via CareerBuilder	
4631	Data Analyst	Portage, MI	via Recruit.net	
4632	Data Analyst	Milwaukee, WI	via LinkedIn	
4633	Data Analyst	Palm Beach Gardens, FL	via CareerBuilder	
4634	Senior Data Analyst	Clearwater, FL	via Recruit.net	
4635	Senior Data Engineer	Gainesville, FL	via Talent.com	
4636	Data Analyst	Orlando, FL	via CareerBuilder	
4637	Data Analyst	Orlando, FL	via CareerBuilder	
4638	Data Scientist	New York, NY	via Employee Benefit News Jobs Job Search	
4639	Data Scientist	Anywhere	via CareerBuilder	
4640	Data Scientist	Vienna, VA	via CareerBuilder	
4641	Data Scientist	Washington, DC	via Recruit.net	
4642	Data Scientist	Edison, NJ	via CareerBuilder	
4643	Data Scientist	Raritan, NJ	via CareerBuilder	
4644	Data Scientist	Anywhere	via CareerBuilder	
4645	Senior Data Scientist	Philadelphia, PA	via CareerBuilder	
4646	Data Scientist	Washington, DC	via CareerBuilder	
4647	Data Scientist	Cambridge, MA	via CareerBuilder	
4648	Data Scientist	Irvine, CA	via CareerBuilder	
4649	Data Scientist	San Jose, CA	via CareerBuilder	
4650	Senior Data Scientist	Los Angeles, CA	via Mendeley	
4651	Data Scientist	Calabasas, CA	via Recruit.net	110000
4652	Data Scientist	San Francisco, CA	via Karkidi	
4653	Data Scientist	San Francisco, CA	via Mendeley	
4654	Data Scientist	San Francisco, CA	via Mendeley	
4655	Data Scientist	Elk Grove, CA	via CareerBuilder	
4656	Data Engineer	Paris, France	via Recruit.net	
4657	Data Engineer	France	via Jobrapido.com	
4658	Data Engineer	Paris, France	via Jobrapido.com	
4659	Senior Data Engineer	Bois-Colombes, France	via Recruit.net	
4660	Senior Data Analyst	Los Angeles, CA	via Karkidi	
4661	Data Scientist	San Jose, CA	via CareerBuilder	
4662	Senior Data Scientist	Santa Monica, CA	via Karkidi	
4663	Data Scientist	California	via CareerBuilder	
4664	Data Engineer	Strasbourg, France	via Recruit.net	
4665	Data Engineer	France	via Jobrapido.com	
4666	Data Engineer	Paris, France	via Recruit.net	
4667	Data Scientist	Île-de-France, France	via Recruit.net	
4668	Data Engineer	Paris, France	via Talent.com	
4669	Data Scientist	Remote, OR	via CareerBuilder	
4670	Data Engineer	Paris, France	via Recruit.net	
4671	Data Scientist	Oregon	via Recruit.net	
4672	Data Scientist	Lehi, UT	via Karkidi	
4673	Data Scientist	Anywhere	via Recruit.net	
4674	Data Analyst	Pakistan	via Laimoon.com	
4675	Data Scientist	Dallas, TX	via CareerBuilder	
4676	Data Scientist	United States	via WJTV Jobs	
4677	Business Analyst	Copenhagen, Denmark	via BeBee	
4678	Data Scientist	Hillerød, Denmark	via BeBee	
4679	Data Scientist	Copenhagen, Denmark	via BeBee	
4680	Data Scientist	Lyngby, Denmark	via BeBee	
4681	Data Engineer	Copenhagen, Denmark	via BeBee	
4682	Data Engineer	Copenhagen, Denmark	via BeBee	
4683	Data Engineer	Denmark	via BeBee	
4684	Data Engineer	Denmark	via BeBee	
4685	Data Scientist	Singapore	via Recruit.net	
4686	Senior Data Scientist	Singapore	via Jobrapido.com	
4687	Data Analyst	Singapore	via Karkidi	
4688	Data Scientist	Singapore	via Recruit.net	
4689	Data Engineer	Singapore	via Recruit.net	
4690	Data Analyst	Brussels, Belgium	via Nieuwejobs	
4691	Data Analyst	Genk, Belgium	via Nieuwejobs	
4692	Data Analyst	Antwerp, Belgium	via EMPREGO	
 
  SELECT 
  job_id,
  job_title_short,
  job_location, 
  job_via,
  salary_year_avg
FROM
  job_postings_fact
WHERE 
  salary_year_avg BETWEEN 100000 AND 200000

job_id	 job_title_short	 job_location	      job_via	                salary_year_avg 
4651	Data Scientist	  Calabasas, CA	       via Recruit.net	                 110000
4833	Data Scientist	Burnsville, MN	       via Recruit.net	                 120531
5123	Data Scientist	Carnegie, PA	via Indeed	                             133500
5325	Data Scientist	Torrance, CA	via Indeed	                             125000
5330	Data Engineer	Arlington, VA	via Indeed	165000
5333	Senior Data Engineer	Northampton, MA	via Indeed	105000
5369	Data Engineer	San Jose, CA	via Indeed	175000
5578	Data Scientist	Irvine, CA	via Ladders	175000
6351	Data Engineer	Dearborn, MI	via Indeed	165000
6440	Data Scientist	Anywhere	via Indeed	113000
6585	Data Scientist	Texas	via Built In	129982
6629	Senior Data Engineer	Los Angeles, CA	via Adzuna	137150
8469	Data Scientist	Lexington, MA	via Indeed	123500
8474	Data Engineer	St. Louis, MO	via Indeed	144481.5
8506	Senior Data Analyst	Chicago, IL	via Indeed	170000
8720	Data Engineer	Goleta, CA	via Ladders	125000
8830	Data Engineer	San Francisco, CA	via Ladders	125000
8841	Data Analyst	St. Charles, IL	via KSNT Jobs	103781
8844	Senior Data Scientist	Santa Clara, CA	via Ladders	175000
8853	Data Scientist	Mt Vernon, AL	via ComputerWork	141500
8857	Senior Data Engineer	Carpentersville, IL	via JobServe	122470.5
8968	Data Scientist	Charlotte, NC	via Ladders	150000
9006	Data Analyst	Amsterdam, Netherlands	via Ai-Jobs.net	111202
9059	Data Analyst	Kuala Lumpur, Federal Territory of Kuala Lumpur, Malaysia	via Ai-Jobs.net	100500
9192	Data Scientist	London, UK	via Ai-Jobs.net	192000
9285	Senior Data Engineer	Jersey City, NJ	via Ladders	150000
9425	Senior Data Analyst	Tampa, FL	via Ladders	115000
9580	Data Engineer	Beaverton, OR	via Ladders	150000
9586	Data Analyst	Washington, DC	via Ladders	125000
9597	Data Scientist	Stamford, CT	via LinkedIn	175000
9612	Data Engineer	Springfield, VA	via Ladders	115000
9720	Senior Data Analyst	Austin, TX	via Ladders	115000
9832	Data Scientist	Boston, MA	via WREG Jobs	110000
9846	Senior Data Engineer	New York, NY	via WREG Jobs	190000
9902	Data Scientist	South Carolina	via WREG Jobs	101950
9912	Data Scientist	Mountain View, CA	via LinkedIn	161955.5
9915	Data Analyst	The Colony, TX	via My Valley Jobs Today	146100
9936	Data Engineer	Goodyear, AZ	via WREG Jobs	123600
9977	Data Analyst	Montrouge, France	via Ai-Jobs.net	111202
9989	Data Analyst	Singapore	via Ai-Jobs.net	100500
10025	Data Scientist	Boston, MA	via Central Illinois Proud Jobs	162000
10091	Data Analyst	Chile	via Ai-Jobs.net	100500
10111	Data Scientist	Texas	via Adzuna	101950
10112	Data Analyst	Lancaster, TX	via Big Country Jobs	138615
10116	Data Engineer	Glendale, AZ	via Adzuna	123600
10223	Data Scientist	Washington, DC	via Indeed	155000
10229	Senior Data Analyst	New York, NY	via WREG Jobs	105000
10250	Data Engineer	Hickory Creek, TX	via KSNT Jobs	146100
10325	Data Engineer	Anywhere	via Indeed	137320.3125
10335	Data Analyst	Chicago, IL	via Ai-Jobs.net	111202
10423	Senior Data Scientist	Texas	via Big Country Jobs	105515
10428	Data Analyst	Arverne, NY	via My ArkLaMiss Jobs	188675
10440	Data Scientist	San Jose, CA	via Indeed	184500
10503	Data Scientist	Trenton, NJ	via Indeed	125000
10504	Senior Data Scientist	Framingham, MA	via Indeed	155000
10507	Data Engineer	Anywhere	via ZipRecruiter	192500
10536	Senior Data Analyst	Texas	via WRIC Jobs	126815
10550	Data Scientist	Chicago, IL	via Ai-Jobs.net	157500
10552	Senior Data Engineer	St. Louis, MO	via My ArkLaMiss Jobs	122470.5
10886	Data Scientist	Anywhere	via Recruit.net	134000
10900	Data Engineer	Redwood City, CA	via Recruit.net	135000
10903	Data Engineer	New York, NY	via Talent.com	130000
11127	Data Engineer	Cleveland, OH	via Dice	102500
11171	Data Engineer	St Elizabeth, MO	via Big Country Jobs	122470.5
11177	Data Analyst	New Port Richey, FL	via Big Country Jobs	101540
11193	Data Scientist	Manchester, UK	via Ai-Jobs.net	157500
11232	Data Engineer	Crystal River, FL	via KHON2 Jobs	137610
11242	Data Scientist	Calabasas, CA	via Ai-Jobs.net	110000
11245	Data Analyst	St. Charles, IL	via WJTV Jobs	181425
11329	Data Analyst	Anywhere	via Indeed	140000
11332	Data Analyst	Irving, TX	via Ladders	150000
11335	Data Scientist	New York, NY	via Indeed	137000
11338	Senior Data Scientist	San Francisco, CA	via IT JobServe	145000
11415	Data Analyst	St. Petersburg, FL	via WOWKtv Jobs	105515
11463	Senior Data Analyst	Mansfield, TX	via Big Country Jobs	112025
11466	Data Scientist	Chicago, IL	via DirectlyApply	122500
11480	Data Scientist	Bengaluru, Karnataka, India	via Ai-Jobs.net	157500
11546	Senior Data Scientist	Newtown Square, PA	via Indeed	120000
11602	Senior Data Analyst	Boston, MA	via LinkedIn	105000
11740	Senior Data Analyst	Plano, TX	via LinkedIn	110000
11752	Data Scientist		via LinkedIn	190000
11770	Data Engineer	New York, NY	via Dice	160000
11774	Data Engineer	Austin, TX	via Indeed	119523
11961	Data Analyst	Missouri	via Big Country Jobs	144481.5
11983	Data Engineer	Texas	via LinkedIn	160000
12147	Data Analyst	New York, NY	via Dice	180000
12160	Data Analyst	Chicago, IL	via Dice	130000
12170	Data Scientist	Menlo Park, CA	via Indeed	110290
12173	Data Scientist	Anywhere	via Indeed	132662
12186	Data Scientist	Anywhere	via LinkedIn	106500
12192	Data Scientist	Miami, FL	via Indeed	120000
12260	Data Analyst	New York, NY	via LinkedIn	127500
12283	Senior Data Analyst	Dallas, TX	via LinkedIn	145000
12302	Senior Data Scientist	Boston, MA	via LinkedIn	166000
12303	Data Scientist	Burbank, CA	via Robert Half	152500
12305	Data Scientist	South San Francisco, CA	via Indeed	160000
12332	Data Engineer	Bethesda, MD	via Indeed	160000
12373	Senior Data Analyst	Berlin, Germany	via Ai-Jobs.net	111202
12478	Data Engineer	South Jordan, UT	via LinkedIn	105000
12532	Senior Data Analyst	Anywhere	via Y Combinator	130000

   SELECT 
  job_id,
  job_title_short,
  job_location, 
  job_via,
  salary_year_avg
FROM
  job_postings_fact
WHERE 
  salary_year_avg > 100000 AND salary_year_avg < 200000

job_id	 job_title_short	 job_location	      job_via	                salary_year_avg 
4651	Data Scientist	Calabasas, CA	        via Recruit.net             	110000
4833	Data Scientist	Burnsville, MN	        via Recruit.net              	120531
5123	Data Scientist	Carnegie, PA	       via Indeed	                    133500
5325	Data Scientist	Torrance, CA	via Indeed	                            125000
5330	Data Engineer	Arlington, VA	via Indeed	                            165000
5333	Senior Data Engineer	Northampton, MA	via Indeed	105000
5369	Data Engineer	San Jose, CA	via Indeed	175000
5578	Data Scientist	Irvine, CA	via Ladders	175000
6351	Data Engineer	Dearborn, MI	via Indeed	165000
6440	Data Scientist	Anywhere	via Indeed	113000
6585	Data Scientist	Texas	via Built In	129982
6629	Senior Data Engineer	Los Angeles, CA	via Adzuna	137150
8469	Data Scientist	Lexington, MA	via Indeed	123500
8474	Data Engineer	St. Louis, MO	via Indeed	144481.5
8506	Senior Data Analyst	Chicago, IL	via Indeed	170000
8720	Data Engineer	Goleta, CA	via Ladders	125000
8830	Data Engineer	San Francisco, CA	via Ladders	125000
8841	Data Analyst	St. Charles, IL	via KSNT Jobs	103781
8844	Senior Data Scientist	Santa Clara, CA	via Ladders	175000
8853	Data Scientist	Mt Vernon, AL	via ComputerWork	141500
8857	Senior Data Engineer	Carpentersville, IL	via JobServe	122470.5
8968	Data Scientist	Charlotte, NC	via Ladders	150000
9006	Data Analyst	Amsterdam, Netherlands	via Ai-Jobs.net	111202
9059	Data Analyst	Kuala Lumpur, Federal Territory of Kuala Lumpur, Malaysia	via Ai-Jobs.net	100500
9192	Data Scientist	London, UK	via Ai-Jobs.net	192000
9285	Senior Data Engineer	Jersey City, NJ	via Ladders	150000
9425	Senior Data Analyst	Tampa, FL	via Ladders	115000
9580	Data Engineer	Beaverton, OR	via Ladders	150000
9586	Data Analyst	Washington, DC	via Ladders	125000
9597	Data Scientist	Stamford, CT	via LinkedIn	175000
9612	Data Engineer	Springfield, VA	via Ladders	115000
9720	Senior Data Analyst	Austin, TX	via Ladders	115000
9832	Data Scientist	Boston, MA	via WREG Jobs	110000
9846	Senior Data Engineer	New York, NY	via WREG Jobs	190000
9902	Data Scientist	South Carolina	via WREG Jobs	101950
9912	Data Scientist	Mountain View, CA	via LinkedIn	161955.5
9915	Data Analyst	The Colony, TX	via My Valley Jobs Today	146100
9936	Data Engineer	Goodyear, AZ	via WREG Jobs	123600
9977	Data Analyst	Montrouge, France	via Ai-Jobs.net	111202
9989	Data Analyst	Singapore	via Ai-Jobs.net	100500
10025	Data Scientist	Boston, MA	via Central Illinois Proud Jobs	162000
10091	Data Analyst	Chile	via Ai-Jobs.net	100500
10111	Data Scientist	Texas	via Adzuna	101950
10112	Data Analyst	Lancaster, TX	via Big Country Jobs	138615
10116	Data Engineer	Glendale, AZ	via Adzuna	123600
10223	Data Scientist	Washington, DC	via Indeed	155000
10229	Senior Data Analyst	New York, NY	via WREG Jobs	105000
10250	Data Engineer	Hickory Creek, TX	via KSNT Jobs	146100
10325	Data Engineer	Anywhere	via Indeed	137320.3125
10335	Data Analyst	Chicago, IL	via Ai-Jobs.net	111202
10423	Senior Data Scientist	Texas	via Big Country Jobs	105515
10428	Data Analyst	Arverne, NY	via My ArkLaMiss Jobs	188675
10440	Data Scientist	San Jose, CA	via Indeed	184500
10503	Data Scientist	Trenton, NJ	via Indeed	125000
10504	Senior Data Scientist	Framingham, MA	via Indeed	155000
10507	Data Engineer	Anywhere	via ZipRecruiter	192500
10536	Senior Data Analyst	Texas	via WRIC Jobs	126815
10550	Data Scientist	Chicago, IL	via Ai-Jobs.net	157500
10552	Senior Data Engineer	St. Louis, MO	via My ArkLaMiss Jobs	122470.5
10886	Data Scientist	Anywhere	via Recruit.net	134000
10900	Data Engineer	Redwood City, CA	via Recruit.net	135000
10903	Data Engineer	New York, NY	via Talent.com	130000
11127	Data Engineer	Cleveland, OH	via Dice	102500
11171	Data Engineer	St Elizabeth, MO	via Big Country Jobs	122470.5
11177	Data Analyst	New Port Richey, FL	via Big Country Jobs	101540
11193	Data Scientist	Manchester, UK	via Ai-Jobs.net	157500
11232	Data Engineer	Crystal River, FL	via KHON2 Jobs	137610
11242	Data Scientist	Calabasas, CA	via Ai-Jobs.net	110000
11245	Data Analyst	St. Charles, IL	via WJTV Jobs	181425
11329	Data Analyst	Anywhere	via Indeed	140000
11332	Data Analyst	Irving, TX	via Ladders	150000
11335	Data Scientist	New York, NY	via Indeed	137000
11338	Senior Data Scientist	San Francisco, CA	via IT JobServe	145000
11415	Data Analyst	St. Petersburg, FL	via WOWKtv Jobs	105515
11463	Senior Data Analyst	Mansfield, TX	via Big Country Jobs	112025
11466	Data Scientist	Chicago, IL	via DirectlyApply	122500
11480	Data Scientist	Bengaluru, Karnataka, India	via Ai-Jobs.net	157500
11546	Senior Data Scientist	Newtown Square, PA	via Indeed	120000
11602	Senior Data Analyst	Boston, MA	via LinkedIn	105000
11740	Senior Data Analyst	Plano, TX	via LinkedIn	110000
11752	Data Scientist		via LinkedIn	190000
11770	Data Engineer	New York, NY	via Dice	160000
11774	Data Engineer	Austin, TX	via Indeed	119523
11961	Data Analyst	Missouri	via Big Country Jobs	144481.5
11983	Data Engineer	Texas	via LinkedIn	160000
12147	Data Analyst	New York, NY	via Dice	180000
12160	Data Analyst	Chicago, IL	via Dice	130000
12170	Data Scientist	Menlo Park, CA	via Indeed	110290
12173	Data Scientist	Anywhere	via Indeed	132662
12186	Data Scientist	Anywhere	via LinkedIn	106500
12192	Data Scientist	Miami, FL	via Indeed	120000
12260	Data Analyst	New York, NY	via LinkedIn	127500
12283	Senior Data Analyst	Dallas, TX	via LinkedIn	145000
12302	Senior Data Scientist	Boston, MA	via LinkedIn	166000
12303	Data Scientist	Burbank, CA	via Robert Half	152500
12305	Data Scientist	South San Francisco, CA	via Indeed	160000
12332	Data Engineer	Bethesda, MD	via Indeed	160000
12373	Senior Data Analyst	Berlin, Germany	via Ai-Jobs.net	111202
12478	Data Engineer	South Jordan, UT	via LinkedIn	105000
12532	Senior Data Analyst	Anywhere	via Y Combinator	130000


  SELECT 
  job_id,
  job_title_short,
  job_location, 
  job_via,
  salary_year_avg
FROM
  job_postings_fact
WHERE 
  salary_year_avg >= 100000 AND salary_year_avg <= 200000

job_id	 job_title_short	 job_location	      job_via	                salary_year_avg 
4651	Data Scientist	Calabasas, CA	        via Recruit.net	                110000
4833	Data Scientist	Burnsville, MN	        via Recruit.net	                120531
5123	Data Scientist	Carnegie, PA	            via Indeed	                133500
5325	Data Scientist	Torrance, CA	            via Indeed	                125000
5330	Data Engineer	Arlington, VA	            via Indeed	                165000
5333	Senior Data Engineer	Northampton, MA	via Indeed	105000
5369	Data Engineer	San Jose, CA	via Indeed	175000
5578	Data Scientist	Irvine, CA	via Ladders	175000
6351	Data Engineer	Dearborn, MI	via Indeed	165000
6440	Data Scientist	Anywhere	via Indeed	113000
6585	Data Scientist	Texas	via Built In	129982
6629	Senior Data Engineer	Los Angeles, CA	via Adzuna	137150
8469	Data Scientist	Lexington, MA	via Indeed	123500
8474	Data Engineer	St. Louis, MO	via Indeed	144481.5
8506	Senior Data Analyst	Chicago, IL	via Indeed	170000
8720	Data Engineer	Goleta, CA	via Ladders	125000
8830	Data Engineer	San Francisco, CA	via Ladders	125000
8841	Data Analyst	St. Charles, IL	via KSNT Jobs	103781
8844	Senior Data Scientist	Santa Clara, CA	via Ladders	175000
8853	Data Scientist	Mt Vernon, AL	via ComputerWork	141500
8857	Senior Data Engineer	Carpentersville, IL	via JobServe	122470.5
8968	Data Scientist	Charlotte, NC	via Ladders	150000
9006	Data Analyst	Amsterdam, Netherlands	via Ai-Jobs.net	111202
9059	Data Analyst	Kuala Lumpur, Federal Territory of Kuala Lumpur, Malaysia	via Ai-Jobs.net	100500
9192	Data Scientist	London, UK	via Ai-Jobs.net	192000
9285	Senior Data Engineer	Jersey City, NJ	via Ladders	150000
9425	Senior Data Analyst	Tampa, FL	via Ladders	115000
9580	Data Engineer	Beaverton, OR	via Ladders	150000
9586	Data Analyst	Washington, DC	via Ladders	125000
9597	Data Scientist	Stamford, CT	via LinkedIn	175000
9612	Data Engineer	Springfield, VA	via Ladders	115000
9720	Senior Data Analyst	Austin, TX	via Ladders	115000
9832	Data Scientist	Boston, MA	via WREG Jobs	110000
9846	Senior Data Engineer	New York, NY	via WREG Jobs	190000
9902	Data Scientist	South Carolina	via WREG Jobs	101950
9912	Data Scientist	Mountain View, CA	via LinkedIn	161955.5
9915	Data Analyst	The Colony, TX	via My Valley Jobs Today	146100
9936	Data Engineer	Goodyear, AZ	via WREG Jobs	123600
9977	Data Analyst	Montrouge, France	via Ai-Jobs.net	111202
9989	Data Analyst	Singapore	via Ai-Jobs.net	100500
10025	Data Scientist	Boston, MA	via Central Illinois Proud Jobs	162000
10091	Data Analyst	Chile	via Ai-Jobs.net	100500
10111	Data Scientist	Texas	via Adzuna	101950
10112	Data Analyst	Lancaster, TX	via Big Country Jobs	138615
10116	Data Engineer	Glendale, AZ	via Adzuna	123600
10223	Data Scientist	Washington, DC	via Indeed	155000
10229	Senior Data Analyst	New York, NY	via WREG Jobs	105000
10250	Data Engineer	Hickory Creek, TX	via KSNT Jobs	146100
10325	Data Engineer	Anywhere	via Indeed	137320.3125
10335	Data Analyst	Chicago, IL	via Ai-Jobs.net	111202
10423	Senior Data Scientist	Texas	via Big Country Jobs	105515
10428	Data Analyst	Arverne, NY	via My ArkLaMiss Jobs	188675
10440	Data Scientist	San Jose, CA	via Indeed	184500
10503	Data Scientist	Trenton, NJ	via Indeed	125000
10504	Senior Data Scientist	Framingham, MA	via Indeed	155000
10507	Data Engineer	Anywhere	via ZipRecruiter	192500
10536	Senior Data Analyst	Texas	via WRIC Jobs	126815
10550	Data Scientist	Chicago, IL	via Ai-Jobs.net	157500
10552	Senior Data Engineer	St. Louis, MO	via My ArkLaMiss Jobs	122470.5
10886	Data Scientist	Anywhere	via Recruit.net	134000
10900	Data Engineer	Redwood City, CA	via Recruit.net	135000
10903	Data Engineer	New York, NY	via Talent.com	130000
11127	Data Engineer	Cleveland, OH	via Dice	102500
11171	Data Engineer	St Elizabeth, MO	via Big Country Jobs	122470.5
11177	Data Analyst	New Port Richey, FL	via Big Country Jobs	101540
11193	Data Scientist	Manchester, UK	via Ai-Jobs.net	157500
11232	Data Engineer	Crystal River, FL	via KHON2 Jobs	137610
11242	Data Scientist	Calabasas, CA	via Ai-Jobs.net	110000
11245	Data Analyst	St. Charles, IL	via WJTV Jobs	181425
11329	Data Analyst	Anywhere	via Indeed	140000
11332	Data Analyst	Irving, TX	via Ladders	150000
11335	Data Scientist	New York, NY	via Indeed	137000
11338	Senior Data Scientist	San Francisco, CA	via IT JobServe	145000
11415	Data Analyst	St. Petersburg, FL	via WOWKtv Jobs	105515
11463	Senior Data Analyst	Mansfield, TX	via Big Country Jobs	112025
11466	Data Scientist	Chicago, IL	via DirectlyApply	122500
11480	Data Scientist	Bengaluru, Karnataka, India	via Ai-Jobs.net	157500
11546	Senior Data Scientist	Newtown Square, PA	via Indeed	120000
11602	Senior Data Analyst	Boston, MA	via LinkedIn	105000
11740	Senior Data Analyst	Plano, TX	via LinkedIn	110000
11752	Data Scientist		via LinkedIn	190000
11770	Data Engineer	New York, NY	via Dice	160000
11774	Data Engineer	Austin, TX	via Indeed	119523
11961	Data Analyst	Missouri	via Big Country Jobs	144481.5
11983	Data Engineer	Texas	via LinkedIn	160000
12147	Data Analyst	New York, NY	via Dice	180000
12160	Data Analyst	Chicago, IL	via Dice	130000
12170	Data Scientist	Menlo Park, CA	via Indeed	110290
12173	Data Scientist	Anywhere	via Indeed	132662
12186	Data Scientist	Anywhere	via LinkedIn	106500
12192	Data Scientist	Miami, FL	via Indeed	120000
12260	Data Analyst	New York, NY	via LinkedIn	127500
12283	Senior Data Analyst	Dallas, TX	via LinkedIn	145000
12302	Senior Data Scientist	Boston, MA	via LinkedIn	166000
12303	Data Scientist	Burbank, CA	via Robert Half	152500
12305	Data Scientist	South San Francisco, CA	via Indeed	160000
12332	Data Engineer	Bethesda, MD	via Indeed	160000
12373	Senior Data Analyst	Berlin, Germany	via Ai-Jobs.net	111202
12478	Data Engineer	South Jordan, UT	via LinkedIn	105000
12532	Senior Data Analyst	Anywhere	via Y Combinator	130000

  SELECT 
  job_id,
  job_title_short,
  job_location, 
  job_via,
  salary_year_avg
FROM
  job_postings_fact
WHERE 
  job_title_short IN ('Data Analyst', 'Data Engineer', 'Senior Data Engineer')

job_id	 job_title_short	 job_location	      job_via	                salary_year_avg 
4593	Data Analyst	New York, NY	via CareerBuilder	                    NULL
4594	Data Analyst	Washington, DC	via CareerBuilder	
4595	Data Analyst	Fairfax, VA	via CareerBuilder	
4597	Data Analyst	Sunnyvale, CA	via CareerBuilder	
4598	Data Analyst	Torrance, CA	via Recruit.net	
4599	Data Analyst	San Francisco, CA	via Jora	
4600	Data Analyst	Pleasanton, CA	via Recruit.net	
4603	Data Analyst	Vandenberg AFB, CA	via Tarta.ai	
4604	Data Analyst	Stanford, CA	via Recruit.net	
4605	Data Analyst	Irvine, CA	via CareerBuilder	
4606	Data Analyst	San Jose, CA	via CareerBuilder	
4607	Data Analyst	Fullerton, CA	via CareerBuilder	
4608	Data Analyst	Pasadena, CA	via CareerBuilder	
4609	Data Analyst	Santa Clara, CA	via CareerBuilder	
4610	Data Analyst	San Francisco, CA	via RectDuty	
4611	Data Analyst	Sunnyvale, CA	via CareerBuilder	
4612	Data Analyst	Los Angeles, CA	via CareerBuilder	
4613	Data Analyst	Fremont, CA	via CareerBuilder	
4614	Data Analyst	Sunnyvale, CA	via CareerBuilder	
4616	Data Analyst	Dallas, TX	via CareerBuilder	
4617	Data Analyst	Austin, TX	via CareerBuilder	
4618	Data Engineer	Austin, TX	via Mendeley	
4619	Data Analyst	Irving, TX	via CareerBuilder	
4620	Data Analyst	Irving, TX	via Tarta.ai	
4621	Data Analyst	Richardson, TX	via CareerBuilder	
4622	Data Analyst	Austin, TX	via CareerBuilder	
4623	Data Analyst	Dallas, TX	via CareerBuilder	
4624	Data Analyst	San Antonio, TX	via CareerBuilder	
4625	Data Analyst	Austin, TX	via CareerBuilder	
4626	Data Analyst	Austin, TX	via CareerBuilder	
4629	Data Analyst	West Lafayette, IN	via CareerBuilder	
4631	Data Analyst	Portage, MI	via Recruit.net	
4632	Data Analyst	Milwaukee, WI	via LinkedIn	
4633	Data Analyst	Palm Beach Gardens, FL	via CareerBuilder	
4635	Senior Data Engineer	Gainesville, FL	via Talent.com	
4636	Data Analyst	Orlando, FL	via CareerBuilder	
4637	Data Analyst	Orlando, FL	via CareerBuilder	
4656	Data Engineer	Paris, France	via Recruit.net	
4657	Data Engineer	France	via Jobrapido.com	
4658	Data Engineer	Paris, France	via Jobrapido.com	
4659	Senior Data Engineer	Bois-Colombes, France	via Recruit.net	
4664	Data Engineer	Strasbourg, France	via Recruit.net	
4665	Data Engineer	France	via Jobrapido.com	
4666	Data Engineer	Paris, France	via Recruit.net	
4668	Data Engineer	Paris, France	via Talent.com	
4670	Data Engineer	Paris, France	via Recruit.net	
4674	Data Analyst	Pakistan	via Laimoon.com	
4681	Data Engineer	Copenhagen, Denmark	via BeBee	
4682	Data Engineer	Copenhagen, Denmark	via BeBee	
4683	Data Engineer	Denmark	via BeBee	
4684	Data Engineer	Denmark	via BeBee	
4687	Data Analyst	Singapore	via Karkidi	
4689	Data Engineer	Singapore	via Recruit.net	
4690	Data Analyst	Brussels, Belgium	via Nieuwejobs	
4691	Data Analyst	Genk, Belgium	via Nieuwejobs	
4692	Data Analyst	Antwerp, Belgium	via EMPREGO	
4693	Data Analyst	Belgium	via Nieuwejobs	
4697	Senior Data Engineer	Stockholm, Sweden	via Functional Works - WorksHub	
4699	Data Engineer	Argentina	via EchoJobs	65000
4700	Data Engineer	Anywhere	via Empleos | Fidanto	
4701	Data Engineer	Buenos Aires, Argentina	via EMPREGO	
4702	Data Analyst	Madrid, Spain	via EMPREGO	
4703	Data Analyst	Madrid, Spain	via Recruit.net	
4704	Data Analyst	Madrid, Spain	via Recruit.net	
4705	Data Analyst	Anywhere	via EMPREGO	
4708	Data Analyst	Madrid, Spain	via Recruit.net	
4711	Data Engineer	Spain	via Recruit.net	
4712	Data Analyst	Madrid, Spain	via Recruit.net	
4718	Data Analyst	Spain	via Recruit.net	
4723	Data Engineer	Zaragoza, Spain	via Recruit.net	
4724	Data Engineer	Spain	via Recruit.net	
4725	Data Engineer	Madrid, Spain	via Recruit.net	
4726	Data Engineer	Málaga, Spain	via Recruit.net	
4727	Data Engineer	Spain	via Jobrapido.com	
4728	Data Engineer	Madrid, Spain	via Jobrapido.com	
4729	Data Engineer	Madrid, Spain	via Recruit.net	
4730	Data Engineer	Community of Madrid, Spain	via WhatJobs	
4731	Data Engineer	Barcelona, Spain	via Recruit.net	
4732	Senior Data Engineer	Spain	via Recruit.net	
4733	Data Engineer	Madrid, Spain	via Recruit.net	
4734	Data Engineer	Madrid, Spain	via Recruit.net	
4736	Data Engineer	Spain	via Recruit.net	
4737	Data Analyst	Prague, Czechia	via EMPREGO	
4738	Data Engineer	Prague, Czechia	via EMPREGO	
4741	Data Analyst	Cairo, Egypt	via Bayt.com	
4742	Senior Data Engineer	Cairo, Egypt	via Bayt.com	
4743	Data Analyst	Kenya	via Jobs In Kenya - JobsZiko	
4744	Data Analyst	Casablanca, Morocco	via Bayt.com	
4753	Data Analyst	Dublin, Ireland	via Jobilize	
4754	Data Analyst	Galway, Ireland	via Recruit.net	
4757	Data Analyst	Hong Kong	via Recruit.net	
4760	Senior Data Engineer	Hong Kong	via Jobs In Hong Kong	
4761	Senior Data Engineer	Ho Chi Minh City, Vietnam	via Talent.com	
4764	Data Analyst	Cape Town, South Africa	via EMPREGO	
4765	Data Engineer	South Africa	via EMPREGO	
4771	Data Analyst	Zürich, Switzerland	via Recruit.net	
4774	Data Analyst	Würenlingen, Switzerland	via Jobtome	
4777	Data Engineer	Sion, Switzerland	via Jobilize	
4778	Data Engineer	Zürich, Switzerland	via Jobilize	
4780	Data Analyst	San José Province, San José, Costa Rica	via Talent.com	

  SELECT 
  job_id,
  job_title_short,
  job_location, 
  job_via,
  salary_year_avg
FROM
  job_postings_fact
WHERE 
  job_title_short = 'Data Engineer' AND salary_year_avg BETWEEN 75000 AND 100000

job_id	 job_title_short	 job_location	      job_via	                salary_year_avg 
10327	Data Engineer	Limassol, Cyprus	via Ai-Jobs.net	                   96760.5
10377	Data Engineer	Paris, France	via Ai-Jobs.net                      	98301.5
11674	Data Engineer	Zwolle, Netherlands	via Ai-Jobs.net	                    98301.5
12230	Data Engineer	Niort, France	via Ai-Jobs.net	                        98301.5
17683	Data Engineer	Singapore	via Ai-Jobs.net	                            98301.5
18368	Data Engineer	Los Angeles, CA	via Ladders	                            90000
19113	Data Engineer	Bangkok, Thailand	via Ai-Jobs.net	                    96760.5
19509	Data Engineer	Athens, Greece	via Ai-Jobs.net	89100
20216	Data Engineer	Athens, Greece	via Ai-Jobs.net	96760.5
21498	Data Engineer	Toronto, ON, Canada	via Ladders	90000
22494	Data Engineer	Lansing, MI	via LinkedIn	80000
22628	Data Engineer	Dubai - United Arab Emirates	via Ai-Jobs.net	          96760.5
23082	Data Engineer	Belgrade, Serbia	via Ai-Jobs.net	89100
23156	Data Engineer	Helsinki, Finland	via Ai-Jobs.net	98301.5
24508	Data Engineer	San Antonio, TX	via ZipRecruiter	80000
24530	Data Engineer	Bengaluru, Karnataka, India	via Ai-Jobs.net	79200
24699	Data Engineer	Brussels, Belgium	via Ai-Jobs.net	98301.5
24790	Data Engineer	Kanata, ON, Canada	via Ladders	90000
24993	Data Engineer	Porto, Portugal	via Ai-Jobs.net	80850
25401	Data Engineer	Carol Stream, IL	via Ai-Jobs.net	98301.5
25879	Data Engineer	Lyon, France	via Ai-Jobs.net	98301.5
25913	Data Engineer	San Antonio, TX	via ZipRecruiter	80000
28762	Data Engineer	East Lansing, MI	via Ladders	90000
29042	Data Engineer	Melbourne, FL	via Ladders	90000
29610	Data Engineer	Scottsdale, AZ	via Ladders	90000
31769	Data Engineer	Taiwan	via Ai-Jobs.net	93600
32056	Data Engineer	Beaverton, OR	via Ladders	90000
32194	Data Engineer	Indore, Madhya Pradesh, India	via Ai-Jobs.net	96760.5
32399	Data Engineer	Melbourne VIC, Australia	via Ai-Jobs.net	98301.5
34094	Data Engineer	Lewisville, TX	via LinkedIn	97500
34771	Data Engineer	Birmingham, UK	via Ai-Jobs.net	96760.5
35374	Data Engineer	Hyderabad, Telangana, India	via Ai-Jobs.net	98301.5
35701	Data Engineer	Santa Clara, CA	via Ai-Jobs.net	99150
37365	Data Engineer	Barcelona, Spain	via Ai-Jobs.net	96760.5
37430	Data Engineer	Golden, CO	via LinkedIn	98275.5
38721	Data Engineer	King of Prussia, PA	via Ladders	90000
39155	Data Engineer	Reston, VA	via Ladders	90000
39978	Data Engineer	Berlin, Germany	via Ai-Jobs.net	98301.5
40806	Data Engineer	Hamburg, Germany	via Ai-Jobs.net	98301.5
40849	Data Engineer	Atlanta, GA	via Ai-Jobs.net	87500
40852	Data Engineer	Solna, Sweden	via Ai-Jobs.net	98301.5
42235	Data Engineer	Arlington, VA	via Ladders	90000
42830	Data Engineer	Tel Aviv-Yafo, Israel	via Ai-Jobs.net	96760.5
43624	Data Engineer	Aventura, FL	via ZipRecruiter	87500
44054	Data Engineer	San Francisco, CA	via Ai-Jobs.net	99150
45693	Data Engineer	Tampa, FL	via Ladders	90000
46669	Data Engineer	Waltham, MA	via CW39 Jobs	96500
47207	Data Engineer	Boston, MA	via Recruit.net	90000
47884	Data Engineer	Toronto, ON, Canada	via Ladders	90000
50886	Data Engineer	Buenos Aires, Argentina	via Ai-Jobs.net	98283
52039	Data Engineer	Anywhere	via LinkedIn	99500
52597	Data Engineer	New York, NY	via ZipRecruiter	80000
53013	Data Engineer	Vancouver, BC, Canada	via Ladders	90000
53296	Data Engineer	Ho Chi Minh City, Vietnam	via Ai-Jobs.net	96773
53304	Data Engineer	Mascot NSW, Australia	via Ai-Jobs.net	98283
53737	Data Engineer	Santiago de Querétaro, Qro., Mexico	via Ai-Jobs.net	96773
53860	Data Engineer	London, UK	via Ai-Jobs.net	96773
53963	Data Engineer	Pittsburgh, PA	via Ladders	90000
54270	Data Engineer	Buenos Aires, Argentina	via Ai-Jobs.net	96773
54635	Data Engineer	Portugal	via Ai-Jobs.net	96773
55407	Data Engineer	Lyon, France	via Ai-Jobs.net	89100
56616	Data Engineer	Göppingen, Germany	via Ai-Jobs.net	98283
57442	Data Engineer	Englewood, CO	via Built In Colorado	99800
59278	Data Engineer	Calgary, AB, Canada	via Ladders	90000
59282	Data Engineer	Japan	via Ai-Jobs.net	98283
60124	Data Engineer	Paris, France	via Ai-Jobs.net	98283
61513	Data Engineer	Zagreb, Croatia	via Ai-Jobs.net	96773
63344	Data Engineer	Waltham, MA	via ZipRecruiter	96500
64394	Data Engineer	Pune, Maharashtra, India	via Ai-Jobs.net	79200
64817	Data Engineer	Amsterdam, Netherlands	via Ai-Jobs.net	98283
65073	Data Engineer	Rijswijk, Netherlands	via Ai-Jobs.net	98283
65302	Data Engineer	Anywhere	via AngelList	91000
65765	Data Engineer	Marousi, Greece	via Ai-Jobs.net	96773
66627	Data Engineer	San Antonio, TX	via ZipRecruiter	80000
67605	Data Engineer	Paris, France	via Ai-Jobs.net	89100
71154	Data Engineer	Markham, ON, Canada	via Ladders	90000
72462	Data Engineer	Los Angeles, CA	via Dice	90000
72635	Data Engineer	Overland Park, KS	via Dice	90000
73024	Data Engineer	Cedar Rapids, IA	via Dice	87500
73518	Data Engineer	Novi, MI	via Ladders	90000
73922	Data Engineer	Chicago, IL	via Ladders	90000
74043	Data Engineer	Toronto, ON, Canada	via Ladders	90000
74360	Data Engineer	Toronto, ON, Canada	via Ladders	90000
74644	Data Engineer	Toronto, ON, Canada	via Ladders	90000
75495	Data Engineer	Plano, TX	via Indeed	87500
76653	Data Engineer	Anywhere	via Indeed	100000
77014	Data Engineer	Toronto, ON, Canada	via Ai-Jobs.net	99150
78235	Data Engineer	Washington, DC	via Ai-Jobs.net	98283
78383	Data Engineer	Oklahoma	via LinkedIn	95000
78925	Data Engineer	Kraków, Poland	via Ai-Jobs.net	98283
80419	Data Engineer	Chicago, IL	via Ai-Jobs.net	99150
81813	Data Engineer	Boston, MA	via LinkedIn	75000
82251	Data Engineer	Arlington, VA	via Clearance Jobs	95000
82773	Data Engineer	Anywhere	via LinkedIn	89500
82815	Data Engineer	Boulogne-Billancourt, France	via Ai-Jobs.net	98283
83487	Data Engineer	Göppingen, Germany	via Ai-Jobs.net	98283
85245	Data Engineer	Hungary	via Ai-Jobs.net	98283
85357	Data Engineer	Irving, TX	via Dice	90000
86014	Data Engineer	Oslo, Norway	via Ai-Jobs.net	98283
87560	Data Engineer	Chicago, IL	via LinkedIn	80000

  SELECT 
  job_id,
  job_title_short,
  job_location, 
  job_via,
  salary_year_avg
FROM
  job_postings_fact
WHERE 
  (job_title_short = 'Data Engineer' AND salary_year_avg BETWEEN 75000 AND 100000)
  OR
  (job_title_short = 'Data Analyst' AND salary_year_avg BETWEEN 100000 AND 125000)

job_id	 job_title_short	 job_location	      job_via	                salary_year_avg 
8841	Data Analyst	St. Charles, IL	via KSNT Jobs	                         103781
9006	Data Analyst	Amsterdam, Netherlands	via Ai-Jobs.net	                 111202
9059	Data Analyst	Kuala Lumpur, Federal Territory via Ai-Jobs.net	         100500
9586	Data Analyst	Washington, DC	via Ladders	                             125000
9977	Data Analyst	Montrouge, France	via Ai-Jobs.net	111202
9989	Data Analyst	Singapore	via Ai-Jobs.net	100500
10091	Data Analyst	Chile	via Ai-Jobs.net	100500
10327	Data Engineer	Limassol, Cyprus	via Ai-Jobs.net	96760.5
10335	Data Analyst	Chicago, IL	via Ai-Jobs.net	111202
10377	Data Engineer	Paris, France	via Ai-Jobs.net	98301.5
11177	Data Analyst	New Port Richey, FL	via Big Country Jobs	101540
11415	Data Analyst	St. Petersburg, FL	via WOWKtv Jobs	105515
11674	Data Engineer	Zwolle, Netherlands	via Ai-Jobs.net	98301.5
12230	Data Engineer	Niort, France	via Ai-Jobs.net	98301.5
13889	Data Analyst	Tampa, FL	via Ladders	115000
14528	Data Analyst	Rolling Meadows, IL	via Ladders	115000
14972	Data Analyst	Argentina	via Ai-Jobs.net	111202
15028	Data Analyst	East Windsor, NJ	via Ai-Jobs.net	111202
15035	Data Analyst	Tampa, FL	via Ladders	115000
15273	Data Analyst	Tampa, FL	via Ladders	115000
15625	Data Analyst	Santa Monica, CA	via My ArkLaMiss Jobs	118000
16305	Data Analyst	Monterrey, Nuevo Leon, Mexico	via Ai-Jobs.net	100500
16832	Data Analyst	Milwaukee, WI	via Indeed	100000
16938	Data Analyst	Boston, MA	via Indeed	105000
16941	Data Analyst	McLean, VA	via LinkedIn	115000
17048	Data Analyst	Chicago, IL	via LinkedIn	100000
17629	Data Analyst	Pune, Maharashtra, India	via Ai-Jobs.net	100500
17683	Data Engineer	Singapore	via Ai-Jobs.net	98301.5
17786	Data Analyst	Anywhere	via Dice	115791.5
18260	Data Analyst	Bloomington, IL	via Indeed	110000
18368	Data Engineer	Los Angeles, CA	via Ladders	90000
18707	Data Analyst	Hawaiian Gardens, CA	via Ladders	115000
18846	Data Analyst	Stockholm, Sweden	via Ai-Jobs.net	111202
18952	Data Analyst	Ahmedabad, Gujarat, India	via Ai-Jobs.net	104500
19113	Data Engineer	Bangkok, Thailand	via Ai-Jobs.net	96760.5
19509	Data Engineer	Athens, Greece	via Ai-Jobs.net	89100
19692	Data Analyst	Largo, FL	via Indeed	105000
20005	Data Analyst	New York, NY	via LinkedIn	109159
20013	Data Analyst	Albany, NY	via LinkedIn	109159
20216	Data Engineer	Athens, Greece	via Ai-Jobs.net	96760.5
21079	Data Analyst	Santa Fe, NM	via DirectlyApply	115775
21311	Data Analyst	Budapest, Hungary	via Ai-Jobs.net	111202
21498	Data Engineer	Toronto, ON, Canada	via Ladders	90000
22494	Data Engineer	Lansing, MI	via LinkedIn	80000
22628	Data Engineer	Dubai - United Arab Emirates	via Ai-Jobs.net	96760.5
22867	Data Analyst	Anywhere	via Indeed	115791.5
23082	Data Engineer	Belgrade, Serbia	via Ai-Jobs.net	89100
23156	Data Engineer	Helsinki, Finland	via Ai-Jobs.net	98301.5
23483	Data Analyst	Anywhere	via Indeed	110000
23549	Data Analyst	Syosset, NY	via Indeed	110000
24466	Data Analyst	Amarillo, TX	via Ladders	115000
24508	Data Engineer	San Antonio, TX	via ZipRecruiter	80000
24530	Data Engineer	Bengaluru, Karnataka, India	via Ai-Jobs.net	79200
24699	Data Engineer	Brussels, Belgium	via Ai-Jobs.net	98301.5
24790	Data Engineer	Kanata, ON, Canada	via Ladders	90000
24993	Data Engineer	Porto, Portugal	via Ai-Jobs.net	80850
25401	Data Engineer	Carol Stream, IL	via Ai-Jobs.net	98301.5
25574	Data Analyst	Milwaukee, WI	via Big Country Jobs	100000
25879	Data Engineer	Lyon, France	via Ai-Jobs.net	98301.5
25913	Data Engineer	San Antonio, TX	via ZipRecruiter	80000
26822	Data Analyst	Anywhere	via LinkedIn	112500
28102	Data Analyst	Reston, VA	via Ai-Jobs.net	111202
28762	Data Engineer	East Lansing, MI	via Ladders	90000
28946	Data Analyst	Chicago, IL	via Ladders	125000
29042	Data Engineer	Melbourne, FL	via Ladders	90000
29610	Data Engineer	Scottsdale, AZ	via Ladders	90000
30173	Data Analyst	Warsaw, Poland	via Ai-Jobs.net	111202
30581	Data Analyst		via LinkedIn	102500
30786	Data Analyst	Ireland	via Ai-Jobs.net	109500
30883	Data Analyst	Sunnyvale, CA	via Dice	100000
30952	Data Analyst	Georgia	via LinkedIn	120000
30967	Data Analyst	Dallas, TX	via WNA - Talentify	105000
31046	Data Analyst	Largo, FL	via My ArkLaMiss Jobs	117200
31769	Data Engineer	Taiwan	via Ai-Jobs.net	93600
31822	Data Analyst		via Ai-Jobs.net	111202
32056	Data Engineer	Beaverton, OR	via Ladders	90000
32194	Data Engineer	Indore, Madhya Pradesh, India	via Ai-Jobs.net	96760.5
32399	Data Engineer	Melbourne VIC, Australia	via Ai-Jobs.net	98301.5
32619	Data Analyst	New York, NY	via LinkedIn	125000
33902	Data Analyst	Chicago, IL	via Indeed	113000
34094	Data Engineer	Lewisville, TX	via LinkedIn	97500
34145	Data Analyst	Callao, Peru	via Ai-Jobs.net	102500
34287	Data Analyst	Mexico City, CDMX, Mexico	via Ai-Jobs.net	111202
34563	Data Analyst	New York, NY	via Ai-Jobs.net	105000
34771	Data Engineer	Birmingham, UK	via Ai-Jobs.net	96760.5
34967	Data Analyst	Stanford, CA	via Indeed	125000
35147	Data Analyst	Boston, MA	via Ladders	115000
35152	Data Analyst	Mountain View, CA	via LinkedIn	124444
35153	Data Analyst	Mountain View, CA	via LinkedIn	118222
35374	Data Engineer	Hyderabad, Telangana, India	via Ai-Jobs.net	98301.5
35508	Data Analyst	Atlanta, GA	via Ladders	115000
35701	Data Engineer	Santa Clara, CA	via Ai-Jobs.net	99150
35853	Data Analyst	Sandy Springs, GA	via ZipRecruiter	115700
36593	Data Analyst	Sunnyvale, CA	via Ladders	115000
37001	Data Analyst	Anywhere	via LinkedIn	115000
37365	Data Engineer	Barcelona, Spain	via Ai-Jobs.net	96760.5
37430	Data Engineer	Golden, CO	via LinkedIn	98275.5
38344	Data Analyst	Long Beach, CA	via LinkedIn	100000
38708	Data Analyst	San Jose, CA	via Ladders	125000
38721	Data Engineer	King of Prussia, PA	via Ladders	90000

  SELECT 
  job_id,
  job_title_short,
  job_location, 
  job_via,
  salary_year_avg
FROM
  job_postings_fact
WHERE 
(
  (job_title_short = 'Data Engineer' AND salary_year_avg BETWEEN 75000 AND 100000)
  OR
  (job_title_short = 'Data Analyst' AND salary_year_avg BETWEEN 100000 AND 125000)
)
AND
(job_location IN ('Bentonville, AR', 'San Diego, CA')
OR
job_work_from_home = TRUE)


job_id	 job_title_short	 job_location	      job_via	                salary_year_avg 
17786	Data Analyst	        Anywhere	       via Dice                   	115791.5
22867	Data Analyst	Anywhere	                via Indeed	                115791.5
23483	Data Analyst	Anywhere	via Indeed	                                 110000
26822	Data Analyst	Anywhere	via LinkedIn	                            112500
37001	Data Analyst	Anywhere	via LinkedIn	                            115000
52039	Data Engineer	Anywhere	via LinkedIn	                            99500
60727	Data Analyst	Anywhere	via Robert Half	                            115000
64616	Data Analyst	Anywhere	via LinkedIn	122500
65302	Data Engineer	Anywhere	via AngelList	91000
69121	Data Analyst	Anywhere	via LinkedIn	100000
72958	Data Analyst	Anywhere	via LinkedIn	105000
76653	Data Engineer	Anywhere	via Indeed	100000
81373	Data Analyst	Anywhere	via LinkedIn	110000
82773	Data Engineer	Anywhere	via LinkedIn	89500
85291	Data Analyst	Anywhere	via Idealist	105000
95497	Data Engineer	Anywhere	via Indeed	85000
96780	Data Analyst	Anywhere	via Built In San Francisco	125000
99636	Data Analyst	Anywhere	via Built In San Francisco	112050
101435	Data Engineer	Anywhere	via Remote OK	95000
101718	Data Engineer	Anywhere	via LinkedIn	80000
103726	Data Engineer	Anywhere	via LinkedIn	90000
115411	Data Engineer	Anywhere	via AngelList	80000
118369	Data Analyst	Anywhere	via ZipRecruiter	105000
118817	Data Engineer	Anywhere	via Indeed	75738.8359375
132868	Data Engineer	Anywhere	via LinkedIn	85000
137899	Data Analyst	Anywhere	via Indeed	124000
150063	Data Analyst	Anywhere	via LinkedIn	100000
150388	Data Engineer	Anywhere	via LinkedIn	80000
155140	Data Analyst	Anywhere	via Built In	100400
157310	Data Analyst	Anywhere	via UnitedHealth Group - Talentify	100400
168272	Data Engineer	Anywhere	via Robert Half	88500
179112	Data Engineer	Anywhere	via LinkedIn	82500
180954	Data Engineer	Anywhere	via Indeed	95550
182837	Data Engineer	Anywhere	via LinkedIn	87500
189253	Data Analyst	Anywhere	via ZipRecruiter	125000
189734	Data Engineer	Anywhere	via LinkedIn	92500
189758	Data Analyst	San Diego, CA	via Ai-Jobs.net	102500
190627	Data Analyst	Anywhere	via LinkedIn	110000
192175	Data Engineer	Anywhere	via LinkedIn	90000
192738	Data Analyst	Anywhere	via Robert Half	125000
201388	Data Engineer	Anywhere	via LinkedIn	87500
203888	Data Analyst	Anywhere	via Indeed	113500
205290	Data Engineer	Anywhere	via LinkedIn	92500
205398	Data Engineer	Anywhere	via LinkedIn	100000
206059	Data Engineer	Anywhere	via LinkedIn	95000
209028	Data Analyst	Anywhere	via Built In NYC	107500
210736	Data Engineer	Anywhere	via LinkedIn	90000
211131	Data Analyst	Anywhere	via Built In NYC	108500
211318	Data Analyst	Anywhere	via LinkedIn	119200
211348	Data Engineer	Anywhere	via LinkedIn	97500
211350	Data Engineer	Anywhere	via LinkedIn	90000
217380	Data Engineer	Anywhere	via LinkedIn	83950
224074	Data Engineer	Anywhere	via LinkedIn	100000
224555	Data Engineer	Anywhere	via Y Combinator	100000
231946	Data Analyst	Anywhere	via Robert Half	120000
232115	Data Analyst	Anywhere	via LinkedIn	107500
234181	Data Analyst	Anywhere	via LinkedIn	102500
235125	Data Engineer	Anywhere	via Built In Colorado	94500
239954	Data Analyst	Anywhere	via LinkedIn	100000
249888	Data Analyst	Anywhere	via LinkedIn	110000
252361	Data Analyst	Anywhere	via Dice	115791.5
253307	Data Analyst	Anywhere	via Get.It	102000
258421	Data Analyst	Anywhere	via ZipRecruiter	103000
258442	Data Engineer	Anywhere	via LinkedIn	95500
258620	Data Analyst	Anywhere	via Built In NYC	120000
259015	Data Engineer	Anywhere	via EchoJobs	100000
260958	Data Engineer	Anywhere	via LinkedIn	100000
264854	Data Engineer	Anywhere	via LinkedIn	90000
265882	Data Analyst	Anywhere	via Get.It	102000
266943	Data Analyst	Anywhere	via LinkedIn	115000
270917	Data Analyst	Anywhere	via Indeed	105000
273332	Data Engineer	Anywhere	via Built In Chicago	93700
275807	Data Analyst	Anywhere	via ZipRecruiter	100000
282885	Data Engineer	Anywhere	via LinkedIn	95000
292773	Data Analyst	Anywhere	via Built In Chicago	112500
299350	Data Engineer	Anywhere	via LinkedIn	100000
299395	Data Analyst	Anywhere	via Indeed	100000.5
304712	Data Analyst	Anywhere	via Indeed	115000
306448	Data Engineer	Anywhere	via LinkedIn	94000
311862	Data Engineer	Anywhere	via ZipRecruiter	100000
311929	Data Analyst	Anywhere	via LinkedIn	100000
318320	Data Engineer	Anywhere	via LinkedIn	100000
318497	Data Analyst	Anywhere	via Best AI Jobs: AI, Machine Learning And Data Science Jobs	100000
325383	Data Analyst	Anywhere	via Indeed	112500
326223	Data Engineer	Anywhere	via Indeed	90000
329943	Data Analyst	Anywhere	via Robert Half	125000
330970	Data Analyst	Anywhere	via LinkedIn	124500
341975	Data Analyst	Anywhere	via Dice	115000
343533	Data Engineer	Anywhere	via LinkedIn	97500
344146	Data Engineer	Anywhere	via Indeed	75000
344924	Data Engineer	Bentonville, AR	via Ladders	90000
348058	Data Analyst	Anywhere	via LinkedIn	109600
348931	Data Engineer	Anywhere	via LinkedIn	90000
350590	Data Analyst	Anywhere	via LinkedIn	102500
351443	Data Analyst	Anywhere	via Indeed	104106.5
353464	Data Engineer	Anywhere	via LinkedIn	93500
353529	Data Engineer	Anywhere	via Indeed	90000
356494	Data Analyst	Anywhere	via LinkedIn	119200
356654	Data Analyst	Anywhere	via Get.It	110000
362939	Data Analyst	Anywhere	via Indeed	105000



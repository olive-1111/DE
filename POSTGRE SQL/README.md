# PostgreSQL: Comprehensive Database Design & Querying 

This project documents my transition from basic SQL to advanced Database Management Systems (DBMS). It covers the full lifecycle of database creation, from schema design and constraints to complex data relationships and UUID implementation.

## TECHNICAL SCOPE

* **Database Architecture:** Creating and connecting to databases via **SQL Shell (psql)** and the PostgreSQL GUI.
* **Schema Design:** Implementing Primary Keys, Foreign Keys, Unique Constraints, and Check Constraints.
* **Data Generation:** Utilizing **Mockaroo** to generate 1000+ rows of realistic mock data for testing.
* **Advanced Querying:** Mastering Coalesce, NULL IF, Timestamps, Age functions, and Arithmetic Operators (ROUND).
* **Data Integration:** Executing Inner and Left Joins, Upserts (On Conflict), and exporting results to CSV.
* **Modern Standards:** Implementing **UUID (Universally Unique Identifiers)** as Primary Keys and managing Serial Sequences.

## THE "FIRST-TIME USER" EXPERIENCE

Installing and configuring PostgreSQL for the first time presented a unique set of challenges for a newcomer:

* **The "Invisible" Security:** Navigating the initial confusion of the psql password prompt (where characters are hidden for security), which required a shift in technical perspective.
* **UI Navigation:** Overcoming the initial "interface shock" of the PostgreSQL GUI by using AI as a guide to locate query windows and management tools.
* **Command Versatility:** Practiced a hybrid workflow—running core commands in the **SQL Shell (psql)** for speed and documenting results in the GUI for analysis.

## CHALLENGES & DISCREPANCIES

* **Legacy Command Updates:** Because this tutorial was based on a 2019 release, I identified and updated outdated concatenation syntax and logic to match the 2025/2026 PostgreSQL standards.
* **System Logic:** Learning the "A Very Dangerous Command" (DROP/DELETE) taught me the importance of meticulousness when managing live database records.
* **Cross-Tool Coordination:** Managing the workflow between Mockaroo (data generation), psql (execution), and the UI (visualization).

## SOLUTIONS

* **AI-Partnered Learning:** Used AI to decode the purpose of new tools like Mockaroo and to troubleshoot syntax errors caused by version differences.
* **Hybrid Execution:** Developed a strategy of writing "Run on Prompt" notes for queries that were optimized for the shell rather than the UI.
* **Meticulous Record Keeping:** Carefully documented the relationship between tables (Foreign Keys) to ensure data integrity remained intact during updates and deletes.
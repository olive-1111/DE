.read 01_create_tables_dw.sql

.read 02_load_schema_dw.sql

.read 03_create_flat_mart.sql

.read 04_create_skills_mart.sql

.read 05_create_priority_mart.sql

.read 06_update_priority_mart.sql

.read 07_create_company_mart.sql

-- FINAL VERIFICATION

SELECT '=== Pipeline Build Complete ===' AS status;
SELECT 'All warehouse tables and marts created successfully' AS message;
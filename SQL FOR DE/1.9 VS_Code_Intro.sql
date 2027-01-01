SELECT 42 as answer;

PS C:\Users\Acer_Nitro\Documents\SQL DE PROJECTS\LESSONS> duckdb
DuckDB v1.5.2 (Variegata)
Enter ".help" for usage hints.

memory D SELECT 42 as answer;

(TERMINAL)
┌────────┐
│ answer │
│ int32  │
├────────┤
│     42 │
└────────┘
(TERMINAL)
Token successfully retrieved

You can display the token and store it as an environment variable to avoid having to log in again:
  PRAGMA PRINT_MD_TOKEN;

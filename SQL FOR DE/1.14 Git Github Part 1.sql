Acer_Nitro@ORIFU UCRT64 ~/Documents/SQL DE PROJECTS (master)
$ pwd
/c/Users/Acer_Nitro/Documents/SQL DE PROJECTS

Acer_Nitro@ORIFU UCRT64 ~/Documents/SQL DE PROJECTS (master)
$ ls -a
./  ../  .git/  LESSONS/

Acer_Nitro@ORIFU UCRT64 ~/Documents/SQL DE PROJECTS (master)
$ git init
Reinitialized existing Git repository in C:/Users/Acer_Nitro/Documents/SQL DE PROJECTS/.git/

Acer_Nitro@ORIFU UCRT64 ~/Documents/SQL DE PROJECTS (master)
$ ls -a
./  ../  .git/  LESSONS/

Acer_Nitro@ORIFU UCRT64 ~/Documents/SQL DE PROJECTS (master)
$ git branch -m main

Acer_Nitro@ORIFU UCRT64 ~/Documents/SQL DE PROJECTS (master)
$ pwd
/c/Users/Acer_Nitro/Documents/SQL DE PROJECTS

Acer_Nitro@ORIFU UCRT64 ~/Documents/SQL DE PROJECTS (master)
$ ls -a
./  ../  .git/  LESSONS/

Acer_Nitro@ORIFU UCRT64 ~/Documents/SQL DE PROJECTS (master)
$ git init
Reinitialized existing Git repository in C:/Users/Acer_Nitro/Documents/SQL DE PROJECTS/.git/

Acer_Nitro@ORIFU UCRT64 ~/Documents/SQL DE PROJECTS (master)
$ ls -a
./  ../  .git/  LESSONS/

Acer_Nitro@ORIFU UCRT64 ~/Documents/SQL DE PROJECTS (master)
$ git add "LESSONS/1. EDA/1.Top_demanded_skills.sql"

Acer_Nitro@ORIFU UCRT64 ~/Documents/SQL DE PROJECTS (master)
$ git add "LESSONS/1. EDA/2. Top_paying_skills.sql"

Acer_Nitro@ORIFU UCRT64 ~/Documents/SQL DE PROJECTS (master)
$ git add "LESSONS/1. EDA/3. Optimal_skills.sql"

Acer_Nitro@ORIFU UCRT64 ~/Documents/SQL DE PROJECTS (master)
$ git commit
[master (root-commit) 728b46f] Initial Commit
 3 files changed, 334 insertions(+)
 create mode 100644 LESSONS/1. EDA/1.Top_demanded_skills.sql
 create mode 100644 LESSONS/1. EDA/2. Top_paying_skills.sql
 create mode 100644 LESSONS/1. EDA/3. Optimal_skills.sql

Acer_Nitro@ORIFU UCRT64 ~/Documents/SQL DE PROJECTS (master)
$ git branch -m master main

Acer_Nitro@ORIFU UCRT64 ~/Documents/SQL DE PROJECTS (main)
$ git status
On branch main
Untracked files:
  (use "git add <file>..." to include in what will be committed)
        LESSONS/1.1 SQL & Database Setup_Motherduck.sql
        LESSONS/1.10 Data_Modelling.sql
        LESSONS/1.11 JOINs.sql
        LESSONS/1.12 Order_Execution.sql
        LESSONS/1.13 Project1_Intro.sql
        LESSONS/1.2 Basic Keywords_Motherduck.sql
        LESSONS/1.20 Data_types.sql
        LESSONS/1.21 DDL_DML_Pt1.sql
        LESSONS/1.22 DDL_DML_Pt2.sql
        LESSONS/1.23 Subquery_CTE.sql
        LESSONS/1.24 Priority_jobs_snapshot.sql
        LESSONS/1.24 Priority_roles.sql
        LESSONS/1.25 Case_expressions.sql
        LESSONS/1.26 Date_functions.sql
        LESSONS/1.27 Set_operators.sql
        LESSONS/1.28 Text NULL function.sql
        LESSONS/1.3 Operators_Motherduck.sql
        LESSONS/1.30 Window_functions.sql
        LESSONS/1.31 Nested_functions.sql
        LESSONS/1.4 Wildcards or Alias_Motherduck.sql
        LESSONS/1.5 Aritmetic Operators_Motherduck.sql
        LESSONS/1.6 Aggregate Functions_Motherduck.sql
        LESSONS/1.9 VS_Code_Intro.sql
        LESSONS/2. DW MART BUILD/
        LESSONS/Git Github Part 1.sql
        LESSONS/git.json

nothing added to commit but untracked files present (use "git add" to track)

Acer_Nitro@ORIFU UCRT64 ~/Documents/SQL DE PROJECTS (main)
$ git log -n 2
commit 728b46fbf938b5e57ec3498d1593bc7d9e3d382b (HEAD -> main)

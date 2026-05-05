1. CREATE DATABASE (on prompt)

postgres=# \l
 Name    |  Owner   | Encoding | Locale Provider |          Collate           |           Ctype            | Locale | ICU Rules |   Access privileges
-----------+----------+----------+-----------------+----------------------------+----------------------------+--------+-----------+-----------------------
 postgres  | postgres | UTF8     | libc            | English_United States.1252 | English_United States.1252 |        |           |
 template0 | postgres | UTF8     | libc            | English_United States.1252 | English_United States.1252 |        |           | =c/postgres          +
           |          |          |                 |                            |                            |        |           | postgres=CTc/postgres
 template1 | postgres | UTF8     | libc            | English_United States.1252 | English_United States.1252 |        |           | =c/postgres          +
           |          |          |                 |                            |                            |        |           | postgres=CTc/postgres
 test      | postgres | UTF8     | libc            | English_United States.1252 | English_United States.1252 |        |           |

CREATE DATABASE test;
CREATE DATABASE

2. CONNECT TO DATABASES (on prompt)
~psql --help
~psql -h localhost -p 5432 - test
test=# \q

postgres=# \c test
You are now connected to database "test" as user "postgres".
test=# \c postgres
You are now connected to database "postgres" as user "postgres".

3. VERY DANGEROUS COMMAND
postgres=# DROP DATABASE test;
DROP DATABASE
postgres=# \l
                                                                    List of databases
   Name    |  Owner   | Encoding | Locale Provider |          Collate           |           Ctype            | Locale | ICU Rules |   Access privileges
-----------+----------+----------+-----------------+----------------------------+----------------------------+--------+-----------+-----------------------
 postgres  | postgres | UTF8     | libc            | English_United States.1252 | English_United States.1252 |        |           |
 template0 | postgres | UTF8     | libc            | English_United States.1252 | English_United States.1252 |        |           | =c/postgres          +
           |          |          |                 |                            |                            |        |           | postgres=CTc/postgres
 template1 | postgres | UTF8     | libc            | English_United States.1252 | English_United States.1252 |        |           | =c/postgres          +
           |          |          |                 |                            |                            |        |           | postgres=CTc/postgres
(3 rows)

FIX IT : postgres=# CREATE DATABASE test;
CREATE DATABASE
postgres=# \l
                                                                    List of databases
   Name    |  Owner   | Encoding | Locale Provider |          Collate           |           Ctype            | Locale | ICU Rules |   Access privileges
-----------+----------+----------+-----------------+----------------------------+----------------------------+--------+-----------+-----------------------
 postgres  | postgres | UTF8     | libc            | English_United States.1252 | English_United States.1252 |        |           |
 template0 | postgres | UTF8     | libc            | English_United States.1252 | English_United States.1252 |        |           | =c/postgres          +
           |          |          |                 |                            |                            |        |           | postgres=CTc/postgres
 template1 | postgres | UTF8     | libc            | English_United States.1252 | English_United States.1252 |        |           | =c/postgres          +
           |          |          |                 |                            |                            |        |           | postgres=CTc/postgres
 test      | postgres | UTF8     | libc            | English_United States.1252 | English_United States.1252 |        |           |
(4 rows)

4. CREATING TABLES WITHOUT CONSTRAINTS (on prompt)

test=# CREATE TABLE person (
test(# id INT,
test(# first_name VARCHAR(50),
test(# last_name VARCHAR(50),
test(# gender VARCHAR(7),
test(# date_of_birth DATE );
CREATE TABLE
test=# \d
         List of relations
 Schema |  Name  | Type  |  Owner
--------+--------+-------+----------
 public | person | table | postgres
(1 row)

test=# \d person
                         Table "public.person"
    Column     |         Type          | Collation | Nullable | Default
---------------+-----------------------+-----------+----------+---------
 id            | integer               |           |          |
 first_name    | character varying(50) |           |          |
 last_name     | character varying(50) |           |          |
 gender        | character varying(7)  |           |          |
 date_of_birth | date                  |           |          |

5. CREATING TABLES WITH CONSTRAINTS  (on prompt)
test=# DROP TABLE person;
DROP TABLE

postgres=# \c test
You are now connected to database "test" as user "postgres".
test=# CREATE TABLE person (
test(# id BIGSERIAL NOT NULL PRIMARY KEY,
test(# first_name VARCHAR(50) NOT NULL,
test(# last_name VARCHAR(50) NOT NULL,
test(# gender VARCHAR(7) NOT NULL,
test(# date_of_birth DATE NOT NULL,
test(# email VARCHAR(150) );
CREATE TABLE

test=# \d
 List of relations
 Schema |     Name      |   Type   |  Owner
--------+---------------+----------+----------
 public | person        | table    | postgres
 public | person_id_seq | sequence | postgres
(2 rows)

test=# \d person
                                       Table "public.person"
    Column     |          Type          | Collation | Nullable |              Default
---------------+------------------------+-----------+----------+------------------------------------
 id            | bigint                 |           | not null | nextval('person_id_seq'::regclass)
 first_name    | character varying(50)  |           | not null |
 last_name     | character varying(50)  |           | not null |
 gender        | character varying(7)   |           | not null |
 date_of_birth | date                   |           | not null |
 email         | character varying(150) |           |          |
Indexes:
    "person_pkey" PRIMARY KEY, btree (id)

6. INSERT INTO              (on prompt)
test=# \d
              List of relations
 Schema |     Name      |   Type   |  Owner
--------+---------------+----------+----------
 public | person        | table    | postgres
 public | person_id_seq | sequence | postgres
(2 rows)


test=# \dt
           List of tables
 Schema |  Name  | Type  |  Owner
--------+--------+-------+----------
 public | person | table | postgres
(1 row)

test=# INSERT INTO person (first_name, last_name,gender, date_of_birth)
test-# VALUES ('Anne', 'Smith', 'FEMALE', date '1988-01-09');
INSERT 0 1
test=# INSERT INTO person (first_name, last_name, gender, date_of_birth, email)
test-# VALUES ('Jake', 'Jones', 'MALE', date '1990-12-31', 'jake@gmail.com');
INSERT 0 1
test=# SELECT * FROM person;
 id | first_name | last_name | gender | date_of_birth |     email
----+------------+-----------+--------+---------------+----------------
  1 | Anne       | Smith     | FEMALE | 1988-01-09    |
  2 | Jake       | Jones     | MALE   | 1990-12-31    | jake@gmail.com
(2 rows)

7. Generate 1000 Rows with Mockaroo          (on prompt)

test-# \d person
                                       Table "public.person"
    Column     |          Type          | Collation | Nullable |              Default         
---------------+------------------------+-----------+----------+------------------------------------
 id            | bigint                 |           | not null | nextval('person_id_seq'::regclass)
 first_name    | character varying(50)  |           | not null |
 last_name     | character varying(50)  |           | not null |
 gender        | character varying(7)   |           | not null |
 date_of_birth | date                   |           | not null |
 email         | character varying(150) |           |          |
Indexes:
    "person_pkey" PRIMARY KEY, btree (id)

test=# ALTER TABLE person
test-# ALTER COLUMN gender TYPE VARCHAR(20);
ALTER TABLE
test=# TRUNCATE TABLE person;
TRUNCATE TABLE
test=# \i 'C:/Users/Acer_Nitro/Downloads/person.sql'
psql:C:/Users/Acer_Nitro/Downloads/person.sql:8: ERROR:  relation "person" already exists
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1

test=# TRUNCATE TABLE person RESTART IDENTITY;
TRUNCATE TABLE
test=# \i 'C:/Users/Acer_Nitro/Downloads/person.sql'
psql:C:/Users/Acer_Nitro/Downloads/person.sql:8: ERROR:  relation "person" already exists
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1

test=# SELECT * FROM person;
  id  |  first_name   |   last_name    |   gender    | date_of_birth |                email                 |          country_of_birth
------+---------------+----------------+-------------+---------------+--------------------------------------+------------------------------------
    1 | Chic          | Turpey         | Male        | 2018-05-15    | cturpey0@ask.com                     | Indonesia
    2 | Archer        | Swatheridge    | Male        | 2018-07-11    | aswatheridge1@elpais.com             | China
    3 | Amble         | Elbourne       | Male        | 2018-05-15    | aelbourne2@prlog.org                 | Japan
    4 | Nance         | Housaman       | Female      | 2017-12-31    | nhousaman3@netlog.com                | Kyrgyzstan
    5 | Marsha        | Betterton      | Non-binary  | 2018-11-16    | mbetterton4@cbslocal.com             | United States
    6 | Julianne      | McVaugh        | Polygender  | 2018-01-21    | jmcvaugh5@vistaprint.com             | China
    7 | Keith         | Kensitt        | Male        | 2018-02-12    | kkensitt6@imageshack.us              | Zimbabwe
    8 | Jozef         | Bariball       | Male        | 2017-12-05    | jbariball7@free.fr                   | United States
    9 | D'arcy        | Capron         | Genderqueer | 2018-01-30    | dcapron8@sourceforge.net             | South Korea
   10 | Mavis         | Rawlings       | Female      | 2018-01-31    | mrawlings9@imdb.com                  | Poland
   11 | Jolie         | Quilter        | Female      | 2018-10-25    | jquiltera@nps.gov                    | Ecuador
   12 | Maryann       | Gensavage      | Female      | 2018-11-05    | mgensavageb@homestead.com            | Guinea-Bissau
   13 | Odo           | Chilver        | Male        | 2018-08-19    | ochilverc@ca.gov                     | Indonesia
   14 | Charlton      | Brolechan      | Male        | 2018-05-18    | cbrolechand@psu.edu                  | Pakistan
   15 | Jasmin        | Mousdall       | Genderfluid | 2018-06-28    | jmousdalle@ox.ac.uk                  | Norway
   16 | Georgena      | Weldon         | Non-binary  | 2018-04-29    | gweldonf@marriott.com                | Kazakhstan
   17 | Anthiathia    | Letham         | Female      | 2018-03-31    | alethamg@ezinearticles.com           | Japan
   18 | Mahmoud       | MacKimm        | Male        | 2018-04-09    | mmackimmh@omniture.com               | Vietnam
   19 | Jeramie       | Matsell        | Genderfluid | 2018-06-06    | jmatselli@businesswire.com           | Poland
   20 | Dietrich      | Siehard        | Male        | 2018-04-16    | dsiehardj@miitbeian.gov.cn           | China
   21 | Bernard       | Millward       | Male        | 2018-07-05    | bmillwardk@latimes.com               | Indonesia
   22 | Pablo         | Marde          | Male        | 2018-03-23    | pmardel@youtu.be                     | Morocco
   23 | Yovonnda      | Joney          | Female      | 2018-03-30    | yjoneym@paypal.com                   | Laos
   24 | Denice        | Stallon        | Female      | 2018-06-30    | dstallonn@seattletimes.com           | Chile
   25 | Nicola        | Terzza         | Male        | 2018-07-24    | nterzzao@blinklist.com               | Indonesia
   26 | Maitilde      | Millhill       | Female      | 2018-09-26    | mmillhillp@mail.ru                   | Portugal
   27 | Bella         | Andryunin      | Female      | 2018-01-21    | bandryuninq@edublogs.org             | Indonesia
   28 | Gil           | Finley         | Male        | 2018-10-13    | gfinleyr@cdc.gov                     | Canada
   29 | Willard       | Keeton         | Polygender  | 2018-07-09    | wkeetons@cbsnews.com                 | Greece
   30 | Pamela        | Hubach         | Female      | 2018-03-31    | phubacht@sphinn.com                  | France
   31 | Giuditta      | Klewi          | Female      | 2018-04-13    | gklewiu@mayoclinic.com               | Indonesia
   32 | Farlay        | Tayspell       | Polygender  | 2018-03-22    | ftayspellv@forbes.com                | Brazil
   33 | Lyda          | Himpson        | Female      | 2018-10-30    | lhimpsonw@yolasite.com               | Italy
   34 | Cami          | Sisse          | Agender     | 2018-09-11    | csissex@github.com                   | China
   35 | Gussi         | Elgee          | Female      | 2017-12-08    | gelgeey@irs.gov                      | Brazil
   36 | Boy           | O' Markey      | Male        | 2018-06-24    | bomarkeyz@bbc.co.uk                  | Poland
   37 | Lemuel        | Crasford       | Male        | 2017-12-25    | lcrasford10@spotify.com              | Canada
   38 | Florrie       | Orwell         | Female      | 2018-02-16    | forwell11@clickbank.net              | Uzbekistan
   39 | Willdon       | Bussey         | Male        | 2018-01-07    | wbussey12@flavors.me                 | Indonesia
   40 | Lotti         | Dyte           | Female      | 2018-11-01    | ldyte13@a8.net                       | China
   41 | Ronda         | Whanstall      | Female      | 2018-05-17    | rwhanstall14@paginegialle.it         | China
   42 | Mickie        | Adicot         | Female      | 2018-09-16    | madicot15@chron.com                  | Japan
   43 | Chantal       | Ambroix        | Female      | 2018-08-12    | cambroix16@nifty.com                 | Belarus
   44 | Christoph     | Hawkey         | Male        | 2018-03-19    | chawkey17@taobao.com                 | Philippines
-- More  --

8. SELECT FROM           (on prompt)
test=# SELECT * FROM person;
id | first_name | last_name | gender | date_of_birth |     email
----+------------+-----------+--------+---------------+----------------
  1 | Anne       | Smith     | FEMALE | 1988-01-09    |
  2 | Jake       | Jones     | MALE   | 1990-12-31    | jake@gmail.com
(2 rows)

test=# SELECT * first_name * FROM person;
  first_name 
 -------------
 Anne
 Jake
 (2 rows)

9. ORDER BY       (on prompt)

test=# SELECT * FROM person;
test=# 1 2 3 4 5 ASC
test=# 5 4 3 2 1 DESC

test=# SELECT * FROM person ORDER BY country_of_birth;
  id  |  first_name   |   last_name    |   gender    | date_of_birth |                email                 |          country_of_birth
------+---------------+----------------+-------------+---------------+--------------------------------------+------------------------------------
  776 | Raddy         | McKerron       | Male        | 2018-02-12    | rmckerronlj@china.com.cn             | Afghanistan
  385 | Gay           | Greg           | Male        | 2018-03-15    | ggregao@instagram.com                | Afghanistan
  646 | Barn          | Ordish         | Male        | 2018-11-03    | bordishhx@addthis.com                | Afghanistan
  326 | Blithe        | Olesen         | Female      | 2017-12-24    | bolesen91@sohu.com                   | Afghanistan
   91 | Myriam        | Mostyn         | Female      | 2018-08-30    | mmostyn2i@yale.edu                   | Afghanistan
  601 | King          | Eite           | Male        | 2018-04-07    | keitego@globo.com                    | Afghanistan
  181 | Barbee        | Yeaman         | Female      | 2018-07-07    | byeaman50@unblog.fr                  | Albania
  555 | Sheba         | Paliser        | Polygender  | 2018-06-03    | spaliserfe@bizjournals.com           | Antigua and Barbuda
  307 | Alida         | Benallack      | Female      | 2018-02-28    | abenallack8i@angelfire.com           | Argentina
  479 | Rube          | Moles          | Male        | 2018-08-04    | rmolesda@weibo.com                   | Argentina
  952 | Orazio        | Gosland        | Male        | 2018-09-07    | ogoslandqf@topsy.com                 | Argentina
  892 | Beitris       | Doblin         | Female      | 2018-09-08    | bdoblinor@nyu.edu                    | Argentina
  461 | Maighdiln     | Cordsen        | Bigender    | 2018-04-26    | mcordsencs@google.ru                 | Argentina
  985 | Rolph         | Postle         | Male        | 2018-06-19    | rpostlerc@indiatimes.com             | Argentina
  590 | Marlee        | Hawtry         | Female      | 2018-11-13    | mhawtrygd@quantcast.com              | Argentina
  707 | Orelle        | Bartoli        | Female      | 2018-11-03    | obartolijm@dailymotion.com           | Argentina
  886 | Magdalena     | Gilcriest      | Female      | 2018-05-08    | mgilcriestol@goo.gl                  | Argentina
  959 | Novelia       | Browse         | Female      | 2018-06-12    | nbrowseqm@va.gov                     | Argentina
-- More  --

test=# SELECT * FROM person ORDER BY country_of_birth ASC;
test=# SELECT * FROM person ORDER BY country_of_birth DESC;
test=# SELECT * FROM person ORDER BY id DESC;
test=# SELECT * FROM person ORDER BY id;
test=# SELECT * FROM person ORDER BY first_name;
test=# SELECT * FROM person ORDER BY first_name DESC;

10. DISTINCT
test=# SELECT country_of_birth FROM person;
 country_of_birth
------------------------------------
 Indonesia
 China
 Japan
 Kyrgyzstan
 United States
 China
 Zimbabwe
 United States
 South Korea
 Poland
 Ecuador
 Guinea-Bissau
 Indonesia
 Pakistan
 Norway
 Kazakhstan
 Japan
 Vietnam
 Poland
 China
 Indonesia
 Morocco
 Laos
 Chile
 Indonesia
 Portugal
 Indonesia
-- More  --

test=# SELECT country_of_birth FROM person ORDER BY country_of_birth;
 country_of_birth
------------------------------------
 Afghanistan
 Afghanistan
 Afghanistan
 Afghanistan
 Afghanistan
 Afghanistan
 Albania
 Antigua and Barbuda
 Argentina
 Argentina
 Argentina
 Argentina
 Argentina
 Argentina
 Argentina
 Argentina
 Argentina
 Argentina
 Argentina
 Argentina
 Argentina
 Argentina
 Argentina
 Argentina
 Argentina
 Argentina
 Armenia
 Armenia
 Armenia
-- More  --

11. Where Clause and AND      (on prompt)

test=# SELECT * FROM person WHERE gender = 'Female';
 id  | first_name  |  last_name   | gender | date_of_birth |                email                 |         country_of_birth
-----+-------------+--------------+--------+---------------+--------------------------------------+----------------------------------
   4 | Nance       | Housaman     | Female | 2017-12-31    | nhousaman3@netlog.com                | Kyrgyzstan
  10 | Mavis       | Rawlings     | Female | 2018-01-31    | mrawlings9@imdb.com                  | Poland
  11 | Jolie       | Quilter      | Female | 2018-10-25    | jquiltera@nps.gov                    | Ecuador
  12 | Maryann     | Gensavage    | Female | 2018-11-05    | mgensavageb@homestead.com            | Guinea-Bissau
  17 | Anthiathia  | Letham       | Female | 2018-03-31    | alethamg@ezinearticles.com           | Japan
  23 | Yovonnda    | Joney        | Female | 2018-03-30    | yjoneym@paypal.com                   | Laos
  24 | Denice      | Stallon      | Female | 2018-06-30    | dstallonn@seattletimes.com           | Chile
  26 | Maitilde    | Millhill     | Female | 2018-09-26    | mmillhillp@mail.ru                   | Portugal
  27 | Bella       | Andryunin    | Female | 2018-01-21    | bandryuninq@edublogs.org             | Indonesia
  30 | Pamela      | Hubach       | Female | 2018-03-31    | phubacht@sphinn.com                  | France
  31 | Giuditta    | Klewi        | Female | 2018-04-13    | gklewiu@mayoclinic.com               | Indonesia
  33 | Lyda        | Himpson      | Female | 2018-10-30    | lhimpsonw@yolasite.com               | Italy
  35 | Gussi       | Elgee        | Female | 2017-12-08    | gelgeey@irs.gov                      | Brazil
  38 | Florrie     | Orwell       | Female | 2018-02-16    | forwell11@clickbank.net              | Uzbekistan
  40 | Lotti       | Dyte         | Female | 2018-11-01    | ldyte13@a8.net                       | China
  41 | Ronda       | Whanstall    | Female | 2018-05-17    | rwhanstall14@paginegialle.it         | China
  42 | Mickie      | Adicot       | Female | 2018-09-16    | madicot15@chron.com                  | Japan
  43 | Chantal     | Ambroix      | Female | 2018-08-12    | cambroix16@nifty.com                 | Belarus
  45 | Georgette   | Alltimes     | Female | 2018-06-24    | galltimes18@un.org                   | China
  48 | Koral       | Bennett      | Female | 2018-08-04    | kbennett1b@timesonline.co.uk         | Brazil
  51 | Peggie      | Tizard       | Female | 2017-12-22    | ptizard1e@independent.co.uk          | China
  52 | Ketti       | Bursell      | Female | 2017-12-13    | kbursell1f@pagesperso-orange.fr      | Armenia
  53 | Saundra     | Smyley       | Female | 2018-06-17    | ssmyley1g@shinystat.com              | Brazil
  57 | Nerita      | Medeway      | Female | 2018-10-11    | nmedeway1k@icio.us                   | China
  58 | Brandi      | Ellerby      | Female | 2018-06-05    | bellerby1l@youtu.be                  | Russia
-- More  --

test=# SELECT * FROM person WHERE gender = 'Male';
id  |  first_name   |   last_name    | gender | date_of_birth |                email                 |          country_of_birth
------+---------------+----------------+--------+---------------+--------------------------------------+------------------------------------
    1 | Chic          | Turpey         | Male   | 2018-05-15    | cturpey0@ask.com                     | Indonesia
    2 | Archer        | Swatheridge    | Male   | 2018-07-11    | aswatheridge1@elpais.com             | China
    3 | Amble         | Elbourne       | Male   | 2018-05-15    | aelbourne2@prlog.org                 | Japan
    7 | Keith         | Kensitt        | Male   | 2018-02-12    | kkensitt6@imageshack.us              | Zimbabwe
    8 | Jozef         | Bariball       | Male   | 2017-12-05    | jbariball7@free.fr                   | United States
   13 | Odo           | Chilver        | Male   | 2018-08-19    | ochilverc@ca.gov                     | Indonesia
   14 | Charlton      | Brolechan      | Male   | 2018-05-18    | cbrolechand@psu.edu                  | Pakistan
   18 | Mahmoud       | MacKimm        | Male   | 2018-04-09    | mmackimmh@omniture.com               | Vietnam
   20 | Dietrich      | Siehard        | Male   | 2018-04-16    | dsiehardj@miitbeian.gov.cn           | China
   21 | Bernard       | Millward       | Male   | 2018-07-05    | bmillwardk@latimes.com               | Indonesia
   22 | Pablo         | Marde          | Male   | 2018-03-23    | pmardel@youtu.be                     | Morocco
   25 | Nicola        | Terzza         | Male   | 2018-07-24    | nterzzao@blinklist.com               | Indonesia
   28 | Gil           | Finley         | Male   | 2018-10-13    | gfinleyr@cdc.gov                     | Canada
   36 | Boy           | O' Markey      | Male   | 2018-06-24    | bomarkeyz@bbc.co.uk                  | Poland
   37 | Lemuel        | Crasford       | Male   | 2017-12-25    | lcrasford10@spotify.com              | Canada
   39 | Willdon       | Bussey         | Male   | 2018-01-07    | wbussey12@flavors.me                 | Indonesia
   44 | Christoph     | Hawkey         | Male   | 2018-03-19    | chawkey17@taobao.com                 | Philippines
   46 | Giraud        | Van der Kruijs | Male   | 2018-04-27    | gvanderkruijs19@ucla.edu             | China
   47 | Ryun          | Lathan         | Male   | 2018-03-19    | rlathan1a@twitpic.com                | Vietnam
   49 | Deane         | Lafee          | Male   | 2018-04-22    | dlafee1c@barnesandnoble.com          | Poland
   50 | Michail       | Mellodey       | Male   | 2018-06-24    | mmellodey1d@prnewswire.com           | Laos
   54 | Bradford      | Buffham        | Male   | 2018-01-22    | bbuffham1h@yellowpages.com           | Poland
   56 | Desmund       | Beverage       | Male   | 2018-05-10    | dbeverage1j@java.com                 | Brazil
   60 | Zaccaria      | Cassie         | Male   | 2018-11-04    | zcassie1n@de.vu                      | Indonesia
   61 | Giffy         | Cantrill       | Male   | 2017-11-27    | gcantrill1o@webs.com                 | Poland
-- More  --

test=# SELECT * FROM person WHERE gender = 'Male' AND country_of_birth 'Poland';
 id  | first_name | last_name  | gender | date_of_birth |            email            | country_of_birth
-----+------------+------------+--------+---------------+-----------------------------+------------------
  36 | Boy        | O' Markey  | Male   | 2018-06-24    | bomarkeyz@bbc.co.uk         | Poland
  49 | Deane      | Lafee      | Male   | 2018-04-22    | dlafee1c@barnesandnoble.com | Poland
  54 | Bradford   | Buffham    | Male   | 2018-01-22    | bbuffham1h@yellowpages.com  | Poland
  61 | Giffy      | Cantrill   | Male   | 2017-11-27    | gcantrill1o@webs.com        | Poland
 107 | Erroll     | Pharrow    | Male   | 2018-05-19    | epharrow2y@opera.com        | Poland
 142 | Victoir    | Langsdon   | Male   | 2018-09-23    | vlangsdon3x@dedecms.com     | Poland
 158 | Chrissy    | Dunbar     | Male   | 2018-03-10    | cdunbar4d@livejournal.com   | Poland
 336 | Hilliard   | MacAlinden | Male   | 2018-09-27    | hmacalinden9b@time.com      | Poland
 383 | Merwin     | Gadsby     | Male   | 2018-09-27    | mgadsbyam@webmd.com         | Poland
 450 | Stanislas  | Giacobini  | Male   | 2018-07-16    | sgiacobinich@china.com.cn   | Poland
 456 | Jakie      | Semiras    | Male   | 2018-09-28    | jsemirascn@cnn.com          | Poland
 473 | Gill       | Petrov     | Male   | 2018-06-04    | gpetrovd4@freewebs.com      | Poland
 485 | Allayne    | Paler      | Male   | 2018-11-20    | apalerdg@tinypic.com        | Poland
 622 | Dimitri    | Vinas      | Male   | 2018-02-15    | dvinash9@upenn.edu          | Poland
 630 | Lucho      | Torfin     | Male   | 2018-07-15    | ltorfinhh@globo.com         | Poland
 748 | Pauly      | O'Hara     | Male   | 2018-03-01    | poharakr@opensource.org     | Poland
 904 | Godfrey    | Romero     | Male   | 2018-06-08    | gromerop3@mtv.com           | Poland
 955 | Ansel      | Kroll      | Male   | 2018-07-18    | akrollqi@wunderground.com   | Poland
 983 | Tadio      | Jellings   | Male   | 2017-12-01    | tjellingsra@bing.com        | Poland
 (19 rows)

test=# SELECT * FROM person WHERE gender = 'Male' AND (country_of_birth = 'Poland' OR country_of_birth = 'China');
 id  | first_name |   last_name    | gender | date_of_birth |              email              | country_of_birth
-----+------------+----------------+--------+---------------+---------------------------------+------------------
   2 | Archer     | Swatheridge    | Male   | 2018-07-11    | aswatheridge1@elpais.com        | China
  20 | Dietrich   | Siehard        | Male   | 2018-04-16    | dsiehardj@miitbeian.gov.cn      | China
  36 | Boy        | O' Markey      | Male   | 2018-06-24    | bomarkeyz@bbc.co.uk             | Poland
  46 | Giraud     | Van der Kruijs | Male   | 2018-04-27    | gvanderkruijs19@ucla.edu        | China
  49 | Deane      | Lafee          | Male   | 2018-04-22    | dlafee1c@barnesandnoble.com     | Poland
  54 | Bradford   | Buffham        | Male   | 2018-01-22    | bbuffham1h@yellowpages.com      | Poland
  61 | Giffy      | Cantrill       | Male   | 2017-11-27    | gcantrill1o@webs.com            | Poland
  62 | Niel       | Gocher         | Male   | 2018-03-27    | ngocher1p@nasa.gov              | China
  64 | Ty         | Fallen         | Male   | 2018-08-13    | tfallen1r@liveinternet.ru       | China
  65 | Kleon      | Casina         | Male   | 2018-08-23    | kcasina1s@dot.gov               | China
  75 | Domenico   | Verdun         | Male   | 2018-09-12    | dverdun22@msu.edu               | China
  85 | Nickolai   | Maskew         | Male   | 2018-04-10    | nmaskew2c@slashdot.org          | China
 107 | Erroll     | Pharrow        | Male   | 2018-05-19    | epharrow2y@opera.com            | Poland
 108 | Ruben      | Mattis         | Male   | 2018-11-12    | rmattis2z@wikia.com             | China
 132 | Ingamar    | McQuarrie      | Male   | 2018-08-16    | imcquarrie3n@seesaa.net         | China
 142 | Victoir    | Langsdon       | Male   | 2018-09-23    | vlangsdon3x@dedecms.com         | Poland
 149 | Omero      | Taile          | Male   | 2018-05-08    | otaile44@surveymonkey.com       | China
 157 | Thor       | Swait          | Male   | 2018-04-19    | tswait4c@wp.com                 | China
 158 | Chrissy    | Dunbar         | Male   | 2018-03-10    | cdunbar4d@livejournal.com       | Poland
 161 | Haywood    | Marzellano     | Male   | 2018-01-14    | hmarzellano4g@dot.gov           | China
 170 | Luca       | Lambourne      | Male   | 2018-07-12    | llambourne4p@yolasite.com       | China
 172 | Colan      | Rive           | Male   | 2018-03-06    | crive4r@livejournal.com         | China
 174 | Jayme      | Vlasyev        | Male   | 2018-03-25    | jvlasyev4t@angelfire.com        | China
 176 | Kiel       | Laughlan       | Male   | 2018-08-12    | klaughlan4v@un.org              | China
 206 | Cos        | Marklin        | Male   | 2018-06-22    | cmarklin5p@photobucket.com      | China
 214 | Filbert    | Suff           | Male   | 2018-03-06    | fsuff5x@linkedin.com            | China
 241 | Connie     | Ordish         | Male   | 2018-10-17    | cordish6o@cbc.ca                | China
-- More  --

test=# SELECT * FROM person WHERE gender = 'Male' AND (country_of_birth = 'Poland' OR country_of_birth = 'China') AND last_name = 'Klulisek';
 id  | first_name | last_name | gender | date_of_birth |         email          | country_of_birth
-----+------------+-----------+--------+---------------+------------------------+------------------
 750 | Kristo     | Klulisek  | Male   | 2018-02-25    | kklulisekkt@dion.ne.jp | China
(1 row)

12. COMPARISON OPERATORS       (on prompt)

test=# SELECT 1 = 1;
 ?column?
----------
 t
(1 row)

test=# SELECT 1 = 2;
 ?column?
----------
 f
(1 row)

test=# SELECT 1 < 2;
 ?column?
----------
 t
(1 row)

 SELECT 1 <= 2;
 ?column?
----------
 t
(1 row)

SELECT 1 < 1;
 ?column?
----------
 f
(1 row)

test=# SELECT 1 <= 1;
 ?column?
----------
 t
(1 row)

test=# SELECT 1 >= 1;
 ?column?
----------
 t
(1 row)

test=# SELECT 1<> 2;
 ?column?
----------
 t
(1 row)

13. LIMIT, OFFSET & FETCH       (on prompt)

test=# SELECT * FROM person LIMIT 5;
 id | first_name |  last_name  |   gender   | date_of_birth |          email           | country_of_birth
----+------------+-------------+------------+---------------+--------------------------+------------------
  1 | Chic       | Turpey      | Male       | 2018-05-15    | cturpey0@ask.com         | Indonesia
  2 | Archer     | Swatheridge | Male       | 2018-07-11    | aswatheridge1@elpais.com | China
  3 | Amble      | Elbourne    | Male       | 2018-05-15    | aelbourne2@prlog.org     | Japan
  4 | Nance      | Housaman    | Female     | 2017-12-31    | nhousaman3@netlog.com    | Kyrgyzstan
  5 | Marsha     | Betterton   | Non-binary | 2018-11-16    | mbetterton4@cbslocal.com | United States
(5 rows)

test=# SELECT * FROM person OFFSET 5 LIMIT 5;
 id | first_name | last_name |   gender    | date_of_birth |          email           | country_of_birth
----+------------+-----------+-------------+---------------+--------------------------+------------------
  6 | Julianne   | McVaugh   | Polygender  | 2018-01-21    | jmcvaugh5@vistaprint.com | China
  7 | Keith      | Kensitt   | Male        | 2018-02-12    | kkensitt6@imageshack.us  | Zimbabwe
  8 | Jozef      | Bariball  | Male        | 2017-12-05    | jbariball7@free.fr       | United States
  9 | D'arcy     | Capron    | Genderqueer | 2018-01-30    | dcapron8@sourceforge.net | South Korea
 10 | Mavis      | Rawlings  | Female      | 2018-01-31    | mrawlings9@imdb.com      | Poland
(5 rows)

test=# SELECT * FROM person OFFSET 5;;
  id  |  first_name   |   last_name    |   gender    | date_of_birth |                email                 |          country_of_birth
------+---------------+----------------+-------------+---------------+--------------------------------------+------------------------------------
    6 | Julianne      | McVaugh        | Polygender  | 2018-01-21    | jmcvaugh5@vistaprint.com             | China
    7 | Keith         | Kensitt        | Male        | 2018-02-12    | kkensitt6@imageshack.us              | Zimbabwe
    8 | Jozef         | Bariball       | Male        | 2017-12-05    | jbariball7@free.fr                   | United States
    9 | D'arcy        | Capron         | Genderqueer | 2018-01-30    | dcapron8@sourceforge.net             | South Korea
   10 | Mavis         | Rawlings       | Female      | 2018-01-31    | mrawlings9@imdb.com                  | Poland
   11 | Jolie         | Quilter        | Female      | 2018-10-25    | jquiltera@nps.gov                    | Ecuador
   12 | Maryann       | Gensavage      | Female      | 2018-11-05    | mgensavageb@homestead.com            | Guinea-Bissau
   13 | Odo           | Chilver        | Male        | 2018-08-19    | ochilverc@ca.gov                     | Indonesia
   14 | Charlton      | Brolechan      | Male        | 2018-05-18    | cbrolechand@psu.edu                  | Pakistan
   15 | Jasmin        | Mousdall       | Genderfluid | 2018-06-28    | jmousdalle@ox.ac.uk                  | Norway
   16 | Georgena      | Weldon         | Non-binary  | 2018-04-29    | gweldonf@marriott.com                | Kazakhstan   17 | Anthiathia    | Letham         | Female      | 2018-03-31    | alethamg@ezinearticles.com           | Japan
   18 | Mahmoud       | MacKimm        | Male        | 2018-04-09    | mmackimmh@omniture.com               | Vietnam
   19 | Jeramie       | Matsell        | Genderfluid | 2018-06-06    | jmatselli@businesswire.com           | Poland
   20 | Dietrich      | Siehard        | Male        | 2018-04-16    | dsiehardj@miitbeian.gov.cn           | China
   21 | Bernard       | Millward       | Male        | 2018-07-05    | bmillwardk@latimes.com               | Indonesia
   22 | Pablo         | Marde          | Male        | 2018-03-23    | pmardel@youtu.be                     | Morocco
   23 | Yovonnda      | Joney          | Female      | 2018-03-30    | yjoneym@paypal.com                   | Laos
   24 | Denice        | Stallon        | Female      | 2018-06-30    | dstallonn@seattletimes.com           | Chile
   25 | Nicola        | Terzza         | Male        | 2018-07-24    | nterzzao@blinklist.com               | Indonesia
   26 | Maitilde      | Millhill       | Female      | 2018-09-26    | mmillhillp@mail.ru                   | Portugal
   27 | Bella         | Andryunin      | Female      | 2018-01-21    | bandryuninq@edublogs.org             | Indonesia
-- More  --

test=# SELECT * FROM person OFFSET 5 FETCH FIRST 5 ROW ONLY;
 id | first_name | last_name |   gender    | date_of_birth |          email           | country_of_birth
----+------------+-----------+-------------+---------------+--------------------------+------------------
  6 | Julianne   | McVaugh   | Polygender  | 2018-01-21    | jmcvaugh5@vistaprint.com | China
  7 | Keith      | Kensitt   | Male        | 2018-02-12    | kkensitt6@imageshack.us  | Zimbabwe
  8 | Jozef      | Bariball  | Male        | 2017-12-05    | jbariball7@free.fr       | United States
  9 | D'arcy     | Capron    | Genderqueer | 2018-01-30    | dcapron8@sourceforge.net | South Korea
 10 | Mavis      | Rawlings  | Female      | 2018-01-31    | mrawlings9@imdb.com      | Poland
(5 rows)

14. IN    (on prompt)

test=# SELECT * FROM person WHERE country_of_birth = 'China'
test-# OR country_of_birth = 'FRANCE' OR country_of_birth = 'Brazil';

 id  | first_name |   last_name    |   gender    | date_of_birth |               email               | country_of_birth -----+------------+----------------+-------------+---------------+-----------------------------------+------------------   2 | Archer     | Swatheridge    | Male        | 2018-07-11    | aswatheridge1@elpais.com          | China
   6 | Julianne   | McVaugh        | Polygender  | 2018-01-21    | jmcvaugh5@vistaprint.com          | China
  20 | Dietrich   | Siehard        | Male        | 2018-04-16    | dsiehardj@miitbeian.gov.cn        | China
  32 | Farlay     | Tayspell       | Polygender  | 2018-03-22    | ftayspellv@forbes.com             | Brazil
  34 | Cami       | Sisse          | Agender     | 2018-09-11    | csissex@github.com                | China
  35 | Gussi      | Elgee          | Female      | 2017-12-08    | gelgeey@irs.gov                   | Brazil
  40 | Lotti      | Dyte           | Female      | 2018-11-01    | ldyte13@a8.net                    | China
  41 | Ronda      | Whanstall      | Female      | 2018-05-17    | rwhanstall14@paginegialle.it      | China
  45 | Georgette  | Alltimes       | Female      | 2018-06-24    | galltimes18@un.org                | China
  46 | Giraud     | Van der Kruijs | Male        | 2018-04-27    | gvanderkruijs19@ucla.edu          | China
  48 | Koral      | Bennett        | Female      | 2018-08-04    | kbennett1b@timesonline.co.uk      | Brazil
  51 | Peggie     | Tizard         | Female      | 2017-12-22    | ptizard1e@independent.co.uk       | China
  53 | Saundra    | Smyley         | Female      | 2018-06-17    | ssmyley1g@shinystat.com           | Brazil
  56 | Desmund    | Beverage       | Male        | 2018-05-10    | dbeverage1j@java.com              | Brazil
  57 | Nerita     | Medeway        | Female      | 2018-10-11    | nmedeway1k@icio.us                | China
  62 | Niel       | Gocher         | Male        | 2018-03-27    | ngocher1p@nasa.gov                | China
  63 | Hussein    | MacSweeney     | Male        | 2018-01-28    | hmacsweeney1q@cnet.com            | Brazil
  64 | Ty         | Fallen         | Male        | 2018-08-13    | tfallen1r@liveinternet.ru         | China
  65 | Kleon      | Casina         | Male        | 2018-08-23    | kcasina1s@dot.gov                 | China
  66 | Monique    | Pourveer       | Female      | 2017-12-19    | mpourveer1t@nbcnews.com           | China
  72 | Fawne      | Alyokhin       | Female      | 2018-10-16    | falyokhin1z@privacy.gov.au        | China
  75 | Domenico   | Verdun         | Male        | 2018-09-12    | dverdun22@msu.edu                 | China
  77 | Ajay       | Taaffe         | Female      | 2018-09-15    | ataaffe24@webs.com                | China
  83 | Leigha     | Sanpere        | Female      | 2018-07-16    | lsanpere2a@usda.gov               | China
  84 | Marilyn    | Backshall      | Female      | 2018-02-26    | mbackshall2b@over-blog.com        | Brazil
  85 | Nickolai   | Maskew         | Male        | 2018-04-10    | nmaskew2c@slashdot.org            | China
  90 | Natal      | Lindenboim     | Male        | 2018-09-30    | nlindenboim2h@google.com.br       | Brazil
-- More  --

test=# SELECT *
test-# FROM person
test-# WHERE country_of_birth IN ('China', 'Brazil', 'France');

   2 | Archer     | Swatheridge    | Male        | 2018-07-11    | aswatheridge1@elpais.com          | China
   6 | Julianne   | McVaugh        | Polygender  | 2018-01-21    | jmcvaugh5@vistaprint.com          | China
  20 | Dietrich   | Siehard        | Male        | 2018-04-16    | dsiehardj@miitbeian.gov.cn        | China
  30 | Pamela     | Hubach         | Female      | 2018-03-31    | phubacht@sphinn.com               | France
  32 | Farlay     | Tayspell       | Polygender  | 2018-03-22    | ftayspellv@forbes.com             | Brazil
  34 | Cami       | Sisse          | Agender     | 2018-09-11    | csissex@github.com                | China
  35 | Gussi      | Elgee          | Female      | 2017-12-08    | gelgeey@irs.gov                   | Brazil
  40 | Lotti      | Dyte           | Female      | 2018-11-01    | ldyte13@a8.net                    | China
  41 | Ronda      | Whanstall      | Female      | 2018-05-17    | rwhanstall14@paginegialle.it      | China
  45 | Georgette  | Alltimes       | Female      | 2018-06-24    | galltimes18@un.org                | China
  46 | Giraud     | Van der Kruijs | Male        | 2018-04-27    | gvanderkruijs19@ucla.edu          | China
  48 | Koral      | Bennett        | Female      | 2018-08-04    | kbennett1b@timesonline.co.uk      | Brazil
  51 | Peggie     | Tizard         | Female      | 2017-12-22    | ptizard1e@independent.co.uk       | China
  53 | Saundra    | Smyley         | Female      | 2018-06-17    | ssmyley1g@shinystat.com           | Brazil
  56 | Desmund    | Beverage       | Male        | 2018-05-10    | dbeverage1j@java.com              | Brazil
  57 | Nerita     | Medeway        | Female      | 2018-10-11    | nmedeway1k@icio.us                | China
  62 | Niel       | Gocher         | Male        | 2018-03-27    | ngocher1p@nasa.gov                | China
  63 | Hussein    | MacSweeney     | Male        | 2018-01-28    | hmacsweeney1q@cnet.com            | Brazil
  64 | Ty         | Fallen         | Male        | 2018-08-13    | tfallen1r@liveinternet.ru         | China
  65 | Kleon      | Casina         | Male        | 2018-08-23    | kcasina1s@dot.gov                 | China
  66 | Monique    | Pourveer       | Female      | 2017-12-19    | mpourveer1t@nbcnews.com           | China
  72 | Fawne      | Alyokhin       | Female      | 2018-10-16    | falyokhin1z@privacy.gov.au        | China
  75 | Domenico   | Verdun         | Male        | 2018-09-12    | dverdun22@msu.edu                 | China
  77 | Ajay       | Taaffe         | Female      | 2018-09-15    | ataaffe24@webs.com                | China
  78 | Dody       | Bussy          | Female      | 2018-03-26    | dbussy25@myspace.com              | France
  83 | Leigha     | Sanpere        | Female      | 2018-07-16    | lsanpere2a@usda.gov               | China
  84 | Marilyn    | Backshall      | Female      | 2018-02-26    | mbackshall2b@over-blog.com        | Brazil

test=# SELECT *
test-# FROM person
test-# WHERE country_of_birth IN ('China', 'Brazil', 'France', 'Mexico', 'Portugal', 'Nigeria');
 id  | first_name  |   last_name    |   gender    | date_of_birth |               email               | country_of_birth
-----+-------------+----------------+-------------+---------------+-----------------------------------+------------------
   2 | Archer      | Swatheridge    | Male        | 2018-07-11    | aswatheridge1@elpais.com          | China
   6 | Julianne    | McVaugh        | Polygender  | 2018-01-21    | jmcvaugh5@vistaprint.com          | China
  20 | Dietrich    | Siehard        | Male        | 2018-04-16    | dsiehardj@miitbeian.gov.cn        | China
  26 | Maitilde    | Millhill       | Female      | 2018-09-26    | mmillhillp@mail.ru                | Portugal
  30 | Pamela      | Hubach         | Female      | 2018-03-31    | phubacht@sphinn.com               | France
  32 | Farlay      | Tayspell       | Polygender  | 2018-03-22    | ftayspellv@forbes.com             | Brazil
  34 | Cami        | Sisse          | Agender     | 2018-09-11    | csissex@github.com                | China
  35 | Gussi       | Elgee          | Female      | 2017-12-08    | gelgeey@irs.gov                   | Brazil
  40 | Lotti       | Dyte           | Female      | 2018-11-01    | ldyte13@a8.net                    | China
  41 | Ronda       | Whanstall      | Female      | 2018-05-17    | rwhanstall14@paginegialle.it      | China
  45 | Georgette   | Alltimes       | Female      | 2018-06-24    | galltimes18@un.org                | China
  46 | Giraud      | Van der Kruijs | Male        | 2018-04-27    | gvanderkruijs19@ucla.edu          | China
  48 | Koral       | Bennett        | Female      | 2018-08-04    | kbennett1b@timesonline.co.uk      | Brazil
  51 | Peggie      | Tizard         | Female      | 2017-12-22    | ptizard1e@independent.co.uk       | China
  53 | Saundra     | Smyley         | Female      | 2018-06-17    | ssmyley1g@shinystat.com           | Brazil
  56 | Desmund     | Beverage       | Male        | 2018-05-10    | dbeverage1j@java.com              | Brazil
  57 | Nerita      | Medeway        | Female      | 2018-10-11    | nmedeway1k@icio.us                | China
  62 | Niel        | Gocher         | Male        | 2018-03-27    | ngocher1p@nasa.gov                | China
  63 | Hussein     | MacSweeney     | Male        | 2018-01-28    | hmacsweeney1q@cnet.com            | Brazil
  64 | Ty          | Fallen         | Male        | 2018-08-13    | tfallen1r@liveinternet.ru         | China
  65 | Kleon       | Casina         | Male        | 2018-08-23    | kcasina1s@dot.gov                 | China
  66 | Monique     | Pourveer       | Female      | 2017-12-19    | mpourveer1t@nbcnews.com           | China
  67 | Scarlett    | Arger          | Polygender  | 2018-10-07    | sarger1u@usda.gov                 | Portugal
  72 | Fawne       | Alyokhin       | Female      | 2018-10-16    | falyokhin1z@privacy.gov.au        | China
  75 | Domenico    | Verdun         | Male        | 2018-09-12    | dverdun22@msu.edu                 | China
-- More  --

test=# SELECT *
test-# FROM person
test-# WHERE country_of_birth IN ('China', 'Brazil', 'France', 'Mexico', 'Portugal', 'Nigeria')
test-# ORDER BY country_of_birth;
 id  | first_name  |   last_name    |   gender    | date_of_birth |               email               | country_of_birth
-----+-------------+----------------+-------------+---------------+-----------------------------------+------------------
 777 | Taite       | Reyes          | Male        | 2018-07-23    | treyeslk@chicagotribune.com       | Brazil
 719 | Carolynn    | Trank          | Female      | 2018-02-15    | ctrankjy@about.com                | Brazil
 999 | Stace       | Crocetti       | Female      | 2018-07-09    | scrocettirq@ed.gov                | Brazil
 160 | Camala      | Imlen          | Female      | 2018-01-28    | cimlen4f@privacy.gov.au           | Brazil
  84 | Marilyn     | Backshall      | Female      | 2018-02-26    | mbackshall2b@over-blog.com        | Brazil
 168 | Desiree     | Bavage         | Female      | 2018-01-26    | dbavage4n@army.mil                | Brazil
  63 | Hussein     | MacSweeney     | Male        | 2018-01-28    | hmacsweeney1q@cnet.com            | Brazil
 925 | Mitchael    | Peto           | Male        | 2017-12-30    | mpetopo@ft.com                    | Brazil
  90 | Natal       | Lindenboim     | Male        | 2018-09-30    | nlindenboim2h@google.com.br       | Brazil
  93 | Bruce       | Bauld          | Male        | 2018-06-30    | bbauld2k@boston.com               | Brazil
 898 | Cory        | Lowde          | Male        | 2018-03-13    | clowdeox@nymag.com                | Brazil
 717 | Winfred     | Saxelby        | Male        | 2018-04-17    | wsaxelbyjw@nyu.edu                | Brazil
 193 | Harrie      | Yon            | Female      | 2018-03-23    | hyon5c@purevolume.com             | Brazil
 692 | Kerry       | McCawley       | Male        | 2018-09-13    | kmccawleyj7@apple.com             | Brazil
 680 | Amaleta     | Walkling       | Female      | 2018-10-12    | awalklingiv@e-recht24.de          | Brazil
 661 | Tades       | Bartolomeo     | Male        | 2018-09-12    | tbartolomeoic@blinklist.com       | Brazil
  35 | Gussi       | Elgee          | Female      | 2017-12-08    | gelgeey@irs.gov                   | Brazil
 654 | Rogerio     | Folland        | Male        | 2018-08-08    | rfollandi5@ezinearticles.com      | Brazil
  48 | Koral       | Bennett        | Female      | 2018-08-04    | kbennett1b@timesonline.co.uk      | Brazil
 608 | Putnem      | Mitroshinov    | Male        | 2018-10-17    | pmitroshinovgv@edublogs.org       | Brazil
 486 | Curtis      | Thomsson       | Male        | 2018-10-10    | cthomssondh@delicious.com         | Brazil
 221 | Michell     | Grogor         | Female      | 2018-03-04    | mgrogor64@google.pl               | Brazil
 109 | Guthry      | Kobisch        | Male        | 2018-11-22    | gkobisch30@photobucket.com        | Brazil
 228 | Luther      | Delhay         | Male        | 2018-07-17    | ldelhay6b@parallels.com           | Brazil
 111 | Lindsey     | Tomasutti      | Female      | 2018-08-20    | ltomasutti32@google.co.jp         | Brazil
  258 | May         | Acosta         | Female      | 2018-05-22    | macosta75@google.ru               | China
 262 | See         | Showen         | Non-binary  | 2018-08-07    | sshowen79@miibeian.gov.cn         | China
 269 | Holli       | Yitzowitz      | Female      | 2018-04-17    | hyitzowitz7g@whitehouse.gov       | China
 272 | Selestina   | Quincee        | Female      | 2018-03-18    | squincee7j@ebay.com               | China
 278 | Templeton   | Berford        | Male        | 2018-04-17    | tberford7p@merriam-webster.com    | China
 288 | Crin        | Piesing        | Female      | 2018-04-10    | cpiesing7z@hao123.com             | China
 872 | L;urette    | Impy           | Genderfluid | 2018-05-05    | limpyo7@usa.gov                   | China
   6 | Julianne    | McVaugh        | Polygender  | 2018-01-21    | jmcvaugh5@vistaprint.com          | China
  20 | Dietrich    | Siehard        | Male        | 2018-04-16    | dsiehardj@miitbeian.gov.cn        | China
  34 | Cami        | Sisse          | Agender     | 2018-09-11    | csissex@github.com                | China
  40 | Lotti       | Dyte           | Female      | 2018-11-01    | ldyte13@a8.net                    | China
  41 | Ronda       | Whanstall      | Female      | 2018-05-17    | rwhanstall14@paginegialle.it      | China
  45 | Georgette   | Alltimes       | Female      | 2018-06-24    | galltimes18@un.org                | China
  46 | Giraud      | Van der Kruijs | Male        | 2018-04-27    | gvanderkruijs19@ucla.edu          | China
  51 | Peggie      | Tizard         | Female      | 2017-12-22    | ptizard1e@independent.co.uk       | China
  57 | Nerita      | Medeway        | Female      | 2018-10-11    | nmedeway1k@icio.us                | China
  62 | Niel        | Gocher         | Male        | 2018-03-27    | ngocher1p@nasa.gov                | China
  64 | Ty          | Fallen         | Male        | 2018-08-13    | tfallen1r@liveinternet.ru         | China
  65 | Kleon       | Casina         | Male        | 2018-08-23    | kcasina1s@dot.gov                 | China
  66 | Monique     | Pourveer       | Female      | 2017-12-19    | mpourveer1t@nbcnews.com           | China
  72 | Fawne       | Alyokhin       | Female      | 2018-10-16    | falyokhin1z@privacy.gov.au        | China
  75 | Domenico    | Verdun         | Male        | 2018-09-12    | dverdun22@msu.edu                 | China
  77 | Ajay        | Taaffe         | Female      | 2018-09-15    | ataaffe24@webs.com                | China
  83 | Leigha      | Sanpere        | Female      | 2018-07-16    | lsanpere2a@usda.gov               | China
  85 | Nickolai    | Maskew         | Male        | 2018-04-10    | nmaskew2c@slashdot.org            | China
 102 | Tish        | Flanne         | Female      | 2018-10-19    | tflanne2t@bravesites.com          | China
 108 | Ruben       | Mattis         | Male        | 2018-11-12    | rmattis2z@wikia.com               | China
 124 | Goldia      | Yokley         | Female      | 2018-04-20    | gyokley3f@free.fr                 | China
 127 | Toinette    | Bulfoot        | Female      | 2018-01-03    | tbulfoot3i@unblog.fr              | China
 131 | Fleurette   | Belson         | Non-binary  | 2018-04-04    | fbelson3m@mlb.com                 | China
 132 | Ingamar     | McQuarrie      | Male        | 2018-08-16    | imcquarrie3n@seesaa.net           | China
 137 | Ashlie      | Rockcliff      | Female      | 2018-05-24    | arockcliff3s@xing.com             | China
 149 | Omero       | Taile          | Male        | 2018-05-08    | otaile44@surveymonkey.com         | China
 157 | Thor        | Swait          | Male        | 2018-04-19    | tswait4c@wp.com                   | China
 161 | Haywood     | Marzellano     | Male        | 2018-01-14    | hmarzellano4g@dot.gov             | China
 170 | Luca        | Lambourne      | Male        | 2018-07-12    | llambourne4p@yolasite.com         | China
 171 | Magdaia     | Winterbottom   | Female      | 2018-04-20    | mwinterbottom4q@amazon.com        | China
 172 | Colan       | Rive           | Male        | 2018-03-06    | crive4r@livejournal.com           | China
  820 | Mic         | Marthen        | Male        | 2018-11-23    | mmarthenmr@pagesperso-orange.fr  | France
 606 | Harv        | Tohill         | Male        | 2018-04-25    | htohillgt@mysql.com               | France
 850 | Guinevere   | Benne          | Female      | 2017-12-15    | gbennenl@pagesperso-orange.fr     | France
 610 | Herb        | Basnett        | Male        | 2018-01-21    | hbasnettgx@1und1.de               | France
 467 | Pet         | Wales          | Female      | 2018-06-10    | pwalescy@twitter.com              | France
 734 | Natalie     | Bangham        | Female      | 2018-11-11    | nbanghamkd@reverbnation.com       | France
 890 | Henri       | Dowdle         | Male        | 2018-10-03    | hdowdleop@digg.com                | Mexico
 625 | Adina       | Rendell        | Female      | 2018-08-05    | arendellhc@over-blog.com          | Mexico
 856 | Lynnett     | Gudd           | Female      | 2017-12-09    | lguddnr@pinterest.com             | Mexico
 292 | Susann      | McDougald      | Female      | 2018-01-24    | smcdougald83@un.org               | Mexico
 216 | Thorin      | Barriball      | Male        | 2018-04-29    | tbarriball5z@un.org               | Mexico
 155 | Wain        | Coultish       | Male        | 2018-08-10    | wcoultish4a@joomla.org            | Mexico
 639 | Nora        | Roseby         | Female      | 2018-03-12    | nrosebyhq@t.co                    | Mexico
 876 | Ly          | Guilder        | Male        | 2017-12-05    | lguilderob@merriam-webster.com    | Nigeria
 574 | Malva       | Claire         | Female      | 2018-07-18    | mclairefx@ed.gov                  | Nigeria
 143 | Harvey      | Buss           | Male        | 2018-03-23    | hbuss3y@addtoany.com              | Nigeria
 612 | Tammie      | Henri          | Female      | 2018-08-14    | thenrigz@mac.com                  | Nigeria
 428 | Aksel       | Divill         | Male        | 2017-12-18    | adivillbv@merriam-webster.com     | Nigeria
 477 | Iggie       | Fenner         | Male        | 2018-08-09    | ifennerd8@uiuc.edu                | Nigeria
 493 | Gauthier    | Khadir         | Male        | 2018-06-14    | gkhadirdo@apache.org              | Nigeria
 832 | Agathe      | Meni           | Non-binary  | 2018-07-16    | amenin3@amazon.com                | Nigeria
 235 | Richart     | Chamberlaine   | Male        | 2018-11-23    | rchamberlaine6i@hexun.com         | Portugal
 410 | Everard     | Tennewell      | Male        | 2018-01-14    | etennewellbd@go.com               | Portugal
 799 | Susie       | Keeling        | Female      | 2017-12-28    | skeelingm6@wired.com              | Portugal
 407 | Thorny      | Baudin         | Male        | 2018-09-23    | tbaudinba@microsoft.com           | Portugal
 117 | Erich       | Gartrell       | Male        | 2018-10-26    | egartrell38@constantcontact.com   | Portugal
  98 | Della       | Storres        | Female      | 2017-11-28    | dstorres2p@friendfeed.com         | Portugal
-- More  --

15. BETWEEN         (on prompt)

test=# SELECT * FROM person
test-# WHERE date_of_birth
test-# BETWEEN DATE '2000-01-01' AND '2015-01-01';
 id | first_name | last_name | gender | date_of_birth | email | country_of_birth
----+------------+-----------+--------+---------------+-------+------------------
(0 rows)

16. LIKE AND iLIKE

test=# SELECT * FROM person WHERE email LIKE '%.com';
  id  | first_name  |   last_name   |   gender    | date_of_birth |                email                 |         country_of_birth
------+-------------+---------------+-------------+---------------+--------------------------------------+----------------------------------
    1 | Chic        | Turpey        | Male        | 2018-05-15    | cturpey0@ask.com                     | Indonesia
    2 | Archer      | Swatheridge   | Male        | 2018-07-11    | aswatheridge1@elpais.com             | China
    4 | Nance       | Housaman      | Female      | 2017-12-31    | nhousaman3@netlog.com                | Kyrgyzstan
    5 | Marsha      | Betterton     | Non-binary  | 2018-11-16    | mbetterton4@cbslocal.com             | United States    6 | Julianne    | McVaugh       | Polygender  | 2018-01-21    | jmcvaugh5@vistaprint.com             | China
   10 | Mavis       | Rawlings      | Female      | 2018-01-31    | mrawlings9@imdb.com                  | Poland
   12 | Maryann     | Gensavage     | Female      | 2018-11-05    | mgensavageb@homestead.com            | Guinea-Bissau   16 | Georgena    | Weldon        | Non-binary  | 2018-04-29    | gweldonf@marriott.com                | Kazakhstan
   17 | Anthiathia  | Letham        | Female      | 2018-03-31    | alethamg@ezinearticles.com           | Japan
   18 | Mahmoud     | MacKimm       | Male        | 2018-04-09    | mmackimmh@omniture.com               | Vietnam
   19 | Jeramie     | Matsell       | Genderfluid | 2018-06-06    | jmatselli@businesswire.com           | Poland
   21 | Bernard     | Millward      | Male        | 2018-07-05    | bmillwardk@latimes.com               | Indonesia
   23 | Yovonnda    | Joney         | Female      | 2018-03-30    | yjoneym@paypal.com                   | Laos
   24 | Denice      | Stallon       | Female      | 2018-06-30    | dstallonn@seattletimes.com           | Chile
   25 | Nicola      | Terzza        | Male        | 2018-07-24    | nterzzao@blinklist.com               | Indonesia
   29 | Willard     | Keeton        | Polygender  | 2018-07-09    | wkeetons@cbsnews.com                 | Greece
   30 | Pamela      | Hubach        | Female      | 2018-03-31    | phubacht@sphinn.com                  | France
   31 | Giuditta    | Klewi         | Female      | 2018-04-13    | gklewiu@mayoclinic.com               | Indonesia
   32 | Farlay      | Tayspell      | Polygender  | 2018-03-22    | ftayspellv@forbes.com                | Brazil
   33 | Lyda        | Himpson       | Female      | 2018-10-30    | lhimpsonw@yolasite.com               | Italy
   34 | Cami        | Sisse         | Agender     | 2018-09-11    | csissex@github.com                   | China
   37 | Lemuel      | Crasford      | Male        | 2017-12-25    | lcrasford10@spotify.com              | Canada
   42 | Mickie      | Adicot        | Female      | 2018-09-16    | madicot15@chron.com                  | Japan
   43 | Chantal     | Ambroix       | Female      | 2018-08-12    | cambroix16@nifty.com                 | Belarus
   44 | Christoph   | Hawkey        | Male        | 2018-03-19    | chawkey17@taobao.com                 | Philippines
-- More  --

test=# SELECT * FROM person WHERE email LIKE '%@bloomberg.com';
 id  | first_name | last_name  |   gender   | date_of_birth |            email            | country_of_birth
-----+------------+------------+------------+---------------+-----------------------------+------------------
 248 | Kessiah    | Moxson     | Female     | 2018-07-17    | kmoxson6v@bloomberg.com     | China
 332 | Kathe      | Longfellow | Non-binary | 2018-07-24    | klongfellow97@bloomberg.com | Russia
 841 | Derrick    | Guillond   | Male       | 2018-03-22    | dguillondnc@bloomberg.com   | Cuba
(3 rows)

test=# SELECT * FROM person WHERE email LIKE '%@google.com';
 id  | first_name | last_name | gender | date_of_birth |         email         | country_of_birth
-----+------------+-----------+--------+---------------+-----------------------+------------------
 364 | Dale       | Woakes    | Male   | 2018-05-21    | dwoakesa3@google.com  | Laos
 738 | Rana       | Ziems     | Female | 2018-05-16    | rziemskh@google.com   | Oman
 863 | Currey     | Ashford   | Male   | 2018-10-18    | cashfordny@google.com | Philippines
(3 rows)

test=# SELECT * FROM person WHERE email LIKE '______@%';
 id  | first_name | last_name |  gender  | date_of_birth |          email          | country_of_birth
-----+------------+-----------+----------+---------------+-------------------------+------------------
 163 | Bryant     | Ohm       | Male     | 2018-01-01    | bohm4i@surveymonkey.com | Iran
 193 | Harrie     | Yon       | Female   | 2018-03-23    | hyon5c@purevolume.com   | Brazil
 551 | Geoffrey   | Don       | Male     | 2018-10-01    | gdonfa@sciencedaily.com | China
 636 | Lolly      | Law       | Female   | 2018-07-19    | llawhn@squidoo.com      | Ukraine
 731 | Marten     | Lis       | Bigender | 2018-10-21    | mliska@census.gov       | Philippines
 812 | Jae        | Jex       | Male     | 2018-11-14    | jjexmj@opensource.org   | Russia
 851 | Marieann   | Hun       | Female   | 2018-03-20    | mhunnm@cnet.com         | Indonesia
 873 | Ashely     | Nix       | Female   | 2017-12-28    | anixo8@time.com         | Venezuela
 958 | Norean     | Dye       | Female   | 2018-08-19    | ndyeql@wikia.com        | China
(9 rows)

test=# SELECT * FROM person WHERE country_of_birth LIKE 'p%';
 id | first_name | last_name | gender | date_of_birth | email | country_of_birth
----+------------+-----------+--------+---------------+-------+------------------
(0 rows)

test=# SELECT * FROM person WHERE country_of_birth LIKE 'P%';
 id  | first_name  |  last_name   |   gender    | date_of_birth |                email                 |   country_of_birth
-----+-------------+--------------+-------------+---------------+--------------------------------------+-----------------------
  10 | Mavis       | Rawlings     | Female      | 2018-01-31    | mrawlings9@imdb.com                  | Poland
  14 | Charlton    | Brolechan    | Male        | 2018-05-18    | cbrolechand@psu.edu                  | Pakistan
  19 | Jeramie     | Matsell      | Genderfluid | 2018-06-06    | jmatselli@businesswire.com           | Poland
  26 | Maitilde    | Millhill     | Female      | 2018-09-26    | mmillhillp@mail.ru                   | Portugal
  36 | Boy         | O' Markey    | Male        | 2018-06-24    | bomarkeyz@bbc.co.uk                  | Poland
  44 | Christoph   | Hawkey       | Male        | 2018-03-19    | chawkey17@taobao.com                 | Philippines
  49 | Deane       | Lafee        | Male        | 2018-04-22    | dlafee1c@barnesandnoble.com          | Poland
  54 | Bradford    | Buffham      | Male        | 2018-01-22    | bbuffham1h@yellowpages.com           | Poland
  61 | Giffy       | Cantrill     | Male        | 2017-11-27    | gcantrill1o@webs.com                 | Poland
  67 | Scarlett    | Arger        | Polygender  | 2018-10-07    | sarger1u@usda.gov                    | Portugal
  71 | Elmira      | Phippen      | Female      | 2018-01-13    | ephippen1y@webeden.co.uk             | Pakistan
  82 | Alphonse    | Cordon       | Male        | 2018-09-02    | acordon29@reddit.com                 | Paraguay
  98 | Della       | Storres      | Female      | 2017-11-28    | dstorres2p@friendfeed.com            | Portugal
 105 | Gabi        | Littefair    | Polygender  | 2018-05-15    | glittefair2w@techcrunch.com          | Philippines
 106 | Carri       | Bowmen       | Female      | 2018-01-30    | cbowmen2x@nifty.com                  | Poland
 107 | Erroll      | Pharrow      | Male        | 2018-05-19    | epharrow2y@opera.com                 | Poland
 110 | Myrle       | Gregore      | Polygender  | 2018-10-26    | mgregore31@alexa.com                 | Philippines
 116 | Ferdinande  | Breming      | Female      | 2018-07-14    | fbreming37@issuu.com                 | Philippines
 117 | Erich       | Gartrell     | Male        | 2018-10-26    | egartrell38@constantcontact.com      | Portugal
 125 | Guglielma   | Eadmeades    | Female      | 2018-09-04    | geadmeades3g@squarespace.com         | Philippines
 126 | Michelina   | Pughe        | Polygender  | 2018-09-07    | mpughe3h@state.tx.us                 | Poland
 130 | Laurens     | Stoyle       | Male        | 2018-03-12    | lstoyle3l@uiuc.edu                   | Philippines
 138 | Maxie       | Dunridge     | Genderfluid | 2017-12-09    | mdunridge3t@berkeley.edu             | Philippines
 142 | Victoir     | Langsdon     | Male        | 2018-09-23    | vlangsdon3x@dedecms.com              | Poland
 146 | Judas       | O'Nolan      | Male        | 2018-05-13    | jonolan41@blogs.com                  | Portugal

 test=# SELECT * FROM person WHERE country_of_birth ILIKE 'p%';
 id  | first_name  |  last_name   |   gender    | date_of_birth |                email                 |   country_of_birth
-----+-------------+--------------+-------------+---------------+--------------------------------------+-----------------------
  10 | Mavis       | Rawlings     | Female      | 2018-01-31    | mrawlings9@imdb.com                  | Poland
  14 | Charlton    | Brolechan    | Male        | 2018-05-18    | cbrolechand@psu.edu                  | Pakistan
  19 | Jeramie     | Matsell      | Genderfluid | 2018-06-06    | jmatselli@businesswire.com           | Poland
  26 | Maitilde    | Millhill     | Female      | 2018-09-26    | mmillhillp@mail.ru                   | Portugal
  36 | Boy         | O' Markey    | Male        | 2018-06-24    | bomarkeyz@bbc.co.uk                  | Poland
  44 | Christoph   | Hawkey       | Male        | 2018-03-19    | chawkey17@taobao.com                 | Philippines
  49 | Deane       | Lafee        | Male        | 2018-04-22    | dlafee1c@barnesandnoble.com          | Poland
  54 | Bradford    | Buffham      | Male        | 2018-01-22    | bbuffham1h@yellowpages.com           | Poland
  61 | Giffy       | Cantrill     | Male        | 2017-11-27    | gcantrill1o@webs.com                 | Poland
  67 | Scarlett    | Arger        | Polygender  | 2018-10-07    | sarger1u@usda.gov                    | Portugal
  71 | Elmira      | Phippen      | Female      | 2018-01-13    | ephippen1y@webeden.co.uk             | Pakistan
  82 | Alphonse    | Cordon       | Male        | 2018-09-02    | acordon29@reddit.com                 | Paraguay
  98 | Della       | Storres      | Female      | 2017-11-28    | dstorres2p@friendfeed.com            | Portugal
 105 | Gabi        | Littefair    | Polygender  | 2018-05-15    | glittefair2w@techcrunch.com          | Philippines
 106 | Carri       | Bowmen       | Female      | 2018-01-30    | cbowmen2x@nifty.com                  | Poland
 107 | Erroll      | Pharrow      | Male        | 2018-05-19    | epharrow2y@opera.com                 | Poland
 110 | Myrle       | Gregore      | Polygender  | 2018-10-26    | mgregore31@alexa.com                 | Philippines
 116 | Ferdinande  | Breming      | Female      | 2018-07-14    | fbreming37@issuu.com                 | Philippines
 117 | Erich       | Gartrell     | Male        | 2018-10-26    | egartrell38@constantcontact.com      | Portugal
 125 | Guglielma   | Eadmeades    | Female      | 2018-09-04    | geadmeades3g@squarespace.com         | Philippines
 126 | Michelina   | Pughe        | Polygender  | 2018-09-07    | mpughe3h@state.tx.us                 | Poland
 130 | Laurens     | Stoyle       | Male        | 2018-03-12    | lstoyle3l@uiuc.edu                   | Philippines
 138 | Maxie       | Dunridge     | Genderfluid | 2017-12-09    | mdunridge3t@berkeley.edu             | Philippines
 142 | Victoir     | Langsdon     | Male        | 2018-09-23    | vlangsdon3x@dedecms.com              | Poland
 146 | Judas       | O'Nolan      | Male        | 2018-05-13    | jonolan41@blogs.com                  | Portugal
-- More  --

17. GROUP BY

test=# SELECT country_of_birth FROM person GROUP BY country_of_birth;
          country_of_birth
------------------------------------
 Bangladesh
 Indonesia
 Venezuela
 Kiribati
 Cameroon
 Luxembourg
 Czech Republic
 Sweden
 Montenegro
 Uganda
 Jordan
 Dominican Republic
 Ireland
 Cambodia
 Macedonia
 Laos
 Uzbekistan
 Finland
 Portugal
 Colombia
 Albania
 Ukraine
 Saudi Arabia
 Cuba
 North Korea
 Kyrgyzstan
 France
 Israel
 Senegal
 Ghana
 Malaysia
 Kenya
 Zambia
 Kuwait
 Madagascar
 Bosnia and Herzegovina
 Philippines
 United States
 Guinea
 Nigeria
 Tajikistan
 Zimbabwe
 China
 Armenia
 Belarus
 Netherlands
 Paraguay
 Serbia
 Libya
 Spain
 Georgia
 Malawi
 Taiwan
 Democratic Republic of the Congo
 Thailand
 Togo
 Burkina Faso
 Bonaire, Saint Eustatius and Saba
 El Salvador
 Italy
 Uruguay
 Oman
 United Kingdom
 Germany
 Canada
 South Korea
 Marshall Islands
 Argentina
 Azerbaijan
 Slovenia
 Egypt
 Greece
 Bahamas
 Afghanistan
 Chad
 Iran
 Saint Kitts and Nevis
 Micronesia
 Chile
 Vietnam
 South Africa
 Peru
 Kazakhstan
 Central African Republic
 Japan
 Ivory Coast
 Denmark
 Jamaica
 Mongolia
 New Zealand
 Ecuador
 Hungary
 Russia
 Honduras
 Norway
 Botswana
 Pakistan
 Brazil
 Austria
 Guatemala
 Guinea-Bissau
 Ethiopia
 Panama
 South Sudan
 Yemen
 Lithuania
 Bulgaria
 Croatia
 Tunisia
 Sudan
 Mali
 Swaziland
 Morocco
 Myanmar
 Mexico
 Nicaragua
 Nepal
 Tanzania
 Palestinian Territory
 Poland
 French Guiana
 Costa Rica
 Samoa
 Antigua and Barbuda
(124 rows)

test=# SELECT country_of_birth, COUNT(*) FROM person GROUP BY country_of_birth;
          country_of_birth          | count
------------------------------------+-------
 Bangladesh                         |     2
 Indonesia                          |   101
 Venezuela                          |     4
 Kiribati                           |     1
 Cameroon                           |     3
 Luxembourg                         |     1
 Czech Republic                     |    14
 Sweden                             |    25
 Montenegro                         |     1
 Uganda                             |     3
 Jordan                             |     2
 Dominican Republic                 |     2
 Ireland                            |     1
 Cambodia                           |     1
 Macedonia                          |     5
 Laos                               |     4
 Uzbekistan                         |     3
 Finland                            |     7
 Portugal                           |    33
 Colombia                           |    12
 Albania                            |     1
 Ukraine                            |     8
 Saudi Arabia                       |     2
 Cuba                               |     6
 North Korea                        |     2
 Kyrgyzstan                         |     1
 France                             |    30
 Israel                             |     2
 Senegal                            |     1
 Ghana                              |     1
 Malaysia                           |     6
 Kenya                              |     1
 Zambia                             |     1
 Kuwait                             |     1
 Madagascar                         |     4
 Bosnia and Herzegovina             |     2
 Philippines                        |    55
 United States                      |    27
 Guinea                             |     1
 Nigeria                            |     8
 Tajikistan                         |     1
 Zimbabwe                           |     2
 China                              |   176
 Armenia                            |     4
 Belarus                            |     3
 Netherlands                        |     1
 Paraguay                           |     3
 Serbia                             |     6
 Libya                              |     1
 Spain                              |     2
 Georgia                            |     1
 Malawi                             |     1
 Taiwan                             |     3
 Democratic Republic of the Congo   |     2
 Thailand                           |    17
 Togo                               |     1
 Burkina Faso                       |     2
 Bonaire, Saint Eustatius and Saba  |     1
 El Salvador                        |     2
 Italy                              |     3
 Uruguay                            |     2
 Oman                               |     2
 United Kingdom                     |     2
 Germany                            |     2
 Canada                             |    10
 South Korea                        |     4
 Marshall Islands                   |     1
 Argentina                          |    18
 Azerbaijan                         |     2
 Slovenia                           |     4
 Egypt                              |     2
 Greece                             |    11
 Bahamas                            |     1
 Afghanistan                        |     6
 Chad                               |     1
 Iran                               |     5
 Saint Kitts and Nevis              |     1
 Micronesia                         |     2
 Chile                              |     7
 Vietnam                            |     7
 South Africa                       |     6
 Peru                               |     9
 Kazakhstan                         |     6
 Central African Republic           |     1
 Japan                              |    22
 Ivory Coast                        |     1
 Denmark                            |     3
 Jamaica                            |     2
 Mongolia                           |     9
 New Zealand                        |     1
 Ecuador                            |     1
 Hungary                            |     2
 Russia                             |    62
 Honduras                           |     6
 Norway                             |     8
 Botswana                           |     1
 Pakistan                           |    11
 Brazil                             |    42
 Austria                            |     1
 Guatemala                          |     3
 Guinea-Bissau                      |     1
 Ethiopia                           |     2
 Panama                             |     3
 South Sudan                        |     1
 Yemen                              |     4
 Lithuania                          |     1
 Bulgaria                           |     5
 Croatia                            |     5
 Tunisia                            |     2
 Sudan                              |     2
 Mali                               |     3
 Swaziland                          |     1
 Morocco                            |     3
 Myanmar                            |     2
 Mexico                             |     7
 Nicaragua                          |     4
 Nepal                              |     1
 Tanzania                           |     2
 Palestinian Territory              |     4
 Poland                             |    39
 French Guiana                      |     1
 Costa Rica                         |     1
 Samoa                              |     1
 Antigua and Barbuda                |     1
(124 rows)

test=# SELECT country_of_birth, COUNT(*) FROM person GROUP BY country_of_birth ORDER BY country_of_birth;
          country_of_birth          | count
------------------------------------+-------
 Afghanistan                        |     6
 Albania                            |     1
 Antigua and Barbuda                |     1
 Argentina                          |    18
 Armenia                            |     4
 Austria                            |     1
 Azerbaijan                         |     2
 Bahamas                            |     1
 Bangladesh                         |     2
 Belarus                            |     3
 Bonaire, Saint Eustatius and Saba  |     1
 Bosnia and Herzegovina             |     2
 Botswana                           |     1
 Brazil                             |    42
 Bulgaria                           |     5
 Burkina Faso                       |     2
 Cambodia                           |     1
 Cameroon                           |     3
 Canada                             |    10
 Central African Republic           |     1
 Chad                               |     1
 Chile                              |     7
 China                              |   176
 Colombia                           |    12
 Costa Rica                         |     1
 Croatia                            |     5
 Cuba                               |     6
 Czech Republic                     |    14
 Democratic Republic of the Congo   |     2
 Denmark                            |     3
 Dominican Republic                 |     2
 Ecuador                            |     1
 Egypt                              |     2
 El Salvador                        |     2
 Ethiopia                           |     2
 Finland                            |     7
 France                             |    30
 French Guiana                      |     1
 Georgia                            |     1
 Germany                            |     2
 Ghana                              |     1
 Greece                             |    11
 Guatemala                          |     3
 Guinea                             |     1
 Guinea-Bissau                      |     1
 Honduras                           |     6
 Hungary                            |     2
 Indonesia                          |   101
 Iran                               |     5
 Ireland                            |     1
 Israel                             |     2
 Italy                              |     3
 Ivory Coast                        |     1
 Jamaica                            |     2
 Japan                              |    22
 Jordan                             |     2
 Kazakhstan                         |     6
 Kenya                              |     1
 Kiribati                           |     1
 Kuwait                             |     1
 Kyrgyzstan                         |     1
 Laos                               |     4
 Libya                              |     1
 Lithuania                          |     1
 Luxembourg                         |     1
 Macedonia                          |     5
 Madagascar                         |     4
 Malawi                             |     1
 Malaysia                           |     6
 Mali                               |     3
 Marshall Islands                   |     1
 Mexico                             |     7
 Micronesia                         |     2
 Mongolia                           |     9
 Montenegro                         |     1
 Morocco                            |     3
 Myanmar                            |     2
 Nepal                              |     1
 Netherlands                        |     1
 New Zealand                        |     1
 Nicaragua                          |     4
 Nigeria                            |     8
 North Korea                        |     2
 Norway                             |     8
 Oman                               |     2
 Pakistan                           |    11
 Palestinian Territory              |     4
 Panama                             |     3
 Paraguay                           |     3
 Peru                               |     9
 Philippines                        |    55
 Poland                             |    39
 Portugal                           |    33
 Russia                             |    62
 Saint Kitts and Nevis              |     1
 Samoa                              |     1
 Saudi Arabia                       |     2
 Senegal                            |     1
 Serbia                             |     6
 Slovenia                           |     4
 South Africa                       |     6
 South Korea                        |     4
 South Sudan                        |     1
 Spain                              |     2
 Sudan                              |     2
 Swaziland                          |     1
 Sweden                             |    25
 Taiwan                             |     3
 Tajikistan                         |     1
 Tanzania                           |     2
 Thailand                           |    17
 Togo                               |     1
 Tunisia                            |     2
 Uganda                             |     3
 Ukraine                            |     8
 United Kingdom                     |     2
 United States                      |    27
 Uruguay                            |     2
 Uzbekistan                         |     3
 Venezuela                          |     4
 Vietnam                            |     7
 Yemen                              |     4
 Zambia                             |     1
 Zimbabwe                           |     2
(124 rows)

18. GROUP BY HAVING

test=# SELECT country_of_birth, COUNT(*) FROM person GROUP BY country_of_birth HAVING COUNT (*) > 5 ORDER BY country_of_birth;
 country_of_birth | count
------------------+-------
 Afghanistan      |     6
 Argentina        |    18
 Brazil           |    42
 Canada           |    10
 Chile            |     7
 China            |   176
 Colombia         |    12
 Cuba             |     6
 Czech Republic   |    14
 Finland          |     7
 France           |    30
 Greece           |    11
 Honduras         |     6
 Indonesia        |   101
 Japan            |    22
 Kazakhstan       |     6
 Malaysia         |     6
 Mexico           |     7
 Mongolia         |     9
 Nigeria          |     8
 Norway           |     8
 Pakistan         |    11
 Peru             |     9
 Philippines      |    55
 Poland           |    39
 Portugal         |    33
 Russia           |    62
 Serbia           |     6
 South Africa     |     6
 Sweden           |    25
 Thailand         |    17
 Ukraine          |     8
 United States    |    27
 Vietnam          |     7
(34 rows)

test=# SELECT country_of_birth, COUNT(*) FROM person GROUP BY country_of_birth HAVING COUNT (*) > 40 ORDER BY country_of_birth;
 country_of_birth | count
------------------+-------
 Brazil           |    42
 China            |   176
 Indonesia        |   101
 Philippines      |    55
 Russia           |    62
(5 rows)

test=# SELECT country_of_birth, COUNT(*) FROM person GROUP BY country_of_birth HAVING COUNT (*) > 51 ORDER BY country_of_birth;
 country_of_birth | count
------------------+-------
 China            |   176
 Indonesia        |   101
 Philippines      |    55
 Russia           |    62
(4 rows)

test=#  SELECT country_of_birth, COUNT(*) FROM person GROUP BY country_of_birth HAVING COUNT (*) >= 101 ORDER BY country_of_birth;
 country_of_birth | count
------------------+-------
 China            |   176
 Indonesia        |   101
(2 rows)

19. ADDING NEW TABLE AND DATA USING MOCKAROO

test=# \i 'C:/Users/Acer_Nitro/Downloads/CAR.sql'
CREATE TABLE
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
test=# SELECT * FROM CAR;
  id  |     make      |          model          |   price
------+---------------+-------------------------+-----------
    1 | Volkswagen    | Eurovan                 | $60144.40
    2 | Mitsubishi    | Pajero                  | $34532.75
    3 | Nissan        | Quest                   | $17026.94
    4 | Aston Martin  | DBS                     | $94046.89
    5 | Porsche       | 944                     | $57044.49
    6 | Ford          | Flex                    | $74213.37
    7 | Ford          | Mustang                 | $58104.02
    8 | Buick         | Riviera                 | $64766.46
    9 | Saturn        | Aura                    | $15710.04
   10 | Mazda         | B-Series                | $59021.29
   11 | Holden        | VS Commodore            | $55955.82
   12 | Audi          | V8                      | $11433.88
   13 | BMW           | M5                      | $53190.99
   14 | Buick         | Rendezvous              | $80080.75
   15 | GMC           | Sierra 3500             | $37042.01
   16 | Nissan        | JUKE                    | $43475.15
   17 | Volkswagen    | Golf                    | $84786.46
   18 | GMC           | Sierra 1500             | $82297.21
   19 | Mercedes-Benz | M-Class                 | $66371.41
   20 | BMW           | M5                      | $17516.62
   21 | Lotus         | Elise                   | $25654.98
   22 | Chevrolet     | Aveo                    | $23936.50
   23 | Toyota        | MR2                     | $76095.54
   24 | Spyker        | C8 Spyder               | $90542.29
   25 | Lincoln       | Continental             | $36465.90
   26 | Alfa Romeo    | Spider                  | $45473.46
   27 | Ford          | Taurus                  | $13294.03
   28 | Pontiac       | Montana                 | $18524.84
   29 | Lincoln       | Continental             | $29829.14
   30 | Jeep          | Cherokee                | $88754.96
   31 | Toyota        | Avalon                  | $53385.11
   32 | Volkswagen    | Passat                  | $46482.76
   33 | Subaru        | Legacy                  | $59201.78
   34 | Honda         | Civic                   | $85008.96
   35 | Lexus         | GX                      | $90944.35
   36 | Toyota        | Tundra                  | $36717.28
   37 | MINI          | Cooper Clubman          | $37423.14
   38 | Subaru        | Tribeca                 | $61301.81
   39 | Mercedes-Benz | C-Class                 | $59543.13
   40 | Land Rover    | Range Rover             | $41339.88
   41 | Mercedes-Benz | CLS-Class               | $59800.10
   42 | MINI          | Countryman              | $13796.73
   43 | Ford          | Bronco                  | $77021.75
   44 | Mazda         | MX-5                    | $53432.10
   45 | Oldsmobile    | Silhouette              | $54421.51
   46 | Isuzu         | Oasis                   | $44266.19
   47 | Suzuki        | Reno                    | $51111.89
   48 | Chevrolet     | Suburban 2500           | $21717.32
   49 | Mazda         | Navajo                  | $10439.38
   50 | Toyota        | Corolla                 | $24649.99
   51 | Lotus         | Exige                   | $55637.91
   52 | Jaguar        | XJ Series               | $71601.94
   53 | Hyundai       | Accent                  | $18019.89
   54 | Lexus         | LS                      | $57040.69
   55 | Mazda         | RX-8                    | $82460.68
   56 | Subaru        | Tribeca                 | $23232.78
   57 | Toyota        | Celica                  | $32350.85
   58 | Suzuki        | Swift                   | $12664.52
   59 | Mitsubishi    | Tredia                  | $55777.19
   60 | Buick         | Electra                 | $63204.34
   61 | GMC           | Yukon XL 2500           | $14895.87
   62 | Saab          | 9000                    | $82437.16
   63 | Volvo         | 850                     | $45819.10
   64 | Chevrolet     | Suburban 1500           | $86441.93
   65 | Pontiac       | Vibe                    | $36427.64
   66 | Chevrolet     | Camaro                  | $43229.41
   67 | Toyota        | Sequoia                 | $56979.65
   68 | Lexus         | LX                      | $79546.22
   69 | Chevrolet     | Silverado 2500          | $88927.93
   70 | Hyundai       | Veracruz                | $25935.32
   71 | Dodge         | Caravan                 | $30974.62
   72 | Chevrolet     | G-Series G20            | $61648.46
   73 | Chrysler      | Prowler                 | $38415.67
   74 | Acura         | Integra                 | $97109.38
   75 | BMW           | 3 Series                | $37076.65
   76 | Oldsmobile    | Achieva                 | $93277.46
   77 | Subaru        | B9 Tribeca              | $20791.12
   78 | Lotus         | Exige                   | $85108.15
   79 | Honda         | Accord                  | $14602.51
   80 | Scion         | xD                      | $87620.61
   81 | Lexus         | LS                      | $73012.95
   82 | BMW           | 8 Series                | $97014.61
   83 | Bentley       | Azure T                 | $76056.10
   84 | Mazda         | 626                     | $20881.79
   85 | Toyota        | Matrix                  | $84727.54
   86 | Lincoln       | Town Car                | $62997.57
   87 | Oldsmobile    | 88                      | $84895.63
   88 | Audi          | Coupe Quattro           | $11493.60
   89 | Mazda         | 929                     | $68642.55
   90 | Porsche       | 944                     | $65449.55
   91 | Volvo         | XC70                    | $23981.24
   92 | Chevrolet     | Camaro                  | $86084.18
   93 | Dodge         | Charger                 | $27021.42
   94 | Mitsubishi    | Challenger              | $74892.89
   95 | Dodge         | Ram 3500                | $42696.22
   96 | Chevrolet     | G-Series G30            | $42153.54
   97 | Lexus         | LX                      | $93494.47
   98 | Subaru        | Forester                | $84087.87
   99 | Mitsubishi    | Challenger              | $55462.37
  100 | Subaru        | Forester                | $74494.63
  101 | Honda         | Odyssey                 | $16227.64
  102 | Ford          | Thunderbird             | $98638.19
  103 | Honda         | S2000                   | $81306.21
  104 | Mercury       | Villager                | $69353.36
  105 | Honda         | Pilot                   | $95108.55
  106 | Porsche       | 924 S                   | $41843.77
  107 | Plymouth      | Neon                    | $37504.95
  108 | Toyota        | Land Cruiser            | $11129.87
  109 | Dodge         | Journey                 | $76198.23
  110 | Acura         | Integra                 | $14944.28
  111 | Toyota        | Camry                   | $31150.88
  112 | GMC           | Savana 2500             | $84906.25
  113 | Cadillac      | DeVille                 | $84033.34
  114 | BMW           | 3 Series                | $48113.10
  115 | Toyota        | RAV4                    | $78461.21
  116 | Lincoln       | Navigator               | $20873.53
  117 | Toyota        | T100 Xtra               | $50095.88
  118 | Pontiac       | Gemini                  | $53198.09
  119 | Chevrolet     | Express 1500            | $62488.86
  120 | Ford          | Festiva                 | $92558.78
  121 | Pontiac       | Grand Prix              | $68336.67
  122 | Toyota        | Celica                  | $71356.41
  123 | Mercedes-Benz | C-Class                 | $15029.01
  124 | Pontiac       | Turbo Firefly           | $96405.85
  125 | Mercedes-Benz | S-Class                 | $75140.96
  126 | Porsche       | Boxster                 | $11376.08
  127 | Hyundai       | Genesis                 | $86443.26
  128 | Jaguar        | X-Type                  | $47506.80
  129 | Acura         | TSX                     | $86803.58
  130 | Daewoo        | Leganza                 | $11190.18
  131 | Acura         | RSX                     | $12335.18
  132 | Toyota        | Xtra                    | $11334.86
  133 | Dodge         | Grand Caravan           | $96480.46
  134 | GMC           | Canyon                  | $90913.06
  135 | Pontiac       | GTO                     | $17908.92
  136 | Bentley       | Arnage                  | $58406.67
  137 | Dodge         | Caravan                 | $56423.53
  138 | Audi          | V8                      | $64205.49
  139 | Isuzu         | Rodeo                   | $27845.98
  140 | Honda         | Element                 | $60342.70
  141 | Kia           | Sorento                 | $14452.82
  142 | Ford          | LTD Crown Victoria      | $26827.09
  143 | Hummer        | H1                      | $78964.85
  144 | Land Rover    | LR4                     | $46810.61
  145 | Hyundai       | Accent                  | $71675.36
  146 | Buick         | Skylark                 | $94485.66
  147 | Pontiac       | Grand Prix              | $51865.33
  148 | Mercedes-Benz | R-Class                 | $69308.16
  149 | Lincoln       | MKX                     | $30423.48
  150 | Pontiac       | Montana                 | $70522.49
  151 | Honda         | Passport                | $90803.11
  152 | Mitsubishi    | Pajero                  | $88215.19
  153 | Ford          | Econoline E250          | $83674.06
  154 | Ford          | Ranger                  | $76961.40
  155 | BMW           | 525                     | $21006.11
  156 | Mercedes-Benz | W201                    | $68214.39
  157 | Ford          | F350                    | $47396.81
  158 | Ford          | Festiva                 | $41172.94
  159 | Land Rover    | Discovery Series II     | $36233.21
  160 | Land Rover    | Freelander              | $95325.23
  161 | Audi          | V8                      | $45534.20
  162 | Chevrolet     | Caprice                 | $58655.93
  163 | Chevrolet     | Sportvan G20            | $51229.63
  164 | Ford          | F350                    | $20121.00
  165 | Toyota        | Land Cruiser            | $71023.77
  166 | Audi          | V8                      | $61069.66
  167 | Saab          | 9000                    | $96099.84
  168 | Acura         | NSX                     | $99137.77
  169 | Porsche       | 928                     | $49163.01
  170 | Ford          | Explorer                | $94224.50
  171 | Maybach       | Landaulet               | $40723.03
  172 | Lamborghini   | Diablo                  | $72637.45
  173 | Plymouth      | Neon                    | $95423.06
  174 | Ford          | Freestyle               | $81726.60
  175 | Mitsubishi    | Excel                   | $39652.71
  176 | Mitsubishi    | Raider                  | $74834.13
  177 | Nissan        | 300ZX                   | $88835.33
  178 | Acura         | TL                      | $57864.73
  179 | Dodge         | Avenger                 | $57154.55
  180 | Suzuki        | Swift                   | $11139.41
  181 | Isuzu         | Hombre Space            | $84648.41
  182 | Chevrolet     | Suburban 1500           | $14560.61
  183 | Dodge         | Caravan                 | $50986.83
  184 | Subaru        | Legacy                  | $86091.00
  185 | Toyota        | Venza                   | $24304.91
  186 | Hyundai       | Veracruz                | $47913.96
  187 | GMC           | Sierra 2500             | $16881.45
  188 | Acura         | Legend                  | $42611.25
  189 | Mazda         | Mazda3                  | $96988.64
  190 | Dodge         | Ram                     | $29126.21
  191 | Mitsubishi    | Galant                  | $63461.48
  192 | Audi          | 100                     | $80755.09
  193 | Audi          | 4000                    | $89467.72
  194 | Rolls-Royce   | Phantom                 | $41871.28
  195 | Geo           | Metro                   | $98958.68
  196 | Volkswagen    | Cabriolet               | $20696.67
  197 | Ford          | Club Wagon              | $27811.37
  198 | Porsche       | 928                     | $81273.07
  199 | Cadillac      | Escalade                | $62512.22
  200 | Infiniti      | Q                       | $81141.99
  201 | Dodge         | Ram Van 3500            | $43936.07
  202 | Land Rover    | Freelander              | $83011.17
  203 | Cadillac      | Escalade                | $22046.37
  204 | Chrysler      | 300                     | $86803.45
  205 | Mercury       | Mountaineer             | $12170.91
  206 | Buick         | Skyhawk                 | $91165.27
  207 | Mitsubishi    | Galant                  | $56504.42
  208 | Lexus         | GX                      | $49301.40
  209 | Mitsubishi    | Starion                 | $26477.88
  210 | Land Rover    | Range Rover             | $47567.20
  211 | Ford          | Bronco                  | $20812.52
  212 | Ford          | Econoline E250          | $18360.51
  213 | Plymouth      | Colt                    | $92411.26
  214 | Nissan        | Frontier                | $76398.51
  215 | Chrysler      | Town & Country          | $79017.17
  216 | Ford          | Mustang                 | $24518.57
  217 | Mitsubishi    | Truck                   | $56806.34
  218 | Audi          | 100                     | $32582.85
  219 | Chevrolet     | Cobalt                  | $54348.52
  220 | Mercury       | Cougar                  | $94068.67
  221 | Chevrolet     | Avalanche               | $93372.86
  222 | Nissan        | Armada                  | $96756.54
  223 | GMC           | Savana 2500             | $45153.38
  224 | Bentley       | Continental             | $11959.99
  225 | GMC           | Suburban 1500           | $49433.84
  226 | Volkswagen    | New Beetle              | $81366.85
  227 | Mitsubishi    | Pajero                  | $27482.60
  228 | Subaru        | Impreza                 | $28503.65
  229 | Volvo         | S90                     | $64482.53
  230 | Saturn        | Sky                     | $89978.11

test=# SELECT MAX(price) FROM car;
    max
-----------
 $99773.61
(1 row)

test=# SELECT MIN(price) FROM car;
    min
-----------
 $10061.49
(1 row)

SELECT AVG(REPLACE(REPLACE(price, '$', ''), ',', '')::numeric) FROM car;
        avg
--------------------
 55658.829110000000
(1 row)

test=# SELECT make, model, MIN(price) FROM CAR GROUP BY make, model;
     make      |          model          |    min
---------------+-------------------------+-----------
 Pontiac       | GTO                     | $17908.92
 Mitsubishi    | Sigma                   | $32035.52
 Toyota        | Land Cruiser            | $11129.87
 Mercedes-Benz | S-Class                 | $75140.96
 BMW           | M6                      | $50350.07
 Saturn        | Aura                    | $15710.04
 Kia           | Amanti                  | $95329.69
 Oldsmobile    | Silhouette              | $54421.51
 Subaru        | Forester                | $34631.14
 Hyundai       | Veloster                | $98706.18
 Ferrari       | 612 Scaglietti          | $85253.38
 Jeep          | Grand Cherokee          | $22262.87
 Hyundai       | Accent                  | $18019.89
 Isuzu         | Rodeo                   | $27845.98
 Infiniti      | G                       | $35614.47
 Buick         | Electra                 | $63204.34
 Buick         | Skyhawk                 | $91165.27
 Nissan        | Xterra                  | $33650.25
 Nissan        | 300ZX                   | $61981.67
 Volvo         | XC60                    | $57233.71
 Toyota        | Xtra                    | $11334.86
 Audi          | 4000                    | $89467.72
 Audi          | A8                      | $40457.16
 Hyundai       | Sonata                  | $36702.40
 Chrysler      | Voyager                 | $75949.01
 Bentley       | Continental             | $11959.99
 Dodge         | Charger                 | $27021.42
-- More  --

test=# SELECT make, model, MAX(price) FROM CAR GROUP BY make, model;
     make      |          model          |    max
---------------+-------------------------+-----------
 Pontiac       | GTO                     | $17908.92
 Mitsubishi    | Sigma                   | $32035.52
 Toyota        | Land Cruiser            | $71023.77
 Mercedes-Benz | S-Class                 | $75140.96
 BMW           | M6                      | $50350.07
 Saturn        | Aura                    | $49598.64
 Kia           | Amanti                  | $95329.69
 Oldsmobile    | Silhouette              | $95779.09
 Subaru        | Forester                | $84087.87
 Hyundai       | Veloster                | $98706.18
 Ferrari       | 612 Scaglietti          | $85253.38
 Jeep          | Grand Cherokee          | $72174.03
 Hyundai       | Accent                  | $71675.36
 Isuzu         | Rodeo                   | $91920.42
 Infiniti      | G                       | $37892.85
 Buick         | Electra                 | $63204.34
 Buick         | Skyhawk                 | $91165.27
 Nissan        | Xterra                  | $33650.25
 Nissan        | 300ZX                   | $88835.33
 Volvo         | XC60                    | $86446.41
 Toyota        | Xtra                    | $11334.86
 Audi          | 4000                    | $89467.72
 Audi          | A8                      | $86199.34
 Hyundai       | Sonata                  | $76889.69
 Chrysler      | Voyager                 | $75949.01
 Bentley       | Continental             | $11959.99
 Dodge         | Charger                 | $27021.42
-- More  --

20.Calculating Min, Max & Average 

test=# SELECT make, MAX(price) FROM CAR GROUP BY make, model;
     make      |    max
---------------+-----------
 Pontiac       | $17908.92
 Mitsubishi    | $32035.52
 Toyota        | $71023.77
 Mercedes-Benz | $75140.96
 BMW           | $50350.07
 Saturn        | $49598.64
 Kia           | $95329.69
 Oldsmobile    | $95779.09
 Subaru        | $84087.87
 Hyundai       | $98706.18
 Ferrari       | $85253.38
 Jeep          | $72174.03
 Hyundai       | $71675.36
 Isuzu         | $91920.42
 Infiniti      | $37892.85
 Buick         | $63204.34
 Buick         | $91165.27
 Nissan        | $33650.25
 Nissan        | $88835.33
 Volvo         | $86446.41
 Toyota        | $11334.86
 Audi          | $89467.72
 Audi          | $86199.34
 Hyundai       | $76889.69
 Chrysler      | $75949.01
 Bentley       | $11959.99
 Dodge         | $27021.42
-- More  --

test=# SELECT make, MIN(price) FROM CAR GROUP BY make, model;
     make      |    min
---------------+-----------
 Pontiac       | $17908.92
 Mitsubishi    | $32035.52
 Toyota        | $11129.87
 Mercedes-Benz | $75140.96
 BMW           | $50350.07
 Saturn        | $15710.04
 Kia           | $95329.69
 Oldsmobile    | $54421.51
 Subaru        | $34631.14
 Hyundai       | $98706.18
 Ferrari       | $85253.38
 Jeep          | $22262.87
 Hyundai       | $18019.89
 Isuzu         | $27845.98
 Infiniti      | $35614.47
 Buick         | $63204.34
 Buick         | $91165.27
 Nissan        | $33650.25
 Nissan        | $61981.67
 Volvo         | $57233.71
 Toyota        | $11334.86
 Audi          | $89467.72
 Audi          | $40457.16
 Hyundai       | $36702.40
 Chrysler      | $75949.01
 Bentley       | $11959.99
 Dodge         | $27021.42
-- More  --

test=# SELECT make, AVG(REPLACE(REPLACE(price, '$', ''), ',', '')::numeric) FROM CAR GROUP BY make, model;
     make      |          avg
---------------+------------------------
 Pontiac       | 17908.9200000000000000
 Mitsubishi    |     32035.520000000000
 Toyota        |     44014.616666666667
 Mercedes-Benz |     75140.960000000000
 BMW           |     50350.070000000000
 Saturn        |     32654.340000000000
 Kia           |     95329.690000000000
 Oldsmobile    |     75100.300000000000
 Subaru        |     64404.546666666667
 Hyundai       |     98706.180000000000
 Ferrari       |     85253.380000000000
 Jeep          |     47218.450000000000
 Hyundai       |     46603.820000000000
 Isuzu         |     59883.200000000000
 Infiniti      |     36753.660000000000
 Buick         |     63204.340000000000
 Buick         |     91165.270000000000
 Nissan        |     33650.250000000000
 Nissan        |     75408.500000000000
 Volvo         |     71840.060000000000
 Toyota        | 11334.8600000000000000
 Audi          |     89467.720000000000
 Audi          |     63328.250000000000
 Hyundai       |     56796.045000000000
 Chrysler      |     75949.010000000000
 Bentley       | 11959.9900000000000000
 Dodge         |     27021.420000000000
-- More  --

test=# SELECT make, ROUND(AVG(REPLACE(REPLACE(price, '$', ''), ',', '')::numeric)) FROM CAR GROUP BY make, model;
     make      | round
---------------+-------
 Pontiac       | 17909
 Mitsubishi    | 32036
 Toyota        | 44015
 Mercedes-Benz | 75141
 BMW           | 50350
 Saturn        | 32654
 Kia           | 95330
 Oldsmobile    | 75100
 Subaru        | 64405
 Hyundai       | 98706
 Ferrari       | 85253
 Jeep          | 47218
 Hyundai       | 46604
 Isuzu         | 59883
 Infiniti      | 36754
 Buick         | 63204
 Buick         | 91165
 Nissan        | 33650
 Nissan        | 75409
 Volvo         | 71840
 Toyota        | 11335
 Audi          | 89468
 Audi          | 63328
 Hyundai       | 56796
 Chrysler      | 75949
 Bentley       | 11960
 Dodge         | 27021
-- More  --

21. SUM    (on prompt)
test=# SELECT SUM(REPLACE(REPLACE(price, '$', ''), ',', '')::numeric) FROM CAR;
     sum
-------------
 55658829.11
(1 row)

test=# SELECT make, SUM(REPLACE(REPLACE(price, '$', ''), ',', '')::numeric) FROM CAR GROUP BY make;
     make      |    sum
---------------+------------
 Ford          | 5378211.89
 Maserati      |  508277.39
 Dodge         | 2815950.19
 Infiniti      |  454046.59
 MINI          |   78362.77
 Bentley       |  447001.47
 Austin        |   22413.65
 Pontiac       | 2099421.69
 Plymouth      |  290885.27
 Holden        |   55955.82
 Audi          | 1391839.40
 Panoz         |   45555.88
 Lexus         | 1546391.00
 Jeep          |  563797.10
 Volvo         |  857647.06
 Cadillac      | 1236883.84
 Acura         | 1033691.46
 Suzuki        | 1044516.22
 Aston Martin  |  323794.77
 Mitsubishi    | 2075326.40
 Ferrari       |   85253.38
 Chrysler      | 1019254.50
 Isuzu         |  661418.54
 GMC           | 2108102.49
 Maybach       |  480828.12
 Lincoln       |  866805.04
 Honda         | 1599655.49
-- More  --

22. BASICS OF ARITHMETICS OPERATORS

test=# SELECT 10^2;
 ?column?
----------
      100
(1 row)

test=# SELECT 10^3;
 ?column?
----------
     1000
(1 row)

test=# SELECT factorial(5);
 factorial
-----------
       120
(1 row)

test=# SELECT 10 % 3;
 ?column?
----------
        1
(1 row)

test=# SELECT 10 % 4;
 ?column?
----------
        2
(1 row)

test=# SELECT 10 % 5;
 ?column?
----------
        0
(1 row)

23. ARITHMETIC OPERATORS (ROUND)

test=# SELECT id, make, model, price,REPLACE(REPLACE(price, '$', ''), ',', '')::numeric * 0.10 FROM CAR;
  id  |     make      |          model          |   price   | ?column?
------+---------------+-------------------------+-----------+-----------
    1 | Volkswagen    | Eurovan                 | $60144.40 | 6014.4400
    2 | Mitsubishi    | Pajero                  | $34532.75 | 3453.2750
    3 | Nissan        | Quest                   | $17026.94 | 1702.6940
    4 | Aston Martin  | DBS                     | $94046.89 | 9404.6890
    5 | Porsche       | 944                     | $57044.49 | 5704.4490
    6 | Ford          | Flex                    | $74213.37 | 7421.3370
    7 | Ford          | Mustang                 | $58104.02 | 5810.4020
    8 | Buick         | Riviera                 | $64766.46 | 6476.6460
    9 | Saturn        | Aura                    | $15710.04 | 1571.0040
   10 | Mazda         | B-Series                | $59021.29 | 5902.1290
   11 | Holden        | VS Commodore            | $55955.82 | 5595.5820
   12 | Audi          | V8                      | $11433.88 | 1143.3880
   13 | BMW           | M5                      | $53190.99 | 5319.0990
   14 | Buick         | Rendezvous              | $80080.75 | 8008.0750
   15 | GMC           | Sierra 3500             | $37042.01 | 3704.2010
   16 | Nissan        | JUKE                    | $43475.15 | 4347.5150
   17 | Volkswagen    | Golf                    | $84786.46 | 8478.6460
   18 | GMC           | Sierra 1500             | $82297.21 | 8229.7210
   19 | Mercedes-Benz | M-Class                 | $66371.41 | 6637.1410
   20 | BMW           | M5                      | $17516.62 | 1751.6620
   21 | Lotus         | Elise                   | $25654.98 | 2565.4980
   22 | Chevrolet     | Aveo                    | $23936.50 | 2393.6500
   23 | Toyota        | MR2                     | $76095.54 | 7609.5540
   24 | Spyker        | C8 Spyder               | $90542.29 | 9054.2290
   25 | Lincoln       | Continental             | $36465.90 | 3646.5900
   26 | Alfa Romeo    | Spider                  | $45473.46 | 4547.3460
   27 | Ford          | Taurus                  | $13294.03 | 1329.4030
-- More  --

test=# SELECT id, make, model, price, ROUND(REPLACE(REPLACE(price, '$', ''), ',', '')::numeric * 0.10, 2) AS ten_percent FROM CAR;
  id  |     make      |          model          |   price   | ten_percent
------+---------------+-------------------------+-----------+-------------
    1 | Volkswagen    | Eurovan                 | $60144.40 |     6014.44
    2 | Mitsubishi    | Pajero                  | $34532.75 |     3453.28
    3 | Nissan        | Quest                   | $17026.94 |     1702.69
    4 | Aston Martin  | DBS                     | $94046.89 |     9404.69
    5 | Porsche       | 944                     | $57044.49 |     5704.45
    6 | Ford          | Flex                    | $74213.37 |     7421.34
    7 | Ford          | Mustang                 | $58104.02 |     5810.40
    8 | Buick         | Riviera                 | $64766.46 |     6476.65
    9 | Saturn        | Aura                    | $15710.04 |     1571.00
   10 | Mazda         | B-Series                | $59021.29 |     5902.13
   11 | Holden        | VS Commodore            | $55955.82 |     5595.58
   12 | Audi          | V8                      | $11433.88 |     1143.39
   13 | BMW           | M5                      | $53190.99 |     5319.10
   14 | Buick         | Rendezvous              | $80080.75 |     8008.08
   15 | GMC           | Sierra 3500             | $37042.01 |     3704.20
   16 | Nissan        | JUKE                    | $43475.15 |     4347.52
   17 | Volkswagen    | Golf                    | $84786.46 |     8478.65
   18 | GMC           | Sierra 1500             | $82297.21 |     8229.72
   19 | Mercedes-Benz | M-Class                 | $66371.41 |     6637.14
   20 | BMW           | M5                      | $17516.62 |     1751.66
   21 | Lotus         | Elise                   | $25654.98 |     2565.50
   22 | Chevrolet     | Aveo                    | $23936.50 |     2393.65
   23 | Toyota        | MR2                     | $76095.54 |     7609.55
   24 | Spyker        | C8 Spyder               | $90542.29 |     9054.23
   25 | Lincoln       | Continental             | $36465.90 |     3646.59
   26 | Alfa Romeo    | Spider                  | $45473.46 |     4547.35
   27 | Ford          | Taurus                  | $13294.03 |     1329.40
-- More  --

SELECT id, make, model, price,
       ROUND(REPLACE(REPLACE(price, '$', ''), ',', '')::numeric * 0.10, 2) AS ten_percent,
       ROUND(REPLACE(REPLACE(price, '$', ''), ',', '')::numeric -
             (REPLACE(REPLACE(price, '$', ''), ',', '')::numeric * 0.10), 2) AS discounted_price
FROM CAR;

  id  |     make      |          model          |   price   | ten_percent | discounted_price
------+---------------+-------------------------+-----------+-------------+------------------
    1 | Volkswagen    | Eurovan                 | $60144.40 |     6014.44 |         54129.96
    2 | Mitsubishi    | Pajero                  | $34532.75 |     3453.28 |         31079.48
    3 | Nissan        | Quest                   | $17026.94 |     1702.69 |         15324.25
    4 | Aston Martin  | DBS                     | $94046.89 |     9404.69 |         84642.20
    5 | Porsche       | 944                     | $57044.49 |     5704.45 |         51340.04
    6 | Ford          | Flex                    | $74213.37 |     7421.34 |         66792.03
    7 | Ford          | Mustang                 | $58104.02 |     5810.40 |         52293.62
    8 | Buick         | Riviera                 | $64766.46 |     6476.65 |         58289.81
    9 | Saturn        | Aura                    | $15710.04 |     1571.00 |         14139.04
   10 | Mazda         | B-Series                | $59021.29 |     5902.13 |         53119.16
   11 | Holden        | VS Commodore            | $55955.82 |     5595.58 |         50360.24
   12 | Audi          | V8                      | $11433.88 |     1143.39 |         10290.49
   13 | BMW           | M5                      | $53190.99 |     5319.10 |         47871.89
   14 | Buick         | Rendezvous              | $80080.75 |     8008.08 |         72072.68
   15 | GMC           | Sierra 3500             | $37042.01 |     3704.20 |         33337.81
   16 | Nissan        | JUKE                    | $43475.15 |     4347.52 |         39127.64
   17 | Volkswagen    | Golf                    | $84786.46 |     8478.65 |         76307.81
   18 | GMC           | Sierra 1500             | $82297.21 |     8229.72 |         74067.49
   19 | Mercedes-Benz | M-Class                 | $66371.41 |     6637.14 |         59734.27
   20 | BMW           | M5                      | $17516.62 |     1751.66 |         15764.96
   21 | Lotus         | Elise                   | $25654.98 |     2565.50 |         23089.48
   22 | Chevrolet     | Aveo                    | $23936.50 |     2393.65 |         21542.85
   23 | Toyota        | MR2                     | $76095.54 |     7609.55 |         68485.99
   24 | Spyker        | C8 Spyder               | $90542.29 |     9054.23 |         81488.06
   25 | Lincoln       | Continental             | $36465.90 |     3646.59 |         32819.31
   26 | Alfa Romeo    | Spider                  | $45473.46 |     4547.35 |         40926.11
   27 | Ford          | Taurus                  | $13294.03 |     1329.40 |         11964.63
-- More  --

24. ALIAS

SELECT id, make, model, price AS original_price,
       ROUND(REPLACE(REPLACE(price, '$', ''), ',', '')::numeric * 0.10, 2) AS ten_percent,
       ROUND(REPLACE(REPLACE(price, '$', ''), ',', '')::numeric -
             (REPLACE(REPLACE(price, '$', ''), ',', '')::numeric * 0.10), 2) AS discount_after_10_percent
FROM CAR;

 id  |     make      |          model          | original_price | ten_percent | discount_after_10_percent
------+---------------+-------------------------+----------------+-------------+---------------------------
    1 | Volkswagen    | Eurovan                 | $60144.40      |     6014.44 |                  54129.96
    2 | Mitsubishi    | Pajero                  | $34532.75      |     3453.28 |                  31079.48
    3 | Nissan        | Quest                   | $17026.94      |     1702.69 |                  15324.25
    4 | Aston Martin  | DBS                     | $94046.89      |     9404.69 |                  84642.20
    5 | Porsche       | 944                     | $57044.49      |     5704.45 |                  51340.04
    6 | Ford          | Flex                    | $74213.37      |     7421.34 |                  66792.03
    7 | Ford          | Mustang                 | $58104.02      |     5810.40 |                  52293.62
    8 | Buick         | Riviera                 | $64766.46      |     6476.65 |                  58289.81
    9 | Saturn        | Aura                    | $15710.04      |     1571.00 |                  14139.04
   10 | Mazda         | B-Series                | $59021.29      |     5902.13 |                  53119.16
   11 | Holden        | VS Commodore            | $55955.82      |     5595.58 |                  50360.24
   12 | Audi          | V8                      | $11433.88      |     1143.39 |                  10290.49
   13 | BMW           | M5                      | $53190.99      |     5319.10 |                  47871.89
   14 | Buick         | Rendezvous              | $80080.75      |     8008.08 |                  72072.68
   15 | GMC           | Sierra 3500             | $37042.01      |     3704.20 |                  33337.81
   16 | Nissan        | JUKE                    | $43475.15      |     4347.52 |                  39127.64
   17 | Volkswagen    | Golf                    | $84786.46      |     8478.65 |                  76307.81
   18 | GMC           | Sierra 1500             | $82297.21      |     8229.72 |                  74067.49
   19 | Mercedes-Benz | M-Class                 | $66371.41      |     6637.14 |                  59734.27
   20 | BMW           | M5                      | $17516.62      |     1751.66 |                  15764.96
   21 | Lotus         | Elise                   | $25654.98      |     2565.50 |                  23089.48
   22 | Chevrolet     | Aveo                    | $23936.50      |     2393.65 |                  21542.85
   23 | Toyota        | MR2                     | $76095.54      |     7609.55 |                  68485.99
   24 | Spyker        | C8 Spyder               | $90542.29      |     9054.23 |                  81488.06
   25 | Lincoln       | Continental             | $36465.90      |     3646.59 |                  32819.31
   26 | Alfa Romeo    | Spider                  | $45473.46      |     4547.35 |                  40926.11
   27 | Ford          | Taurus                  | $13294.03      |     1329.40 |                  11964.63
-- More  --

25. COALESCE        (on prompt)

test=# SELECT COALESCE(1);
 coalesce
----------
        1
(1 row)

test=# SELECT COALESCE(1) AS number;
 number
--------
      1
(1 row)

test=# SELECT COALESCE(null, 1) AS number;
 number
--------
      1
(1 row)

test=#  SELECT COALESCE(null, null, 1) AS number;
 number
--------
      1
(1 row)

test=# SELECT COALESCE(null, null, 1, 10) AS number;
 number
--------
      1
(1 row)

test=# SELECT COALESCE(email) FROM person;
               coalesce
--------------------------------------
 cturpey0@ask.com
 aswatheridge1@elpais.com
 aelbourne2@prlog.org
 nhousaman3@netlog.com
 mbetterton4@cbslocal.com
 jmcvaugh5@vistaprint.com
 kkensitt6@imageshack.us
 jbariball7@free.fr
 dcapron8@sourceforge.net
 mrawlings9@imdb.com
 jquiltera@nps.gov
 mgensavageb@homestead.com
 ochilverc@ca.gov
 cbrolechand@psu.edu
 jmousdalle@ox.ac.uk
 gweldonf@marriott.com
 alethamg@ezinearticles.com
 mmackimmh@omniture.com
 jmatselli@businesswire.com
 dsiehardj@miitbeian.gov.cn
 bmillwardk@latimes.com
 pmardel@youtu.be
 yjoneym@paypal.com
 dstallonn@seattletimes.com
 nterzzao@blinklist.com
 mmillhillp@mail.ru
 bandryuninq@edublogs.org
-- More  --

test=# SELECT COALESCE(email, 'Email not provided') FROM person;
               coalesce
--------------------------------------
 cturpey0@ask.com
 aswatheridge1@elpais.com
 aelbourne2@prlog.org
 nhousaman3@netlog.com
 mbetterton4@cbslocal.com
 jmcvaugh5@vistaprint.com
 kkensitt6@imageshack.us
 jbariball7@free.fr
 dcapron8@sourceforge.net
 mrawlings9@imdb.com
 jquiltera@nps.gov
 mgensavageb@homestead.com
 ochilverc@ca.gov
 cbrolechand@psu.edu
 jmousdalle@ox.ac.uk
 gweldonf@marriott.com
 alethamg@ezinearticles.com
 mmackimmh@omniture.com
 jmatselli@businesswire.com
 dsiehardj@miitbeian.gov.cn
 bmillwardk@latimes.com
 pmardel@youtu.be
 yjoneym@paypal.com
 dstallonn@seattletimes.com
 nterzzao@blinklist.com
 mmillhillp@mail.ru
 bandryuninq@edublogs.org
-- More  --

26. NULL IF           (on prompt)

test=# SELECT NULLIF(10, 10);
 nullif
--------

(1 row)

test=# SELECT NULLIF(10, 1);
 nullif
--------
     10
(1 row)


test=# SELECT NULLIF(100, 19);
 nullif
--------
    100
(1 row)

test=# SELECT NULLIF(100, 100);
 nullif
--------

(1 row)

test=# SELECT 10 / NULL;
 ?column?
----------

(1 row)

test=# SELECT 10 / NULLIF(2, 9);
 ?column?
----------
        5
(1 row)

test=# SELECT 10 / NULLIF(0, 0);
 ?column?
----------

(1 row)

test=# SELECT COALESCE(10 / NULLIF(0, 0), 0);
 coalesce
----------
        0
(1 row)

test=# SELECT COALESCE(10 / NULLIF(0, 0), 0);
 coalesce
----------
        0
(1 row)

27. Timestamps And Dates Course

test=# SELECT NOW();
              now
-------------------------------
 2026-02-14 10:02:47.052083+07
(1 row)

test=# SELECT NOW()::DATE;
    now
------------
 2026-02-14
(1 row)

test=# SELECT NOW()::TIME;
       now
-----------------
 10:04:51.190701
(1 row)

28. Adding And Subtracting With Dates       (on prompt)

test=# SELECT NOW() - INTERVAL '1 YEAR';
           ?column?
-------------------------------
 2025-02-14 10:07:11.819298+07
(1 row)

test=# SELECT NOW() - INTERVAL '10 YEARS';
           ?column?
-------------------------------
 2016-02-14 10:08:25.708431+07
(1 row)


test=# SELECT NOW() - INTERVAL '10 MONTHS';
           ?column?
-------------------------------
 2025-04-14 10:08:41.183487+07
(1 row)


test=# SELECT NOW() - INTERVAL '10 DAYS';
           ?column?
-------------------------------
 2026-02-04 10:08:57.582678+07
(1 row)

test=#  SELECT NOW() + INTERVAL '10 DAYS';
           ?column?
-------------------------------
 2026-02-24 10:11:20.302849+07
(1 row)


test=# SELECT NOW() + INTERVAL '10 MONTHS';
           ?column?
-------------------------------
 2026-12-14 10:11:35.558421+07
(1 row)

test=# SELECT (NOW() + INTERVAL '10 MONTHS')::DATE;
    date
------------
 2026-12-14
(1 row)

29. Extracting Fields From Timestamp 

test=# SELECT NOW();
              now
-------------------------------
 2026-02-14 11:37:58.816269+07
(1 row)


test=# SELECT EXTRACT(YEAR FROM NOW());
 extract
---------
    2026
(1 row)


test=# SELECT EXTRACT(MONTH FROM NOW());
 extract
---------
       2
(1 row)


test=# SELECT EXTRACT(DAY FROM NOW());
 extract
---------
      14
(1 row)


test=# SELECT EXTRACT(DOW FROM NOW());
 extract
---------
       6
(1 row)

test=# SELECT EXTRACT(CENTURY FROM NOW());
 extract
---------
      21
(1 row)

30.Age Function 

test=# SELECT first_name, last_name, gender, country_of_birth, date_of_birth, AGE(NOW(), date_of_birth) FROM person;
  first_name   |   last_name    |   gender    |          country_of_birth          | date_of_birth |                   age
---------------+----------------+-------------+------------------------------------+---------------+-----------------------------------------
 Chic          | Turpey         | Male        | Indonesia                          | 2018-05-15    | 7 years 8 mons 30 days 11:44:45.243079
 Archer        | Swatheridge    | Male        | China                              | 2018-07-11    | 7 years 7 mons 3 days 11:44:45.243079
 Amble         | Elbourne       | Male        | Japan                              | 2018-05-15    | 7 years 8 mons 30 days 11:44:45.243079
 Nance         | Housaman       | Female      | Kyrgyzstan                         | 2017-12-31    | 8 years 1 mon 14 days 11:44:45.243079
 Marsha        | Betterton      | Non-binary  | United States                      | 2018-11-16    | 7 years 2 mons 28 days 11:44:45.243079
 Julianne      | McVaugh        | Polygender  | China                              | 2018-01-21    | 8 years 24 days 11:44:45.243079
 Keith         | Kensitt        | Male        | Zimbabwe                           | 2018-02-12    | 8 years 2 days 11:44:45.243079
 Jozef         | Bariball       | Male        | United States                      | 2017-12-05    | 8 years 2 mons 9 days 11:44:45.243079
 D'arcy        | Capron         | Genderqueer | South Korea                        | 2018-01-30    | 8 years 15 days 11:44:45.243079
 Mavis         | Rawlings       | Female      | Poland                             | 2018-01-31    | 8 years 14 days 11:44:45.243079
 Jolie         | Quilter        | Female      | Ecuador                            | 2018-10-25    | 7 years 3 mons 20 days 11:44:45.243079
 Maryann       | Gensavage      | Female      | Guinea-Bissau                      | 2018-11-05    | 7 years 3 mons 9 days 11:44:45.243079
 Odo           | Chilver        | Male        | Indonesia                          | 2018-08-19    | 7 years 5 mons 26 days 11:44:45.243079
 Charlton      | Brolechan      | Male        | Pakistan                           | 2018-05-18    | 7 years 8 mons 27 days 11:44:45.243079
 Jasmin        | Mousdall       | Genderfluid | Norway                             | 2018-06-28    | 7 years 7 mons 16 days 11:44:45.243079
 Georgena      | Weldon         | Non-binary  | Kazakhstan                         | 2018-04-29    | 7 years 9 mons 15 days 11:44:45.243079
 Anthiathia    | Letham         | Female      | Japan                              | 2018-03-31    | 7 years 10 mons 14 days 11:44:45.243079
 Mahmoud       | MacKimm        | Male        | Vietnam                            | 2018-04-09    | 7 years 10 mons 5 days 11:44:45.243079
 Jeramie       | Matsell        | Genderfluid | Poland                             | 2018-06-06    | 7 years 8 mons 8 days 11:44:45.243079
 Dietrich      | Siehard        | Male        | China                              | 2018-04-16    | 7 years 9 mons 28 days 11:44:45.243079
 Bernard       | Millward       | Male        | Indonesia                          | 2018-07-05    | 7 years 7 mons 9 days 11:44:45.243079
 Pablo         | Marde          | Male        | Morocco                            | 2018-03-23    | 7 years 10 mons 22 days 11:44:45.243079
 Yovonnda      | Joney          | Female      | Laos                               | 2018-03-30    | 7 years 10 mons 15 days 11:44:45.243079
 Denice        | Stallon        | Female      | Chile                              | 2018-06-30    | 7 years 7 mons 14 days 11:44:45.243079
 Nicola        | Terzza         | Male        | Indonesia                          | 2018-07-24    | 7 years 6 mons 21 days 11:44:45.243079
 Maitilde      | Millhill       | Female      | Portugal                           | 2018-09-26    | 7 years 4 mons 18 days 11:44:45.243079
 Bella         | Andryunin      | Female      | Indonesia                          | 2018-01-21    | 8 years 24 days 11:44:45.243079
 Gil           | Finley         | Male        | Canada                             | 2018-10-13    | 7 years 4 mons 1 day 11:44:45.243079
 Willard       | Keeton         | Polygender  | Greece                             | 2018-07-09    | 7 years 7 mons 5 days 11:44:45.243079
 Pamela        | Hubach         | Female      | France                             | 2018-03-31    | 7 years 10 mons 14 days 11:44:45.243079
 Giuditta      | Klewi          | Female      | Indonesia                          | 2018-04-13    | 7 years 10 mons 1 day 11:44:45.243079
 Farlay        | Tayspell       | Polygender  | Brazil                             | 2018-03-22    | 7 years 10 mons 23 days 11:44:45.243079
 Lyda          | Himpson        | Female      | Italy                              | 2018-10-30    | 7 years 3 mons 15 days 11:44:45.243079
-- More  --

31. What Are Primary Keys 



32.Understanding Primary Keys           (on prompt)

test=# \d person 
                                         Table "public.person"
      Column      |          Type          | Collation | Nullable |              Default
------------------+------------------------+-----------+----------+------------------------------------
 id               | bigint                 |           | not null | nextval('person_id_seq'::regclass)
 first_name       | character varying(50)  |           | not null |
 last_name        | character varying(50)  |           | not null |
 gender           | character varying(20)  |           | not null |
 date_of_birth    | date                   |           | not null |
 email            | character varying(150) |           |          |
 country_of_birth | character varying(255) |           |          |
Indexes:
    "person_pkey" PRIMARY KEY, btree (id)

test=# SELECT * FROM person LIMIT 1;
 id | first_name | last_name | gender | date_of_birth |      email       | country_of_birth
----+------------+-----------+--------+---------------+------------------+------------------
  1 | Chic       | Turpey    | Male   | 2018-05-15    | cturpey0@ask.com | Indonesia
(1 row)

test=# ALTER TABLE person DROP CONSTRAINT person_pkey;
ALTER TABLE

test=# insert into person
test-# (id, first_name, last_name, gender, email, date_of_birth, country_of_birth)
test-# values
test-# (1, 'Chic', 'Turpey', 'Male', 'cturpey0@ask.com', '2018-05-15', 'Indonesia');
INSERT 0 1

test=# SELECT * FROM person WHERE id = 1;
 id | first_name | last_name | gender | date_of_birth |      email       | country_of_birth
----+------------+-----------+--------+---------------+------------------+------------------
  1 | Chic       | Turpey    | Male   | 2018-05-15    | cturpey0@ask.com | Indonesia
  1 | Chic       | Turpey    | Male   | 2018-05-15    | cturpey0@ask.com | Indonesia
(2 rows)

33. Adding Primary Key 

test=# insert into person
test-# (id, first_name, last_name, gender, email, date_of_birth, country_of_birth)
test-# values
test-# (1, 'Chic', 'Turpey', 'Male', 'cturpey0@ask.com', '2018-05-15', 'Indonesia');
INSERT 0 1
test=# SELECT * FROM person WHERE id = 1;
 id | first_name | last_name | gender | date_of_birth |      email       | country_of_birth
----+------------+-----------+--------+---------------+------------------+------------------
  1 | Chic       | Turpey    | Male   | 2018-05-15    | cturpey0@ask.com | Indonesia
(1 row)


test=# ALTER TABLE person ADD PRIMARY KEY (id);
ALTER TABLE
test=# \d person
                                         Table "public.person"
      Column      |          Type          | Collation | Nullable |              Default
------------------+------------------------+-----------+----------+------------------------------------
 id               | bigint                 |           | not null | nextval('person_id_seq'::regclass)
 first_name       | character varying(50)  |           | not null |
 last_name        | character varying(50)  |           | not null |
 gender           | character varying(20)  |           | not null |
 date_of_birth    | date                   |           | not null |
 email            | character varying(150) |           |          |
 country_of_birth | character varying(255) |           |          |
Indexes:
    "person_pkey" PRIMARY KEY, btree (id)


34.Unique Constraint                   (on prompt)

test=# SELECT email, count(*) FROM person GROUP BY email;
                email                 | count
--------------------------------------+-------
 bellerby1l@youtu.be                  |     1
 ggatenbyg7@sogou.com                 |     1
 mmossmanj4@prweb.com                 |     1
 fdelagua3z@wunderground.com          |     1
 vpainswickrp@webeden.co.uk           |     1
 lblaycockdd@comsenz.com              |     1
 mrengger8v@barnesandnoble.com        |     1
 kgeeringjd@goo.ne.jp                 |     1
 ggregao@instagram.com                |     1
 araistrick21@amazonaws.com           |     1
 dlafee1c@barnesandnoble.com          |     1
 fdubarrykk@intel.com                 |     1
 rkuschan2@smh.com.au                 |     1
 acaudreyfg@cbsnews.com               |     1
 mpoulsum7m@people.com.cn             |     1
 rphilcockkq@archive.org              |     1
 fmuneelyea@merriam-webster.com       |     1
 hdackio@shutterfly.com               |     1
 agosenellh5@un.org                   |     1
 mmaccleay9o@themeforest.net          |     1
 ajurasze6@barnesandnoble.com         |     1
 tharderoq@va.gov                     |     1
 hholehousehl@de.vu                   |     1
 mkrysztofiakll@geocities.com         |     1
 bolesen91@sohu.com                   |     1
 bmaccullochqw@acquirethisname.com    |     1
 hvaltihy@wordpress.com               |     1
-- More  --

test=# SELECT email, count(*) FROM person GROUP BY email HAVING COUNT(*) > 1;
 email | count
-------+-------
(0 rows)

test=# insert into person
test-# (first_name, last_name, gender, email, date_of_birth, country_of_birth)
test-# values
test-# ('Chic', 'Turpey', 'Male', 'cturpey0@ask.com', '2018-05-15', 'Indonesia');
INSERT 0 1
test=# SELECT email, count(*) FROM person GROUP BY email HAVING COUNT (*) > 1;
      email       | count
------------------+-------
 cturpey0@ask.com |     2
(1 row)


test=# SELECT * FROM person WHERE email = 'cturpey0@ask.com';
  id  | first_name | last_name | gender | date_of_birth |      email       | country_of_birth
------+------------+-----------+--------+---------------+------------------+------------------
    1 | Chic       | Turpey    | Male   | 2018-05-15    | cturpey0@ask.com | Indonesia
 1001 | Chic       | Turpey    | Male   | 2018-05-15    | cturpey0@ask.com | Indonesia
(2 rows)

test=# DELETE FROM person WHERE id = 1001;
DELETE 1
test=# SELECT * FROM person WHERE email = 'cturpey0@ask.com';
 id | first_name | last_name | gender | date_of_birth |      email       | country_of_birth
----+------------+-----------+--------+---------------+------------------+------------------
  1 | Chic       | Turpey    | Male   | 2018-05-15    | cturpey0@ask.com | Indonesia
(1 row)

test=# \d person
                                         Table "public.person"
      Column      |          Type          | Collation | Nullable |              Default
------------------+------------------------+-----------+----------+------------------------------------
 id               | bigint                 |           | not null | nextval('person_id_seq'::regclass)
 first_name       | character varying(50)  |           | not null |
 last_name        | character varying(50)  |           | not null |
 gender           | character varying(20)  |           | not null |
 date_of_birth    | date                   |           | not null |
 email            | character varying(150) |           |          |
 country_of_birth | character varying(255) |           |          |
Indexes:
    "person_pkey" PRIMARY KEY, btree (id)
	
test=# ALTER TABLE person ADD UNIQUE (email);
ALTER TABLE
test=# \d person
                                         Table "public.person"
      Column      |          Type          | Collation | Nullable |              Default
------------------+------------------------+-----------+----------+------------------------------------
 id               | bigint                 |           | not null | nextval('person_id_seq'::regclass)
 first_name       | character varying(50)  |           | not null |
 last_name        | character varying(50)  |           | not null |
 gender           | character varying(20)  |           | not null |
 date_of_birth    | date                   |           | not null |
 email            | character varying(150) |           |          |
 country_of_birth | character varying(255) |           |          |
Indexes:
    "person_pkey" PRIMARY KEY, btree (id)
    "person_email_key" UNIQUE CONSTRAINT, btree (email)

35. Check Constraints 

test=# insert into person
test-# (first_name, last_name, gender, email, date_of_birth, country_of_birth)
test-# values
test-# ('Chic', 'Turpey', 'Hello', 'hello@ask.com', '2018-05-15', 'Indonesia');
INSERT 0 1
test=# SELECT DISTINCT gender FROM person;
   gender
-------------
 Agender
 Hello
 Genderqueer
 Bigender
 Genderfluid
 Male
 Polygender
 Non-binary
 Female
(9 rows)

test=# DELETE FROM person
test-# WHERE gender NOT IN ('Female', 'Male');
DELETE 110
test=# ALTER TABLE person
test-# ADD CONSTRAINT gender_constraint
test-# CHECK (gender IN ('Female', 'Male'));
ALTER TABLE
test=# \d person
                                         Table "public.person"
      Column      |          Type          | Collation | Nullable |              Default
------------------+------------------------+-----------+----------+------------------------------------
 id               | bigint                 |           | not null | nextval('person_id_seq'::regclass)
 first_name       | character varying(50)  |           | not null |
 last_name        | character varying(50)  |           | not null |
 gender           | character varying(20)  |           | not null |
 date_of_birth    | date                   |           | not null |
 email            | character varying(150) |           |          |
 country_of_birth | character varying(255) |           |          |
Indexes:
    "person_pkey" PRIMARY KEY, btree (id)
    "person_email_key" UNIQUE CONSTRAINT, btree (email)
Check constraints:
    "gender_constraint" CHECK (gender::text = ANY (ARRAY['Female'::character varying, 'Male'::character varying]::text[]))

36. How to Delete Records            (on prompt)

test=# SELECT * FROM person;
test=# DELETE FROM person;
DELETE 890
test=# SELECT * FROM person;
 id | first_name | last_name | gender | date_of_birth | email | country_of_birth
----+------------+-----------+--------+---------------+-------+------------------
(0 rows)

test=# \i /Users/Acer_Nitro/Downloads/person.sql
psql:/Users/Acer_Nitro/Downloads/person.sql:9: ERROR:  relation "person" already exists
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:14: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1008, Marsha, Betterton, Non-binary, 2018-11-16, mbetterton4@cbslocal.com, United States).
psql:/Users/Acer_Nitro/Downloads/person.sql:15: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1009, Julianne, McVaugh, Polygender, 2018-01-21, jmcvaugh5@vistaprint.com, China).
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:18: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1012, D'arcy, Capron, Genderqueer, 2018-01-30, dcapron8@sourceforge.net, South Korea).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:24: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1018, Jasmin, Mousdall, Genderfluid, 2018-06-28, jmousdalle@ox.ac.uk, Norway).
psql:/Users/Acer_Nitro/Downloads/person.sql:25: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1019, Georgena, Weldon, Non-binary, 2018-04-29, gweldonf@marriott.com, Kazakhstan).
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:28: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1022, Jeramie, Matsell, Genderfluid, 2018-06-06, jmatselli@businesswire.com, Poland).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:38: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1032, Willard, Keeton, Polygender, 2018-07-09, wkeetons@cbsnews.com, Greece).
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:41: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1035, Farlay, Tayspell, Polygender, 2018-03-22, ftayspellv@forbes.com, Brazil).
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:43: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1037, Cami, Sisse, Agender, 2018-09-11, csissex@github.com, China).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:64: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1058, Brannon, Side, Bigender, 2018-08-30, bside1i@buzzfeed.com, Japan).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:76: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1070, Scarlett, Arger, Polygender, 2018-10-07, sarger1u@usda.gov, Portugal).
psql:/Users/Acer_Nitro/Downloads/person.sql:77: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1071, Linzy, Tuson, Bigender, 2018-09-03, ltuson1v@joomla.org, Russia).
psql:/Users/Acer_Nitro/Downloads/person.sql:78: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1072, Cullan, Gheorghe, Polygender, 2018-05-10, cgheorghe1w@people.com.cn, Indonesia).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:114: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1108, Gabi, Littefair, Polygender, 2018-05-15, glittefair2w@techcrunch.com, Philippines).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:119: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1113, Myrle, Gregore, Polygender, 2018-10-26, mgregore31@alexa.com, Philippines).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:135: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1129, Michelina, Pughe, Polygender, 2018-09-07, mpughe3h@state.tx.us, Poland).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:140: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1134, Fleurette, Belson, Non-binary, 2018-04-04, fbelson3m@mlb.com, China).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:147: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1141, Maxie, Dunridge, Genderfluid, 2017-12-09, mdunridge3t@berkeley.edu, Philippines).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:159: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1153, Gabie, Verzey, Non-binary, 2018-08-27, gverzey45@moonfruit.com, Indonesia).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:168: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1162, Agustin, Gossan, Non-binary, 2018-05-04, agossan4e@cbc.ca, Spain).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:176: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1170, Brear, Champken, Genderfluid, 2017-12-13, bchampken4m@comsenz.com, Serbia).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:194: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1188, Elwyn, Gillmore, Agender, 2018-02-17, egillmore54@nydailynews.com, United States).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:204: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1198, Malissa, Yurtsev, Genderqueer, 2018-04-15, myurtsev5e@e-recht24.de, Portugal).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:212: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1206, Martita, Wigin, Polygender, 2018-03-03, mwigin5m@ftc.gov, Argentina).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:219: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1213, Nert, Hanratty, Genderqueer, 2018-08-31, nhanratty5t@ycombinator.com, Ukraine).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:228: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1222, Timmi, Kinner, Genderqueer, 2018-03-03, tkinner62@indiegogo.com, Indonesia).
psql:/Users/Acer_Nitro/Downloads/person.sql:229: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1223, Vlad, Niccolls, Genderqueer, 2018-06-02, vniccolls63@jigsy.com, Russia).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:235: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1229, Osbert, Maddison, Polygender, 2018-05-31, omaddison69@princeton.edu, China).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:240: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1234, Svend, Greatham, Polygender, 2017-12-12, sgreatham6e@msu.edu, Japan).
psql:/Users/Acer_Nitro/Downloads/person.sql:241: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1235, Kimbell, Linger, Polygender, 2018-06-26, klinger6f@rakuten.co.jp, China).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:247: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1241, Hetty, Powlett, Polygender, 2018-07-16, hpowlett6l@google.cn, Madagascar).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:263: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1257, Cirillo, Bacop, Genderfluid, 2018-10-07, cbacop71@hc360.com, Denmark).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:271: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1265, See, Showen, Non-binary, 2018-08-07, sshowen79@miibeian.gov.cn, China).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:290: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1284, Cookie, Mapplethorpe, Agender, 2018-04-01, cmapplethorpe7s@harvard.edu, United States).
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:293: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1287, Sheeree, Strowan, Agender, 2018-10-17, sstrowan7v@blog.com, Indonesia).
psql:/Users/Acer_Nitro/Downloads/person.sql:294: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1288, Murdoch, Davydenko, Agender, 2018-10-09, mdavydenko7w@tinyurl.com, Poland).
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:296: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1290, Janette, Arnaldy, Non-binary, 2018-04-13, jarnaldy7y@chronoengine.com, Philippines).
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:300: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1294, Marla, Coucha, Genderqueer, 2018-08-04, mcoucha82@census.gov, Poland).
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:303: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1297, Theodor, Barkas, Agender, 2017-12-27, tbarkas85@behance.net, Jordan).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:309: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1303, Maddalena, Geator, Bigender, 2018-01-26, mgeator8b@creativecommons.org, China).
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:311: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1305, Codee, Cusack, Non-binary, 2018-04-21, ccusack8d@hhs.gov, South Africa).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:324: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1318, Gamaliel, Leitch, Agender, 2018-10-03, gleitch8q@histats.com, Sweden).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:340: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1334, Nerty, Beven, Genderqueer, 2018-10-28, nbeven96@indiatimes.com, Sudan).
psql:/Users/Acer_Nitro/Downloads/person.sql:341: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1335, Kathe, Longfellow, Non-binary, 2018-07-24, klongfellow97@bloomberg.com, Russia).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:370: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1364, Neille, Goult, Polygender, 2018-05-06, ngoulta0@ed.gov, China).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:384: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1378, Aldous, Pilmer, Polygender, 2018-06-04, apilmerae@alibaba.com, China).
psql:/Users/Acer_Nitro/Downloads/person.sql:385: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1379, Jaine, Beadnell, Bigender, 2018-10-27, jbeadnellaf@drupal.org, Canada).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:407: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1401, Coleen, Marchington, Bigender, 2018-10-19, cmarchingtonb1@ucsd.edu, Palestinian Territory).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:412: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1406, Ania, Hatley, Agender, 2018-08-12, ahatleyb6@comsenz.com, Peru).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:433: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1427, Farlay, Carriage, Agender, 2018-04-07, fcarriagebr@aol.com, Indonesia).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:444: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1438, Franzen, Sketh, Bigender, 2018-11-11, fskethc2@imgur.com, Indonesia).
psql:/Users/Acer_Nitro/Downloads/person.sql:445: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1439, Collete, Legier, Agender, 2018-07-31, clegierc3@wiley.com, Guinea).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:462: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1456, Jule, Brasier, Genderfluid, 2018-10-22, jbrasierck@fastcompany.com, Philippines).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:470: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1464, Maighdiln, Cordsen, Bigender, 2018-04-26, mcordsencs@google.ru, Argentina).
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:472: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1466, Storm, Brickett, Genderfluid, 2018-09-21, sbrickettcu@oakley.com, Poland).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:485: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1479, Stefania, Dubose, Bigender, 2018-04-27, sdubosed7@so-net.ne.jp, Croatia).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:509: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1503, Ginny, Vernall, Genderfluid, 2018-08-25, gvernalldv@webs.com, Thailand).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:523: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1517, Puff, Langlais, Polygender, 2018-03-19, planglaise9@webnode.com, Madagascar).
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:527: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1521, Geoffry, Basezzi, Genderqueer, 2018-05-08, gbasezzied@sina.com.cn, China).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:547: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1541, Hunter, Gilkison, Genderfluid, 2018-04-03, hgilkisonex@booking.com, Peru).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:554: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1548, Kellby, Jeremaes, Polygender, 2018-04-07, kjeremaesf4@bravesites.com, Yemen).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:564: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1558, Sheba, Paliser, Polygender, 2018-06-03, spaliserfe@bizjournals.com, Antigua and Barbuda).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:570: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1564, Waverley, Yeatman, Genderqueer, 2018-11-13, wyeatmanfk@cnn.com, Indonesia).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:589: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1583, Alexis, Simmonite, Polygender, 2018-11-01, asimmoniteg3@wikipedia.org, Thailand).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:605: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1599, Gay, Popworth, Agender, 2018-05-05, gpopworthgj@wikipedia.org, Kazakhstan).
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:609: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1603, Maurizia, Pritty, Agender, 2018-01-12, mprittygn@ucsd.edu, China).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:623: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1617, Luca, Reddell, Bigender, 2018-11-22, lreddellh1@typepad.com, Luxembourg).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:652: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1646, Laureen, Edwinson, Agender, 2018-08-13, ledwinsonhu@senate.gov, Indonesia).
psql:/Users/Acer_Nitro/Downloads/person.sql:653: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1647, Gregory, Nappin, Genderfluid, 2018-02-03, gnappinhv@nytimes.com, China).
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:656: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1650, Harv, Valti, Bigender, 2018-06-14, hvaltihy@wordpress.com, Cuba).
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:659: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1653, Terese, Cozzi, Agender, 2018-06-21, tcozzii1@deliciousdays.com, Russia).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:672: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1666, Bastian, Slaten, Agender, 2018-05-29, bslatenie@ustream.tv, Vietnam).
psql:/Users/Acer_Nitro/Downloads/person.sql:673: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1667, Jannel, Patington, Agender, 2018-10-30, jpatingtonif@dion.ne.jp, Serbia).
psql:/Users/Acer_Nitro/Downloads/person.sql:674: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1668, Sheree, Slite, Agender, 2018-11-17, ssliteig@virginia.edu, Cameroon).
psql:/Users/Acer_Nitro/Downloads/person.sql:675: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1669, Rudolph, Sherme, Polygender, 2018-01-13, rshermeih@msn.com, Bosnia and Herzegovina).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:684: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1678, Ezequiel, Mounch, Genderqueer, 2018-08-24, emounchiq@mozilla.org, Sweden).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:691: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1685, Reece, Endersby, Genderfluid, 2018-01-09, rendersbyix@cam.ac.uk, Indonesia).
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:694: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1688, Mandel, Bonhill, Bigender, 2018-11-23, mbonhillj0@oaic.gov.au, Thailand).
psql:/Users/Acer_Nitro/Downloads/person.sql:695: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1689, Paxon, Pauer, Bigender, 2018-10-04, ppauerj1@washington.edu, Laos).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:722: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1716, Wini, Gowenlock, Genderfluid, 2018-05-09, wgowenlockjs@goo.ne.jp, France).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:740: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1734, Marten, Lis, Bigender, 2018-10-21, mliska@census.gov, Philippines).
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:742: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1736, Orazio, Blyde, Bigender, 2018-05-12, oblydekc@scribd.com, Thailand).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:749: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1743, Loria, McTrustrie, Genderfluid, 2017-12-12, lmctrustriekj@reference.com, Russia).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:755: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1749, Amalea, Harome, Genderfluid, 2018-06-25, aharomekp@uiuc.edu, Poland).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:760: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1754, Mamie, Pinching, Non-binary, 2018-09-11, mpinchingku@twitter.com, Russia).
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:764: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1758, Fina, Danilchik, Polygender, 2018-09-21, fdanilchikky@marketwatch.com, China).
psql:/Users/Acer_Nitro/Downloads/person.sql:765: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1759, Barbra, Pardie, Agender, 2018-11-19, bpardiekz@infoseek.co.jp, Germany).
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:768: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1762, Anny, Zemler, Genderqueer, 2018-07-25, azemlerl2@soundcloud.com, France).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:776: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1770, Margarethe, Jonas, Genderfluid, 2017-12-05, mjonasla@quantcast.com, China).
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:778: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1772, Gwenny, Pennell, Genderfluid, 2018-05-22, gpennelllc@yahoo.com, Taiwan).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:783: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1777, Nathanil, Sears, Genderfluid, 2018-10-26, nsearslh@java.com, Sweden).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:790: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1784, Meier, Adenot, Genderqueer, 2018-04-09, madenotlo@paginegialle.it, China).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:802: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1796, Ryley, Bullent, Genderfluid, 2018-09-08, rbullentm0@google.cn, Philippines).
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:806: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1800, Ambros, Flook, Polygender, 2018-01-28, aflookm4@arstechnica.com, Indonesia).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:818: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1812, Broderic, Scraggs, Genderfluid, 2018-02-17, bscraggsmg@smh.com.au, United States).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:826: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1820, Jinny, Stollwerk, Bigender, 2018-09-07, jstollwerkmo@networksolutions.com, Philippines).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:841: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1835, Agathe, Meni, Non-binary, 2018-07-16, amenin3@amazon.com, Nigeria).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:849: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1843, Zeb, Pardi, Agender, 2018-08-13, zpardinb@youtube.com, China).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:866: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1860, Trenton, Andrey, Bigender, 2018-04-13, tandreyns@trellian.com, Pakistan).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:881: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1875, L;urette, Impy, Genderfluid, 2018-05-05, limpyo7@usa.gov, China).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:891: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1885, Onofredo, Froment, Genderqueer, 2018-11-19, ofromentoh@artisteer.com, Samoa).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:897: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1891, Jamaal, Pitford, Non-binary, 2018-02-14, jpitfordon@github.io, Indonesia).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:915: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1909, Charmion, Abercrombie, Polygender, 2018-02-04, cabercrombiep5@mysql.com, China).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:933: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1927, Waverly, Braidley, Agender, 2018-09-09, wbraidleypn@shutterfly.com, China).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:938: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1932, Gerick, Langstone, Agender, 2018-11-11, glangstoneps@answers.com, Egypt).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:943: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1937, Fran, Bruford, Agender, 2018-01-14, fbrufordpx@mail.ru, China).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:948: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1942, Eli, Langworthy, Non-binary, 2017-12-16, elangworthyq2@arstechnica.com, Micronesia).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:953: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1947, Griffith, McWhorter, Bigender, 2018-11-12, gmcwhorterq7@sourceforge.net, Oman).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:990: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (1984, Ede, Domm, Genderqueer, 2018-02-25, edommr8@apache.org, South Korea).
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
psql:/Users/Acer_Nitro/Downloads/person.sql:1007: ERROR:  new row for relation "person" violates check constraint "gender_constraint"
DETAIL:  Failing row contains (2001, Vyky, Painswick, Genderfluid, 2018-01-24, vpainswickrp@webeden.co.uk, Poland).
INSERT 0 1
INSERT 0 1
test=# SELECT * FROM person;
  id  |  first_name   |   last_name    | gender | date_of_birth |                email                 |          country_of_birth
------+---------------+----------------+--------+---------------+--------------------------------------+------------------------------------
 1004 | Chic          | Turpey         | Male   | 2018-05-15    | cturpey0@ask.com                     | Indonesia
 1005 | Archer        | Swatheridge    | Male   | 2018-07-11    | aswatheridge1@elpais.com             | China
 1006 | Amble         | Elbourne       | Male   | 2018-05-15    | aelbourne2@prlog.org                 | Japan
 1007 | Nance         | Housaman       | Female | 2017-12-31    | nhousaman3@netlog.com                | Kyrgyzstan
 1010 | Keith         | Kensitt        | Male   | 2018-02-12    | kkensitt6@imageshack.us              | Zimbabwe
 1011 | Jozef         | Bariball       | Male   | 2017-12-05    | jbariball7@free.fr                   | United States
 1013 | Mavis         | Rawlings       | Female | 2018-01-31    | mrawlings9@imdb.com                  | Poland
 1014 | Jolie         | Quilter        | Female | 2018-10-25    | jquiltera@nps.gov                    | Ecuador
 1015 | Maryann       | Gensavage      | Female | 2018-11-05    | mgensavageb@homestead.com            | Guinea-Bissau
 1016 | Odo           | Chilver        | Male   | 2018-08-19    | ochilverc@ca.gov                     | Indonesia
 1017 | Charlton      | Brolechan      | Male   | 2018-05-18    | cbrolechand@psu.edu                  | Pakistan
 1020 | Anthiathia    | Letham         | Female | 2018-03-31    | alethamg@ezinearticles.com           | Japan
 1021 | Mahmoud       | MacKimm        | Male   | 2018-04-09    | mmackimmh@omniture.com               | Vietnam
 1023 | Dietrich      | Siehard        | Male   | 2018-04-16    | dsiehardj@miitbeian.gov.cn           | China
 1024 | Bernard       | Millward       | Male   | 2018-07-05    | bmillwardk@latimes.com               | Indonesia
 1025 | Pablo         | Marde          | Male   | 2018-03-23    | pmardel@youtu.be                     | Morocco
 1026 | Yovonnda      | Joney          | Female | 2018-03-30    | yjoneym@paypal.com                   | Laos
 1027 | Denice        | Stallon        | Female | 2018-06-30    | dstallonn@seattletimes.com           | Chile
 1028 | Nicola        | Terzza         | Male   | 2018-07-24    | nterzzao@blinklist.com               | Indonesia
 1029 | Maitilde      | Millhill       | Female | 2018-09-26    | mmillhillp@mail.ru                   | Portugal
 1030 | Bella         | Andryunin      | Female | 2018-01-21    | bandryuninq@edublogs.org             | Indonesia
 1031 | Gil           | Finley         | Male   | 2018-10-13    | gfinleyr@cdc.gov                     | Canada
 1033 | Pamela        | Hubach         | Female | 2018-03-31    | phubacht@sphinn.com                  | France
 1034 | Giuditta      | Klewi          | Female | 2018-04-13    | gklewiu@mayoclinic.com               | Indonesia
 1036 | Lyda          | Himpson        | Female | 2018-10-30    | lhimpsonw@yolasite.com               | Italy

test=# DELETE FROM person WHERE id = 1011;
DELETE 1
test=# DELETE FROM person WHERE gender = 'Female' AND country_of_birth = 'Indonesia';
DELETE 36
test=# 
test=# DELETE FROM person WHERE gender = 'Male';
DELETE 437

37. How to Update Records        (on prompt)

test=# UPDATE person SET email = 'garfield@gmail.com'WHERE id = 1036;
UPDATE 1
test=# SELECT * FROM person WHERE id = 1036;
  id  | first_name | last_name | gender | date_of_birth |       email        | country_of_birth
------+------------+-----------+--------+---------------+--------------------+------------------
 1036 | Lyda       | Himpson   | Female | 2018-10-30    | garfield@gmail.com | Italy
(1 row)

test=# UPDATE person SET first_name = 'Lydia', last_name = 'Himpsons', email = 'lydia.himpsons@gmail.com' WHERE id = 1036;
UPDATE 1

test=# SELECT * FROM person WHERE id = 1036;
  id  | first_name | last_name | gender | date_of_birth |          email           | country_of_birth
------+------------+-----------+--------+---------------+--------------------------+------------------
 1036 | Lydia      | Himpsons  | Female | 2018-10-30    | lydia.himpsons@gmail.com | Italy
(1 row)

38. On Conflict Do Nothing                (on prompt)

test=# SELECT * FROM person WHERE id = '1090';
  id  | first_name | last_name | gender | date_of_birth |          email           | country_of_birth
------+------------+-----------+--------+---------------+--------------------------+------------------
 1090 | Mathilde   | Crackett  | Female | 2018-10-19    | mcrackett2e@trellian.com | France
(1 row)

test=# INSERT INTO person
test-# (id, first_name, last_name, gender, date_of_birth, email, country_of_birth)
test-# VALUES
test-# (1091, 'Mathilde', 'Crackett', 'Female', '2018-10-19', 'mcrackett3e@trellian.com', 'France')
test-# ON CONFLICT (id) DO NOTHING;
INSERT 0 0

test=# \d person
                                         Table "public.person"
      Column      |          Type          | Collation | Nullable |              Default
------------------+------------------------+-----------+----------+------------------------------------
 id               | bigint                 |           | not null | nextval('person_id_seq'::regclass)
 first_name       | character varying(50)  |           | not null |
 last_name        | character varying(50)  |           | not null |
 gender           | character varying(20)  |           | not null |
 date_of_birth    | date                   |           | not null |
 email            | character varying(150) |           |          |
 country_of_birth | character varying(255) |           |          |
Indexes:
    "person_pkey" PRIMARY KEY, btree (id)
    "person_email_key" UNIQUE CONSTRAINT, btree (email)
Check constraints:
    "gender_constraint" CHECK (gender::text = ANY (ARRAY['Female'::character varying, 'Male'::character varying]::text[]))

test=# INSERT INTO person
test-# (id, first_name, last_name, gender, date_of_birth, email, country_of_birth)
test-# VALUES
test-# (1091, 'Mathilde', 'Crackett', 'Female', '2018-10-19', 'mcrackett3e@trellian.com', 'France')
test-# ON CONFLICT (email) DO NOTHING;
INSERT 0 0

39. Upsert

test=# SELECT * FROM person WHERE id = 1020;
  id  | first_name | last_name | gender | date_of_birth |           email            | country_of_birth
------+------------+-----------+--------+---------------+----------------------------+------------------
 1020 | Anthiathia | Letham    | Female | 2018-03-31    | alethamg@ezinearticles.com | Japan
(1 row)


test=# INSERT INTO person (id, first_name, last_name, gender, date_of_birth, email, country_of_birth) VALUES (1020, 'Anthiathia', 'Letham', 'Female', '2018-03-31', 'alethamg@ezinearticles.com', 'Japan')
test-# ON CONFLICT (id) DO NOTHING;
INSERT 0 0
test=# SELECT * FROM person WHERE id = 1020;
  id  | first_name | last_name | gender | date_of_birth |           email            | country_of_birth
------+------------+-----------+--------+---------------+----------------------------+------------------
 1020 | Anthiathia | Letham    | Female | 2018-03-31    | alethamg@ezinearticles.com | Japan
(1 row)

test=# INSERT INTO person (id, first_name, last_name, gender, date_of_birth, email, country_of_birth) VALUES (1020, 'Anthiathia', 'Letham', 'Female', '2018-03-31', 'alethamg@ezinearticles.com', 'Japan')
test-#  ON CONFLICT (id) DO UPDATE SET email = EXCLUDED.email,
test-# last_name = EXCLUDED.last_name, first_name = EXCLUDED.first_name;
INSERT 0 1

test=# INSERT INTO person (id, first_name, last_name, gender, date_of_birth, email, country_of_birth) VALUES (1020, 'Anastasia', 'Lethal', 'Female', '2018-03-31', 'alethamg@ezinearticles.com', 'Japan')
test-#  ON CONFLICT (id) DO UPDATE SET email = EXCLUDED.email,
test-#  last_name = EXCLUDED.last_name, first_name = EXCLUDED.first_name;
INSERT 0 1

test=# SELECT * FROM person WHERE id = 1020;
  id  | first_name | last_name | gender | date_of_birth |           email            | country_of_birth
------+------------+-----------+--------+---------------+----------------------------+------------------
 1020 | Anastasia  | Lethal    | Female | 2018-03-31    | alethamg@ezinearticles.com | Japan
(1 row)


40. What Is A Relationship/Foreign Keys 



41. Adding Relationship Between Tables  (on prompt)

\i '/Users/Acer_Nitro/Downloads/PERSON - CAR.sql'

INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
INSERT 0 1
test=# SELECT * FROM car;
  id  |     make      |          model          |   price
------+---------------+-------------------------+-----------
    1 | Volkswagen    | Eurovan                 | $60144.40
    2 | Mitsubishi    | Pajero                  | $34532.75
    3 | Nissan        | Quest                   | $17026.94
    4 | Aston Martin  | DBS                     | $94046.89
    5 | Porsche       | 944                     | $57044.49
    6 | Ford          | Flex                    | $74213.37
    7 | Ford          | Mustang                 | $58104.02
    8 | Buick         | Riviera                 | $64766.46
    9 | Saturn        | Aura                    | $15710.04
   10 | Mazda         | B-Series                | $59021.29
   11 | Holden        | VS Commodore            | $55955.82
   12 | Audi          | V8                      | $11433.88
   13 | BMW           | M5                      | $53190.99
   14 | Buick         | Rendezvous              | $80080.75
   15 | GMC           | Sierra 3500             | $37042.01
   16 | Nissan        | JUKE                    | $43475.15
   17 | Volkswagen    | Golf                    | $84786.46
   18 | GMC           | Sierra 1500             | $82297.21
   19 | Mercedes-Benz | M-Class                 | $66371.41
   20 | BMW           | M5                      | $17516.62
   21 | Lotus         | Elise                   | $25654.98
   22 | Chevrolet     | Aveo                    | $23936.50
   23 | Toyota        | MR2                     | $76095.54
   24 | Spyker        | C8 Spyder               | $90542.29
   25 | Lincoln       | Continental             | $36465.90
   26 | Alfa Romeo    | Spider                  | $45473.46
   27 | Ford          | Taurus                  | $13294.03


test=# ALTER TABLE person
test-# ADD COLUMN car_id BIGINT;
ALTER TABLE
test=# SELECT * FROM person;
  id  |  first_name   |   last_name    | gender | date_of_birth |                email                 |          country_of_birth          | car_id
------+---------------+----------------+--------+---------------+--------------------------------------+------------------------------------+--------
 1036 | Lydia         | Himpsons       | Female | 2018-10-30    | lydia.himpsons@gmail.com             | Italy                              |
 1007 | Nance         | Housaman       | Female | 2017-12-31    | nhousaman3@netlog.com                | Kyrgyzstan                         |
 1013 | Mavis         | Rawlings       | Female | 2018-01-31    | mrawlings9@imdb.com                  | Poland                             |
 1014 | Jolie         | Quilter        | Female | 2018-10-25    | jquiltera@nps.gov                    | Ecuador                            |
 1015 | Maryann       | Gensavage      | Female | 2018-11-05    | mgensavageb@homestead.com            | Guinea-Bissau                      |
 2506 | Richart       | Bakster        | Male   | 2017-12-26    | rbaksterdy@amazon.co.jp              | Canada                             |
 1020 | Anastasia     | Lethal         | Female | 2018-03-31    | alethamg@ezinearticles.com           | Japan                              |
 2469 | Kleon         | Cappel         | Male   | 2018-01-27    | kcappelcx@narod.ru                   | Sudan                              |
 1026 | Yovonnda      | Joney          | Female | 2018-03-30    | yjoneym@paypal.com                   | Laos                               |
 1027 | Denice        | Stallon        | Female | 2018-06-30    | dstallonn@seattletimes.com           | Chile                              |
 1029 | Maitilde      | Millhill       | Female | 2018-09-26    | mmillhillp@mail.ru                   | Portugal                           |
 2473 | Arliene       | Mathew         | Female | 2018-10-29    | amathewd1@walmart.com                | Indonesia                          |
 2474 | Angelita      | Andrichak      | Female | 2018-07-30    | aandrichakd2@cisco.com               | Indonesia      -- More  --

42. Updating Foreign Keys Column         

test=# UPDATE person SET car_id = 1007 WHERE id = 1036;
UPDATE 1
test=# SELECT * FROM car;
  id  |     make      |          model          |   price
------+---------------+-------------------------+-----------
    1 | Volkswagen    | Eurovan                 | $60144.40
    2 | Mitsubishi    | Pajero                  | $34532.75
    3 | Nissan        | Quest                   | $17026.94
    4 | Aston Martin  | DBS                     | $94046.89
    5 | Porsche       | 944                     | $57044.49
    6 | Ford          | Flex                    | $74213.37
    7 | Ford          | Mustang                 | $58104.02
    8 | Buick         | Riviera                 | $64766.46
    9 | Saturn        | Aura                    | $15710.04
   10 | Mazda         | B-Series                | $59021.29
   11 | Holden        | VS Commodore            | $55955.82
   12 | Audi          | V8                      | $11433.88
   13 | BMW           | M5                      | $53190.99
   14 | Buick         | Rendezvous              | $80080.75
   15 | GMC           | Sierra 3500             | $37042.01
   16 | Nissan        | JUKE                    | $43475.15
   17 | Volkswagen    | Golf                    | $84786.46
   18 | GMC           | Sierra 1500             | $82297.21
   19 | Mercedes-Benz | M-Class                 | $66371.41
   20 | BMW           | M5                      | $17516.62
   21 | Lotus         | Elise                   | $25654.98
   22 | Chevrolet     | Aveo                    | $23936.50
   23 | Toyota        | MR2                     | $76095.54
   24 | Spyker        | C8 Spyder               | $90542.29
   25 | Lincoln       | Continental             | $36465.90
   26 | Alfa Romeo    | Spider                  | $45473.46
   27 | Ford          | Taurus                  | $13294.03
   28 | Pontiac       | Montana                 | $18524.84
   29 | Lincoln       | Continental             | $29829.14
   30 | Jeep          | Cherokee                | $88754.96
   31 | Toyota        | Avalon                  | $53385.11
   32 | Volkswagen    | Passat                  | $46482.76
   33 | Subaru        | Legacy                  | $59201.78
   34 | Honda         | Civic                   | $85008.96
   35 | Lexus         | GX                      | $90944.35
   36 | Toyota        | Tundra                  | $36717.28
   37 | MINI          | Cooper Clubman          | $37423.14
   38 | Subaru        | Tribeca                 | $61301.81
   39 | Mercedes-Benz | C-Class                 | $59543.13
   40 | Land Rover    | Range Rover             | $41339.88
   41 | Mercedes-Benz | CLS-Class               | $59800.10
   42 | MINI          | Countryman              | $13796.73
   43 | Ford          | Bronco                  | $77021.75
   44 | Mazda         | MX-5                    | $53432.10
   45 | Oldsmobile    | Silhouette              | $54421.51
   46 | Isuzu         | Oasis                   | $44266.19
   47 | Suzuki        | Reno                    | $51111.89
   48 | Chevrolet     | Suburban 2500           | $21717.32
   49 | Mazda         | Navajo                  | $10439.38
   50 | Toyota        | Corolla                 | $24649.99
   51 | Lotus         | Exige                   | $55637.91
   52 | Jaguar        | XJ Series               | $71601.94
   53 | Hyundai       | Accent                  | $18019.89
   54 | Lexus         | LS                      | $57040.69
   55 | Mazda         | RX-8                    | $82460.68
   56 | Subaru        | Tribeca                 | $23232.78
   57 | Toyota        | Celica                  | $32350.85
   58 | Suzuki        | Swift                   | $12664.52
   59 | Mitsubishi    | Tredia                  | $55777.19
   60 | Buick         | Electra                 | $63204.34
   61 | GMC           | Yukon XL 2500           | $14895.87
   62 | Saab          | 9000                    | $82437.16
   63 | Volvo         | 850                     | $45819.10
   64 | Chevrolet     | Suburban 1500           | $86441.93
   65 | Pontiac       | Vibe                    | $36427.64
   66 | Chevrolet     | Camaro                  | $43229.41
   67 | Toyota        | Sequoia                 | $56979.65
   68 | Lexus         | LX                      | $79546.22
   69 | Chevrolet     | Silverado 2500          | $88927.93
   70 | Hyundai       | Veracruz                | $25935.32
   71 | Dodge         | Caravan                 | $30974.62

 test=# SELECT * FROM person;
 id  |  first_name   |   last_name    | gender | date_of_birth |                email                 |          country_of_birth          | car_id
------+---------------+----------------+--------+---------------+--------------------------------------+------------------------------------+--------
 1036 | Lydia         | Himpsons       | Female | 2018-10-30    | lydia.himpsons@gmail.com             | Italy                              |   1007
 1007 | Nance         | Housaman       | Female | 2017-12-31    | nhousaman3@netlog.com                | Kyrgyzstan                         |
 1013 | Mavis         | Rawlings       | Female | 2018-01-31    | mrawlings9@imdb.com                  | Poland                             |
 1014 | Jolie         | Quilter        | Female | 2018-10-25    | jquiltera@nps.gov                    | Ecuador                            |
 1015 | Maryann       | Gensavage      | Female | 2018-11-05    | mgensavageb@homestead.com            | Guinea-Bissau                      |
 2506 | Richart       | Bakster        | Male   | 2017-12-26    | rbaksterdy@amazon.co.jp              | Canada                             |
 1020 | Anastasia     | Lethal         | Female | 2018-03-31    | alethamg@ezinearticles.com           | Japan                              |
 2469 | Kleon         | Cappel         | Male   | 2018-01-27    | kcappelcx@narod.ru                   | Sudan                              |
 1026 | Yovonnda      | Joney          | Female | 2018-03-30    | yjoneym@paypal.com                   | Laos                               |
 1027 | Denice        | Stallon        | Female | 2018-06-30    | dstallonn@seattletimes.com           | Chile                              |
 1029 | Maitilde      | Millhill       | Female | 2018-09-26    | mmillhillp@mail.ru                   | Portugal                           |
 2473 | Arliene       | Mathew         | Female | 2018-10-29    | amathewd1@walmart.com                | Indonesia                          |
 2474 | Angelita      | Andrichak      | Female | 2018-07-30    | aandrichakd2@cisco.com               | Indonesia      -- More  --


test=#  UPDATE person SET car_id = 1036 WHERE id = 1007;
UPDATE 1
test=# SELECT * FROM person;
  id  |  first_name   |   last_name    | gender | date_of_birth |                email                 |          country_of_birth          | car_id
------+---------------+----------------+--------+---------------+--------------------------------------+------------------------------------+--------
 1036 | Lydia         | Himpsons       | Female | 2018-10-30    | lydia.himpsons@gmail.com             | Italy                              |   1007
 1007 | Nance         | Housaman       | Female | 2017-12-31    | nhousaman3@netlog.com                | Kyrgyzstan                         |   1036
 1013 | Mavis         | Rawlings       | Female | 2018-01-31    | mrawlings9@imdb.com                  | Poland                             |
 1014 | Jolie         | Quilter        | Female | 2018-10-25    | jquiltera@nps.gov                    | Ecuador                            |
 1015 | Maryann       | Gensavage      | Female | 2018-11-05    | mgensavageb@homestead.com            | Guinea-Bissau                      |
 2506 | Richart       | Bakster        | Male   | 2017-12-26    | rbaksterdy@amazon.co.jp              | Canada                             |
 1020 | Anastasia     | Lethal         | Female | 2018-03-31    | alethamg@ezinearticles.com           | Japan                              |
 2469 | Kleon         | Cappel         | Male   | 2018-01-27    | kcappelcx@narod.ru                   | Sudan                              |
 1026 | Yovonnda      | Joney          | Female | 2018-03-30    | yjoneym@paypal.com                   | Laos                               |
 1027 | Denice        | Stallon        | Female | 2018-06-30    | dstallonn@seattletimes.com           | Chile                              |
 1029 | Maitilde      | Millhill       | Female | 2018-09-26    | mmillhillp@mail.ru                   | Portugal                           |
 2473 | Arliene       | Mathew         | Female | 2018-10-29    | amathewd1@walmart.com                | Indonesia                          |
 2474 | Angelita      | Andrichak      | Female | 2018-07-30    | aandrichakd2@cisco.com               | Indonesia      -- More  --

43. Inner Joins

test=# SELECT * FROM person
test-# JOIN car ON person.car_id = car.id;
  id  | first_name | last_name | gender | date_of_birth |          email           | country_of_birth | car_id | id |    make    |  model  |   price
------+------------+-----------+--------+---------------+--------------------------+------------------+--------+----+------------+---------+-----------
 1036 | Lydia      | Himpsons  | Female | 2018-10-30    | lydia.himpsons@gmail.com | Italy            |      1 |  1 | Volkswagen | Eurovan | $60144.40
 1007 | Nance      | Housaman  | Female | 2017-12-31    | nhousaman3@netlog.com    | Kyrgyzstan       |      1 |  1 | Volkswagen | Eurovan | $60144.40

44. Left Joins

test=# SELECT * FROM person
test-# LEFT JOIN car ON car.id = person.car_id;
  id  |  first_name   |   last_name    | gender | date_of_birth |                email                 |          country_of_birth          | car_id | id |    make    |  model  |   price
------+---------------+----------------+--------+---------------+--------------------------------------+------------------------------------+--------+----+------------+---------+-----------
 1013 | Mavis         | Rawlings       | Female | 2018-01-31    | mrawlings9@imdb.com                  | Poland                             |        |    |            |         |
 1014 | Jolie         | Quilter        | Female | 2018-10-25    | jquiltera@nps.gov                    | Ecuador                            |        |    |            |         |
 1015 | Maryann       | Gensavage      | Female | 2018-11-05    | mgensavageb@homestead.com            | Guinea-Bissau                      |        |    |            |         |
 1036 | Lydia         | Himpsons       | Female | 2018-10-30    | lydia.himpsons@gmail.com             | Italy                              |      1 |  1 | Volkswagen | Eurovan | $60144.40
 1036 | Lydia         | Himpsons       | Female | 2018-10-30    | lydia.himpsons@gmail.com             | Italy                              |      1 |  1 | Volkswagen | Eurovan | $60144.40
 2506 | Richart       | Bakster        | Male   | 2017-12-26    | rbaksterdy@amazon.co.jp              | Canada                             |        |    |            |         |
 1020 | Anastasia     | Lethal         | Female | 2018-03-31    | alethamg@ezinearticles.com           | Japan                              |        |    |            |         |
 2469 | Kleon         | Cappel         | Male   | 2018-01-27    | kcappelcx@narod.ru                   | Sudan                              |        |    |            |         |
 1007 | Nance         | Housaman       | Female | 2017-12-31    | nhousaman3@netlog.com                | Kyrgyzstan                         |      1 |  1 | Volkswagen | Eurovan | $60144.40
 1007 | Nance         | Housaman       | Female | 2017-12-31    | nhousaman3@netlog.com                | Kyrgyzstan                         |      1 |  1 | Volkswagen | Eurovan | $60144.40
 1026 | Yovonnda      | Joney          | Female | 2018-03-30    | yjoneym@paypal.com                   | Laos                               |        |    |            |         |
 1027 | Denice        | Stallon        | Female | 2018-06-30    | dstallonn@seattletimes.com           | Chile                              |        |    |            |         |
 1029 | Maitilde      | Millhill       | Female | 2018-09-26    | mmillhillp@mail.ru                   | Portugal                           |        |    |            |         |
 2473 | Arliene       | Mathew         | Female | 2018-10-29    | amathewd1@walmart.com                | Indonesia                          |        |    |            |         |
 2474 | Angelita      | Andrichak      | Female | 2018-07-30    | aandrichakd2@cisco.com               | Indonesia                          |        |    |            |         |
 1033 | Pamela        | Hubach         | Female | 2018-03-31    | phubacht@sphinn.com                  | France                             |        |    |            |         |
 2475 | Barnard       | Do Rosario     | Male   | 2018-11-12    | bdorosariod3@webmd.com               | Macedonia                          |        |    |            |         |
 1038 | Gussi         | Elgee          | Female | 2017-12-08    | gelgeey@irs.gov                      | Brazil                             |        |    |            |         |
 2476 | Gill          | Petrov         | Male   | 2018-06-04    | gpetrovd4@freewebs.com               | Poland                             |        |    |            |         |
 2477 | Aimil         | McRamsey       | Female | 2018-07-21    | amcramseyd5@weebly.com               | Indonesia                          |        |    |            |         |
 1041 | Florrie       | Orwell         | Female | 2018-02-16    | forwell11@clickbank.net              | Uzbekistan                         |        |    |            |         |



45. Deleting Records With Foreign Keys           (on prompt)

test=# insert into CAR (id, make, model, price) values (13, 'Mazda', 'RX-8', '51272.48');
INSERT 0 1

test=# insert into person (id, first_name, last_name, gender, email, date_of_birth, country_of_birth) values (9000, 'John', 'Smith', 'Male', null, '1921-04-03', 'Finland');
INSERT 0 1
test=# SELECT * FROM person WHERE id = 9000;
  id  | first_name | last_name | gender | date_of_birth | email | country_of_birth | car_id
------+------------+-----------+--------+---------------+-------+------------------+--------
 9000 | John       | Smith     | Male   | 1921-04-03    |       | Finland          |
(1 row)


test=# SELECT * FROM car WHERE id = 13;
 id | make  | model |   price
----+-------+-------+-----------
 13 | BMW   | M5    | $53190.99
 13 | BMW   | M5    | $53190.99
 13 | Mazda | RX-8  | 51272.48
(3 rows)

test=# DELETE FROM person WHERE id = 9000;
DELETE 1
test=# SELECT * FROM person WHERE id = 9000;
 id | first_name | last_name | gender | date_of_birth | email | country_of_birth | car_id
----+------------+-----------+--------+---------------+-------+------------------+--------
(0 rows)

test=# SELECT * FROM car WHERE id = 13;
 id | make | model | price
----+------+-------+-------
(0 rows)

46. Exporting Query Results to CSV           (on prompt)

test=# SELECT * FROM person
test-# LEFT JOIN car on car.id = person.car_id;
  id  |  first_name   |   last_name    | gender | date_of_birth |                email                 |          country_of_birth          | car_id | id |    make    |  model  |   price
------+---------------+----------------+--------+---------------+--------------------------------------+------------------------------------+--------+----+------------+---------+-----------
 1013 | Mavis         | Rawlings       | Female | 2018-01-31    | mrawlings9@imdb.com                  | Poland                             |        |    |            |         |
 1014 | Jolie         | Quilter        | Female | 2018-10-25    | jquiltera@nps.gov                    | Ecuador                            |        |    |            |         |
 1015 | Maryann       | Gensavage      | Female | 2018-11-05    | mgensavageb@homestead.com            | Guinea-Bissau                      |        |    |            |         |
 1036 | Lydia         | Himpsons       | Female | 2018-10-30    | lydia.himpsons@gmail.com             | Italy                              |      1 |  1 | Volkswagen | Eurovan | $60144.40
 1036 | Lydia         | Himpsons       | Female | 2018-10-30    | lydia.himpsons@gmail.com             | Italy                              |      1 |  1 | Volkswagen | Eurovan | $60144.40
 2506 | Richart       | Bakster        | Male   | 2017-12-26    | rbaksterdy@amazon.co.jp              | Canada                             |        |    |            |         |
 1020 | Anastasia     | Lethal         | Female | 2018-03-31    | alethamg@ezinearticles.com           | Japan                              |        |    |            |         |
 2469 | Kleon         | Cappel         | Male   | 2018-01-27    | kcappelcx@narod.ru                   | Sudan                              |        |    |            |         |
 1007 | Nance         | Housaman       | Female | 2017-12-31    | nhousaman3@netlog.com                | Kyrgyzstan                         |      1 |  1 | Volkswagen | Eurovan | $60144.40
 1007 | Nance         | Housaman       | Female | 2017-12-31    | nhousaman3@netlog.com                | Kyrgyzstan                         |      1 |  1 | Volkswagen | Eurovan | $60144.40
 1026 | Yovonnda      | Joney          | Female | 2018-03-30    | yjoneym@paypal.com                   | Laos                               |        |    |            |         |
 1027 | Denice        | Stallon        | Female | 2018-06-30    | dstallonn@seattletimes.com           | Chile                              |        |    |            |         |
 1029 | Maitilde      | Millhill       | Female | 2018-09-26    | mmillhillp@mail.ru                   | Portugal                           |        |    |            |         |
 2473 | Arliene       | Mathew         | Female | 2018-10-29    | amathewd1@walmart.com                | Indonesia                          |        |    |            |         |
 2474 | Angelita      | Andrichak      | Female | 2018-07-30    | aandrichakd2@cisco.com               | Indonesia                          |        |    |            |         |
 1033 | Pamela        | Hubach         | Female | 2018-03-31    | phubacht@sphinn.com                  | France                             |        |    |            |         |
 2475 | Barnard       | Do Rosario     | Male   | 2018-11-12    | bdorosariod3@webmd.com               | Macedonia                          |        |    |            |         |
 1038 | Gussi         | Elgee          | Female | 2017-12-08    | gelgeey@irs.gov                      | Brazil                             |        |    |            |         |
 2476 | Gill          | Petrov         | Male   | 2018-06-04    | gpetrovd4@freewebs.com               | Poland                             |        |    |            |         |
 2477 | Aimil         | McRamsey       | Female | 2018-07-21    | amcramseyd5@weebly.com               | Indonesia                          |        |    |            |         |
 1041 | Florrie       | Orwell         | Female | 2018-02-16    | forwell11@clickbank.net              | Uzbekistan                         |  -- More  --

test=# \copy (SELECT * FROM person LEFT JOIN car ON car.id = person.car_id) TO '/Users/Acer_Nitro/Downloads/results.csv' DELIMITER ',' CSV HEADER;
COPY 894

47. Serial & Sequences            (on prompt)

test=# \d person
                                         Table "public.person"
      Column      |          Type          | Collation | Nullable |              Default
------------------+------------------------+-----------+----------+------------------------------------
 id               | bigint                 |           | not null | nextval('person_id_seq'::regclass)
 first_name       | character varying(50)  |           | not null |
 last_name        | character varying(50)  |           | not null |
 gender           | character varying(20)  |           | not null |
 date_of_birth    | date                   |           | not null |
 email            | character varying(150) |           |          |
 country_of_birth | character varying(255) |           |          |
 car_id           | bigint                 |           |          |
Indexes:
    "person_pkey" PRIMARY KEY, btree (id)
    "person_email_key" UNIQUE CONSTRAINT, btree (email)
Check constraints:
    "gender_constraint" CHECK (gender::text = ANY (ARRAY['Female'::character varying, 'Male'::character varying]::text[]))

test=# SELECT * FROM person_id_seq;
 last_value | log_cnt | is_called
------------+---------+-----------
       3003 |      23 | t
(1 row)

test=# SELECT nextval('person_id_seq'::regclass);
 nextval
---------
    3004
(1 row)

test=# SELECT nextval('person_id_seq'::regclass);
 nextval
---------
    3005
(1 row)


test=# SELECT nextval('person_id_seq'::regclass);
 nextval
---------
    3006
(1 row)


test=# SELECT nextval('person_id_seq'::regclass);
 nextval
---------
    3007
(1 row)


test=# SELECT nextval('person_id_seq'::regclass);
 nextval
---------
    3008
(1 row)


test=# SELECT * FROM person_id_seq;
 last_value | log_cnt | is_called
------------+---------+-----------
       3008 |      29 | t
(1 row)

test=# insert into person (first_name, last_name, gender, email, date_of_birth, country_of_birth) values ('John', 'Matuschek', 'Male', 'john@feedburner.com', '1965-02-28', 'England');
INSERT 0 1
test=# ALTER SEQUENCE person_id_seq RESTART WITH 10;
ALTER SEQUENCE
test=# SELECT * FROM person_id_seq;
 last_value | log_cnt | is_called
------------+---------+-----------
         10 |       0 | f
(1 row)

test=# ALTER SEQUENCE person_id_seq RESTART WITH 9;
ALTER SEQUENCE
test=# SELECT * FROM person_id_seq;
 last_value | log_cnt | is_called
------------+---------+-----------
          9 |       0 | f
(1 row)


test=# SELECT nextval('person_id_seq'::regclass);
 nextval
---------
       9
(1 row)


test=# SELECT nextval('person_id_seq'::regclass);
 nextval
---------
      10
(1 row)


test=# SELECT nextval('person_id_seq'::regclass);
 nextval
---------
      11
(1 row)


test=# SELECT nextval('person_id_seq'::regclass);
 nextval
---------
      12
(1 row)


test=# SELECT nextval('person_id_seq'::regclass);
 nextval
---------
      13
(1 row)


test=# SELECT nextval('person_id_seq'::regclass);
 nextval
---------
      14
(1 row)


test=# SELECT nextval('person_id_seq'::regclass);
 nextval
---------
      15
(1 row)

48. Extensions         (on prompt)

test=# SELECT * FROM pg_available_extensions;
        name        | default_version | installed_version |                                comment
--------------------+-----------------+-------------------+------------------------------------------------------------------------
 amcheck            | 1.5             |                   | functions for verifying relation integrity
 autoinc            | 1.0             |                   | functions for autoincrementing fields
 bloom              | 1.0             |                   | bloom access method - signature file based index
 bool_plperl        | 1.0             |                   | transform between bool and plperl
 bool_plperlu       | 1.0             |                   | transform between bool and plperlu
 btree_gin          | 1.3             |                   | support for indexing common datatypes in GIN
 btree_gist         | 1.8             |                   | support for indexing common datatypes in GiST
 citext             | 1.8             |                   | data type for case-insensitive character strings
 cube               | 1.5             |                   | data type for multidimensional cubes
 dblink             | 1.2             |                   | connect to other PostgreSQL databases from within a database
 dict_int           | 1.0             |                   | text search dictionary template for integers
 dict_xsyn          | 1.0             |                   | text search dictionary template for extended synonym processing
 earthdistance      | 1.2             |                   | calculate great-circle distances on the surface of the Earth
 file_fdw           | 1.0             |                   | foreign-data wrapper for flat file access
 fuzzystrmatch      | 1.2             |                   | determine similarities and distance between strings
 hstore             | 1.8             |                   | data type for storing sets of (key, value) pairs
 hstore_plperl      | 1.0             |                   | transform between hstore and plperl
 hstore_plperlu     | 1.0             |                   | transform between hstore and plperlu
 hstore_plpython3u  | 1.0             |                   | transform between hstore and plpython3u
 insert_username    | 1.0             |                   | functions for tracking who changed a table
 intagg             | 1.1             |                   | integer aggregator and enumerator (obsolete)
 intarray           | 1.5             |                   | functions, operators, and index support for 1-D arrays of integers
 isn                | 1.3             |                   | data types for international product numbering standards
 jsonb_plperl       | 1.0             |                   | transform between jsonb and plperl
 jsonb_plperlu      | 1.0             |                   | transform between jsonb and plperlu
 jsonb_plpython3u   | 1.0             |                   | transform between jsonb and plpython3u
 lo                 | 1.2             |                   | Large Object maintenance
 ltree              | 1.3             |                   | data type for hierarchical tree-like structures
 ltree_plpython3u   | 1.0             |                   | transform between ltree and plpython3u
 moddatetime        | 1.0             |                   | functions for tracking last modification time
 pageinspect        | 1.13            |                   | inspect the contents of database pages at a low level
 pgcrypto           | 1.4             |                   | cryptographic functions
 pgrowlocks         | 1.2             |                   | show row-level locking information
 pgstattuple        | 1.5             |                   | show tuple-level statistics
 pg_buffercache     | 1.6             |                   | examine the shared buffer cache
 pg_freespacemap    | 1.3             |                   | examine the free space map (FSM)
 pg_logicalinspect  | 1.0             |                   | functions to inspect logical decoding components
 pg_prewarm         | 1.2             |                   | prewarm relation data
 pg_stat_statements | 1.12            |                   | track planning and execution statistics of all SQL statements executed
 pg_surgery         | 1.0             |                   | extension to perform surgery on a damaged relation
-- More  --

49. Understanding UUID Data Type          (on prompt)

test=# SELECT * FROM pg_available_extensions;
test=# CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION
test=# SELECT * FROM pg_available_extensions;
        name        | default_version | installed_version |                                comment
--------------------+-----------------+-------------------+------------------------------------------------------------------------
 amcheck            | 1.5             |                   | functions for verifying relation integrity
 autoinc            | 1.0             |                   | functions for autoincrementing fields
 bloom              | 1.0             |                   | bloom access method - signature file based index
 bool_plperl        | 1.0             |                   | transform between bool and plperl
 bool_plperlu       | 1.0             |                   | transform between bool and plperlu
 btree_gin          | 1.3             |                   | support for indexing common datatypes in GIN
 btree_gist         | 1.8             |                   | support for indexing common datatypes in GiST
 citext             | 1.8             |                   | data type for case-insensitive character strings
 cube               | 1.5             |                   | data type for multidimensional cubes
 dblink             | 1.2             |                   | connect to other PostgreSQL databases from within a database
 dict_int           | 1.0             |                   | text search dictionary template for integers
 dict_xsyn          | 1.0             |                   | text search dictionary template for extended synonym processing
 earthdistance      | 1.2             |                   | calculate great-circle distances on the surface of the Earth
 file_fdw           | 1.0             |                   | foreign-data wrapper for flat file access
 fuzzystrmatch      | 1.2             |                   | determine similarities and distance between strings
 hstore             | 1.8             |                   | data type for storing sets of (key, value) pairs
 hstore_plperl      | 1.0             |                   | transform between hstore and plperl
 hstore_plperlu     | 1.0             |                   | transform between hstore and plperlu
 hstore_plpython3u  | 1.0             |                   | transform between hstore and plpython3u
 insert_username    | 1.0             |                   | functions for tracking who changed a table
 intagg             | 1.1             |                   | integer aggregator and enumerator (obsolete)
 intarray           | 1.5             |                   | functions, operators, and index support for 1-D arrays of integers
 isn                | 1.3             |                   | data types for international product numbering standards
 jsonb_plperl       | 1.0             |                   | transform between jsonb and plperl
 jsonb_plperlu      | 1.0             |                   | transform between jsonb and plperlu
 jsonb_plpython3u   | 1.0             |                   | transform between jsonb and plpython3u
 lo                 | 1.2             |                   | Large Object maintenance
 ltree              | 1.3             |                   | data type for hierarchical tree-like structures
 ltree_plpython3u   | 1.0             |                   | transform between ltree and plpython3u
 moddatetime        | 1.0             |                   | functions for tracking last modification time
 pageinspect        | 1.13            |                   | inspect the contents of database pages at a low level
 pgcrypto           | 1.4             |                   | cryptographic functions
 pgrowlocks         | 1.2             |                   | show row-level locking information
 pgstattuple        | 1.5             |                   | show tuple-level statistics
 pg_buffercache     | 1.6             |                   | examine the shared buffer cache
 pg_freespacemap    | 1.3             |                   | examine the free space map (FSM)
 pg_logicalinspect  | 1.0             |                   | functions to inspect logical decoding components
 pg_prewarm         | 1.2             |                   | prewarm relation data
 pg_stat_statements | 1.12            |                   | track planning and execution statistics of all SQL statements executed
 pg_surgery         | 1.0             |                   | extension to perform surgery on a damaged relation
 pg_trgm            | 1.6             |                   | text similarity measurement and index searching based on trigrams
 pg_visibility      | 1.2             |                   | examine the visibility map (VM) and page-level visibility info
 pg_walinspect      | 1.1             |                   | functions to inspect contents of PostgreSQL Write-Ahead Log
 pldbgapi           | 1.1             |                   | server-side support for debugging PL/pgSQL functions
 plperl             | 1.0             |                   | PL/Perl procedural language
 plperlu            | 1.0             |                   | PL/PerlU untrusted procedural language
 plpgsql            | 1.0             | 1.0               | PL/pgSQL procedural language
 plpython3u         | 1.0             |                   | PL/Python3U untrusted procedural language
 pltcl              | 1.0             |                   | PL/Tcl procedural language
 pltclu             | 1.0             |                   | PL/TclU untrusted procedural language
 postgres_fdw       | 1.2             |                   | foreign-data wrapper for remote PostgreSQL servers
 refint             | 1.0             |                   | functions for implementing referential integrity (obsolete)
 seg                | 1.4             |                   | data type for representing line segments or floating-point intervals
 sslinfo            | 1.2             |                   | information about SSL certificates
 system_stats       | 3.0             |                   | EnterpriseDB system statistics for PostgreSQL
 tablefunc          | 1.0             |                   | functions that manipulate whole tables, including crosstab
 tcn                | 1.0             |                   | Triggered change notifications
 tsm_system_rows    | 1.0             |                   | TABLESAMPLE method which accepts number of rows as a limit
 tsm_system_time    | 1.0             |                   | TABLESAMPLE method which accepts time in milliseconds as a limit
 unaccent           | 1.1             |                   | text search dictionary that removes accents
 uuid-ossp          | 1.1             | 1.1               | generate universally unique identifiers (UUIDs)
 xml2               | 1.2             |                   | XPath querying and XSLT
(62 rows)

test=# \df
                                 List of functions
 Schema |        Name        | Result data type |    Argument data types    | Type
--------+--------------------+------------------+---------------------------+------
 public | uuid_generate_v1   | uuid             |                           | func
 public | uuid_generate_v1mc | uuid             |                           | func
 public | uuid_generate_v3   | uuid             | namespace uuid, name text | func
 public | uuid_generate_v4   | uuid             |                           | func
 public | uuid_generate_v5   | uuid             | namespace uuid, name text | func
 public | uuid_nil           | uuid             |                           | func
 public | uuid_ns_dns        | uuid             |                           | func
 public | uuid_ns_oid        | uuid             |                           | func
 public | uuid_ns_url        | uuid             |                           | func
 public | uuid_ns_x500       | uuid             |                           | func
(10 rows)

test=# SELECT uuid_generate_v4();
           uuid_generate_v4
--------------------------------------
 8030a024-bf0d-4e43-bbdb-89d6cc18c4bf
(1 row)


test=# SELECT uuid_generate_v4();
           uuid_generate_v4
--------------------------------------
 e301eb52-13a1-4a89-9adf-9b23cd93ca50
(1 row)


test=# SELECT uuid_generate_v4();
           uuid_generate_v4
--------------------------------------
 bd64a200-2d7f-414a-aaaf-960590d6f99a
(1 row)

50. UUID As Primary Keys 


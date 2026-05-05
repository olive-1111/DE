# TABULAR TYPE                         (on datastax cql) 

Connected to cndb at cassandra.ingress:9042.
[cqlsh 6.8.0 | Cassandra 4.0.0.6816 | CQL spec 3.4.5 | Native protocol v4 | TLS]
Use HELP for help.
token@cqlsh> describe keyspaces;

tabular        default_keyspace    system_traces  system_virtual_schema
system_auth    system              datastax_sla 
system_schema  data_endpoint_auth  system_views 

token@cqlsh> use tabular;
token@cqlsh:tabular> CREATE TABLE IF NOT EXISTS books (
           ... bookid uuid,
           ... author text,
           ... title text,
           ... year int,
           ... categories set <text>,
           ... added timestamp,
           ... PRIMARY KEY (bookid)
           ... );
token@cqlsh:tabular> describe keyspace tabular;

CREATE KEYSPACE tabular WITH replication = {'class': 'NetworkTopologyStrategy', 'us-east-2': '3'}  AND durable_writes = true;

CREATE TABLE tabular.books (
    bookid uuid PRIMARY KEY,
    added timestamp,
    author text,
    categories set<text>,
    title text,
    year int
) WITH additional_write_policy = '99p'
    AND bloom_filter_fp_chance = 0.01
    AND caching = {'keys': 'ALL', 'rows_per_partition': 'NONE'}
    AND comment = ''
    AND compaction = {'class': 'org.apache.cassandra.db.compaction.UnifiedCompactionStrategy'}
    AND compression = {'chunk_length_in_kb': '16', 'class': 'org.apache.cassandra.io.compress.LZ4Compressor'}
    AND crc_check_chance = 1.0
    AND default_time_to_live = 0
    AND gc_grace_seconds = 864000
    AND max_index_interval = 2048
    AND memtable_flush_period_in_ms = 0
    AND min_index_interval = 128
    AND read_repair = 'BLOCKING'
    AND speculative_retry = '99p';

token@cqlsh:tabular> token@cqlsh:tabular> INSERT INTO books(bookid, author, title, year, categories, added)
           ... VALUES(uuid(), 'Bobby Brown', 'Dealing With Tables', 1999, { 'programming', 'computers' }, toTimeStamp(now()));
token@cqlsh:tabular> select * from books;

 bookid                               | added                           | author      | categories                   | title               | year
--------------------------------------+---------------------------------+-------------+------------------------------+---------------------+------
 e4ebeb27-059e-4234-9599-81fb4b89cb3f | 2026-02-15 11:14:37.025000+0000 | Bobby Brown | {'computers', 'programming'} | Dealing With Tables | 1999

(1 rows)

token@cqlsh:tabular> INSERT INTO books(bookid, author, title, year, categories, added)
           ... VALUES(uuid(), 'Andrea Agnes', 'The Moon', 2001, { 'space', 'non-fiction' }, toTimeStamp(now()));
token@cqlsh:tabular> select * from books;

 bookid                               | added                           | author       | categories                   | title               | year
--------------------------------------+---------------------------------+--------------+------------------------------+---------------------+------
 c7f0d188-c64f-43fc-aad3-93492d453c1d | 2026-02-15 11:40:59.880000+0000 | Andrea Agnes |     {'non-fiction', 'space'} |            The Moon | 2001
 e4ebeb27-059e-4234-9599-81fb4b89cb3f | 2026-02-15 11:14:37.025000+0000 |  Bobby Brown | {'computers', 'programming'} | Dealing With Tables | 1999
 ce906863-c4eb-4314-8af1-5aa85b42c0e7 | 2026-02-15 11:37:14.598000+0000 |  Bobby Brown | {'computers', 'programming'} | Dealing With Tables | 1999

(3 rows)

token@cqlsh:tabular> select * from books
           ... where bookid = c7f0d188-c64f-43fc-aad3-93492d453c1d;

 bookid                               | added                           | author       | categories               | title    | year
--------------------------------------+---------------------------------+--------------+--------------------------+----------+------
 c7f0d188-c64f-43fc-aad3-93492d453c1d | 2026-02-15 11:40:59.880000+0000 | Andrea Agnes | {'non-fiction', 'space'} | The Moon | 2001

(1 rows)
token@cqlsh:tabular> 
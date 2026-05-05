Connected to cndb at cassandra.ingress:9042.
[cqlsh 6.8.0 | Cassandra 4.0.0.6816 | CQL spec 3.4.5 | Native protocol v4 | TLS]
Use HELP for help.
token@cqlsh> describe keyspaces;

tabular        default_keyspace    system_traces  system_virtual_schema
system_auth    system              datastax_sla 
system_schema  data_endpoint_auth  system_views 

token@cqlsh> use tabular;
token@cqlsh:tabular> CREATE TABLE IF NOT EXISTS restaurant_by_country(
           ... country text,
           ... name text,
           ... cuisine text,
           ... url text,
           ... PRIMARY KEY ((country), name, url)
           ... ) WITH CLUSTERING ORDER BY(name DESC, url ASC);
token@cqlsh:tabular> INSERT INTO restaurant_by_country(country, name, cuisine, url)
           ... VALUES('POLAND', 'Wiejska Karczma', 'traditional', 'www.karczma.pl');
token@cqlsh:tabular> INSERT INTO restaurant_by_country(country, name, cuisine, url)
           ... VALUES('SINGAPORE', 'The Shack', 'american', 'www.shack.sg');
token@cqlsh:tabular> INSERT INTO restaurant_by_country(country, name, cuisine, url) VALUES ('UNITED KINGDOM', 'The Red Rose', 'pub', 'www.redrose.co uk');
token@cqlsh:tabular> SELECT * from restaurant_by_country
           ... ;

 country        | name            | url               | cuisine
----------------+-----------------+-------------------+-------------
      SINGAPORE |       The Shack |      www.shack.sg |    american
         POLAND | Wiejska Karczma |    www.karczma.pl | traditional
 UNITED KINGDOM |    The Red Rose | www.redrose.co uk |         pub

(3 rows)

token@cqlsh:tabular> token@cqlsh:tabular> SELECT * from restaurant_by_country WHERE country='SINGAPORE';

 country   | name      | url          | cuisine
-----------+-----------+--------------+----------
 SINGAPORE | The Shack | www.shack.sg | american

(1 rows)

token@cqlsh:tabular> INSERT INTO restaurant_by_country(country, name, cuisine, url)
           ... VALUES('SINGAPORE', 'The Hut', 'lebanese', 'www.hut.sg');
token@cqlsh:tabular> SELECT * from restaurant_by_country;

 country        | name            | url               | cuisine
----------------+-----------------+-------------------+-------------
      SINGAPORE |       The Shack |      www.shack.sg |    american
      SINGAPORE |         The Hut |        www.hut.sg |    lebanese
         POLAND | Wiejska Karczma |    www.karczma.pl | traditional
 UNITED KINGDOM |    The Red Rose | www.redrose.co uk |         pub

(4 rows)

token@cqlsh:tabular> SELECT * from restaurant_by_country WHERE country='SINGAPORE';

 country   | name      | url          | cuisine
-----------+-----------+--------------+----------
 SINGAPORE | The Shack | www.shack.sg | american
 SINGAPORE |   The Hut |   www.hut.sg | lebanese

(2 rows)
token@cqlsh:tabular> 







    
.headers on
.mode column

-- add tasks below
-- sqlite3 database_file.db to open the database
-- .read sql_file.sql to run the queries

select count(*) FROM stations;

SELECT name,capacity FROM stations WHERE name = 'Briggate';

SELECT year_added FROM bikes WHERE bike_id = '5';

SELECT name,capacity FROM stations WHERE capacity = 16;

SELECT bike_id,year_added FROM bikes WHERE year_added LIKE '%22';

SELECT cost from trips where duration_mins < 5;

UPDATE trips SET cost = 0 where duration_mins < 5;

SELECT cost from trips where duration_mins < 5;
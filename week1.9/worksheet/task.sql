.headers on
.mode column

-- add tasks below
-- sqlite3 database_file.db to open the database
-- .read sql_file.sql to run the queries

-- SELECT COUNT(*) FROM stations;

-- .schema members;

-- SELECT * FROM stations;

--SELECT name FROM stations
--WHERE capacity < 12;

-- SELECT * FROM bikes;

SELECT * FROM trips;

--1 there is a mistake here regarding cost and member id cause i wasnt sure which one to choose
--SELECT m.membership,
       --SUM(cost),
       --COUNT(m.member_id)
--FROM members AS m
--INNER JOIN trips AS t
--ON m.member_id = t.member_id
--GROUP BY m.membership;
--ORDER BY (highest to lowest trip)
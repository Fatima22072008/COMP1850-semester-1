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
       --COUNT(t.member_id)
--FROM members AS m
--INNER JOIN trips AS t
--ON m.member_id = t.member_id
--GROUP BY m.membership;
--ORDER BY (highest to lowest trip)

--2
--SELECT first_name,
       --last_name,
       --COUNT(t.member_id)
--FROM members AS m
--INNER JOIN trips AS t
--ON m.member_id = t.member_id
--GROUP BY first_name
--HAVING COUNT(t.member_id) > 10
--ORDER BY COUNT(t.member_id) DESC, last_name ASC;

--3
--SELECT t.trip_id,
       --m.last_name,
       --t.start_station,
       --t.duration_mins
--FROM members AS m
--INNER JOIN trips AS t
--ON m.member_id = t.member_id
--GROUP BY t.trip_id
--HAVING t.duration_mins > 60
--ORDER BY t.duration_mins DESC;

--4
--SELECT s.name,
       --COUNT(t.start_station)
--FROM trips AS t
--INNER JOIN stations AS s
--ON t.start_station = s.station_id
--WHERE start_time LIKE '2026-11%'
--GROUP BY s.name
--HAVING COUNT(t.start_station) > 5
--ORDER BY COUNT(t.start_station) DESC, name ASC;

--5 need to do 2 decimal place
--SELECT m.last_name,
       --SUM(t.cost)
--FROM members AS m
--INNER JOIN trips AS t
--ON m.member_id = t.member_id
--INNER JOIN bikes AS b
--ON t.bike_id = b.bike_id
--GROUP BY m.last_name
--HAVING SUM(t.cost) > 50
--ORDER BY SUM(t.cost) ASC;
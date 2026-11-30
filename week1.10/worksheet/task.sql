-- W1

SELECT m.membership,
       COUNT(t.member_id) AS number_trips,
       ROUND(SUM(cost), 2) AS total_cost
FROM members AS m
INNER JOIN trips AS t
ON m.member_id = t.member_id
GROUP BY m.membership
ORDER BY COUNT(t.member_id) DESC;

-- W2

SELECT first_name,
       last_name,
       COUNT(t.member_id) AS number_of_trips
FROM members AS m
INNER JOIN trips AS t
ON m.member_id = t.member_id
GROUP BY first_name
HAVING COUNT(t.member_id) > 10
ORDER BY COUNT(t.member_id) DESC, last_name ASC;

-- W3

SELECT t.trip_id,
       m.last_name,
       s.name,
       t.duration_mins
FROM members AS m
INNER JOIN trips AS t
ON m.member_id = t.member_id
INNER JOIN stations AS s
ON t.start_station = s.station_id
GROUP BY t.trip_id
HAVING t.duration_mins > 60
ORDER BY t.duration_mins DESC;

-- W4

SELECT s.name,
       COUNT(t.start_station) AS number_of_trips_2026_11
FROM trips AS t
INNER JOIN stations AS s
ON t.start_station = s.station_id
WHERE start_time LIKE '2026-11%'
GROUP BY s.name
HAVING COUNT(t.start_station) > 5
ORDER BY COUNT(t.start_station) DESC, name ASC;


-- W5

SELECT m.last_name,
       ROUND(SUM(t.cost), 2) AS total_cost
FROM members AS m
INNER JOIN trips AS t
ON m.member_id = t.member_id
INNER JOIN bikes AS b
ON t.bike_id = b.bike_id
WHERE bike_type = 'electric'
GROUP BY m.last_name
HAVING ROUND(SUM(t.cost), 2) > 50
ORDER BY ROUND(SUM(t.cost), 2) DESC;
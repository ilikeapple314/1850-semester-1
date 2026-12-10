-- W1

SELECT m.membership, COUNT(*) AS Tn ,ROUND(SUM(t.cost),2)
FROM trips t JOIN members m
ON t.member_id = m.member_id
GROUP BY m.membership
ORDER BY Tn DESC;


-- W2

SELECT m.first_name,m.last_name, COUNT(t.trip_id) AS TripNum 
FROM trips t JOIN members m
ON t.member_id = m.member_id
GROUP BY m.first_name,m.last_name
HAVING TripNum>10
ORDER BY TripNum DESC,m.last_name ASC;



-- W3

SELECT t.trip_id,m.last_name, s.name, t.duration_mins
FROM trips t JOIN members m 
ON t.member_id = m.member_id
JOIN stations s
ON t.start_station = s.station_id
WHERE t.duration_mins>60
ORDER BY t.duration_mins DESC;

-- W4



SELECT s.name,COUNT(*) AS novTrips
FROM trips t JOIN stations s
ON t.start_station = s.station_id
WHERE t.start_time LIKE '2026-11%'
GROUP BY s.name
HAVING novTrips>5
ORDER BY novTrips DESC,s.name ASC;


-- W5


SELECT m.last_name,ROUND(SUM(t.cost),2) AS totalCost
FROM trips t JOIN members m 
ON t.member_id = m.member_id
GROUP BY t.member_id
HAVING totalCost>50
ORDER BY totalCost DESC;
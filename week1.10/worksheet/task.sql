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
ORDER BY TripNum,m.last_name DESC;



-- W3

-- W4

-- W5
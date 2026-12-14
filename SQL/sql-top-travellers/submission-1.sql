-- Write your query below
SELECT u.name, COALESCE(ra.travelled_distance, 0) AS travelled_distance
FROM users u
LEFT JOIN (
    SELECT user_id, COALESCE(SUM(distance), 0) as travelled_distance
    FROM rides
    GROUP BY user_id
) as ra
ON u.id = ra.user_id
ORDER BY travelled_distance DESC, u.name 
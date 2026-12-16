# Write your MySQL query statement below
WITH count_user AS (
    SELECT COUNT(*) AS user_count
    FROM Users
)
SELECT
    r.contest_id,
    ROUND((COUNT(r.user_id) * 100.0) / cu.user_count, 2) AS percentage
FROM Register r
CROSS JOIN count_user cu
GROUP BY r.contest_id, cu.user_count
ORDER BY percentage DESC, r.contest_id ASC;

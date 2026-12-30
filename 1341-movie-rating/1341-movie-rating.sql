# Write your MySQL query statement below

SELECT title AS results
FROM Movies
WHERE movie_id = (
    SELECT m.movie_id
    FROM MovieRating mr
    JOIN Movies m ON mr.movie_id = m.movie_id
    WHERE mr.created_at BETWEEN '2020-02-01' AND '2020-02-29'
    GROUP BY m.movie_id, m.title
    ORDER BY AVG(mr.rating) DESC, m.title ASC
    LIMIT 1
)

UNION ALL

SELECT name AS results
FROM Users
WHERE user_id = (
    SELECT u.user_id
    FROM MovieRating mr
    JOIN Users u ON mr.user_id = u.user_id
    GROUP BY u.user_id, u.name
    ORDER BY COUNT(*) DESC, u.name ASC
    LIMIT 1
);

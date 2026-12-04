# Write your MySQL query statement below
SELECT distinct (author_id) as ID from Views 
WHERE author_id = viewer_id
order by ID asc
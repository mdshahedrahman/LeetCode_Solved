# Write your MySQL query statement below
SELECT * from Cinema
HAVING id % 2 != 0
and description != 'boring'
order by rating desc 
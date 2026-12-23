# Write your MySQL query statement below

SELECT max(num) as num 
FROM
    (
    select num from MyNumbers
        group by num
        HAVING count(num) = 1
) AS num
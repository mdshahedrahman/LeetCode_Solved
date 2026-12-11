# Write your MySQL query statement below

select w2.id from Weather w1,
-- INNER JOIN 
Weather w2
-- on w1.id = w2.id
where w1.temperature < w2.temperature
and datediff(w2.recordDate, w1.recordDate) = 1


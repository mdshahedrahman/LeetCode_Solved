# Write your MySQL query statement below

SELECT DISTINCT 
row1.num as ConsecutiveNums
FROM Logs row1, Logs row2, Logs row3 
WHERE 
    row2.id = row1.id+1
    AND row2.id+1 = row3.id
    AND row1.num = row2.num 
    AND row2.num = row3.num 
# Write your MySQL query statement below
select e.name, b.bonus
from Employee e 
    LEFT JOIN Bonus b
    ON e.empId = b.empId
-- WHERE b.bonus < 1000 
-- OR b.bonus is null 
WHERE ifnull(b.bonus, 0) < 1000

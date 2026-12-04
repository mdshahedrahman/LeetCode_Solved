# Write your MySQL query statement below
SELECT name, bonus 
FROM Employee left join Bonus
on Employee.empId = Bonus.empId
WHERE Bonus.bonus < 1000
 or Bonus.bonus is null  
# Write your MySQL query statement below

SELECT employee_id from Employees
WHERE manager_id not in 
    (
        SELECT employee_id from Employees
    )
AND salary < 30000
ORDER BY employee_id
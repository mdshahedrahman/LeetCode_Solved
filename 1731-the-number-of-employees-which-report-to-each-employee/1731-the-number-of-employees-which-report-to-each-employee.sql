# Write your MySQL query statement below
-- SELECT  employee_id, name,
--   COUNT(reports_to)  as reports_count,
--   ROUND(AVG(age),0)  as average_age 
-- FROM Employees
-- WHERE reports_to is not NULL 
-- GROUP BY reports_to
-- ORDER BY employee_id


SELECT m.employee_id, m.name, 
COUNT(e.reports_to)  as reports_count,
  ROUND(AVG(e.age),0)  as average_age
FROM Employees e JOIN Employees m
    ON m.employee_id = e.reports_to
-- WHERE e.reports_to is not NULL 
GROUP BY m.employee_id, m.name
ORDER BY m.employee_id

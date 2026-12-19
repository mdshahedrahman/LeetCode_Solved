# Write your MySQL query statement below


-- SELECT product_id, first_year, quantity, price


-- SELECT (SELECT product_id FROM  Sales WHERE year = min(year) ),
-- min(year) as first_year, quantity, price
-- FROM Sales 
-- group by product_id

SELECT product_id, year as first_year, quantity, price
FROM Sales 
WHERE (product_id, year) IN
(
SELECT product_id, min(year) 
FROM Sales 
group by product_id
)
# Write your MySQL query statement below



SELECT product_id, new_price as price
FROM Products
WHERE (product_id, change_date) in 
(
    select product_id, max(change_date) from Products
        where change_date <= '2019-08-16'
        group by product_id
)
UNION
SELECT DISTINCT product_id, 10 as price
FROM Products
WHERE product_id not in 
(
    select product_id from Products
        where change_date <= '2019-08-16'
)
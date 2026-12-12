# Write your MySQL query statement below

SELECT p.product_id, 
ifnull(ROUND(sum(p.price * u.units)/sum(u.units),2),0) as average_price 
from Prices p LEFT JOIN UnitsSold u
    ON p.product_id = u.product_id
-- WHERE 
-- p.product_id = u.product_id
 AND 
u.purchase_date between p.start_date and p.end_date
group by p.product_id
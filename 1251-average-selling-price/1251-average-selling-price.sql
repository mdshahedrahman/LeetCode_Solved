# Write your MySQL query statement below

-- sale = price * unit 
-- avg(round(sum(p.price * us.units),2))

select p.product_id, 
ifnull(ROUND(sum(p.price * us.units)/sum(us.units),2), 0) as average_price 
from Prices p LEFT JOIN  UnitsSold us
on p.product_id = us.product_id
and us.purchase_date between p.start_date and p.end_date
group by p.product_id
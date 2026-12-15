-- Common Table Expression (CTE) 
-- Extract Multiple output and store in table. 
WITH action_numerator AS
    (
        select c.user_id, count(c.action) as confirmed_count from Confirmations c
            where c.action = 'confirmed'
            group by c.user_id
    ),
action_denominator AS
    (
        select c.user_id, count(c.action) as total_count from Confirmations c
            -- where c.action = 'confirmed'
            group by c.user_id
    )

SELECT s.user_id,
IFNULL(ROUND(confirmed_count / total_count, 2), 0) AS confirmation_rate
from Signups s 
LEFT JOIN action_numerator an ON s.user_id = an.user_id
LEFT JOIn action_denominator ad ON s.user_id = ad.user_id


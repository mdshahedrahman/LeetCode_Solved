# Write your MySQL query statement below
-- time to complet = end (timestamp) - start (timestamp)

select a.machine_id, 
ROUND(avg((b.timestamp) - (a.timestamp)),3) as processing_time
from Activity a JOIN Activity b
    ON a.machine_id = b.machine_id
        and a.process_id = b.process_id
WHERE a.activity_type = 'start'
        and b.activity_type = 'end'
group by a.machine_id
order by a.machine_id asc


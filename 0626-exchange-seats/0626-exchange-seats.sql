# Write your MySQL query statement below

SELECT
  CASE 
    WHEN id % 2 = 0 THEN id - 1 -- Rule 1: If the seat ID is even (2, 4, 6...), move it back by 1
    WHEN id % 2 = 1 AND id != (SELECT MAX(id) FROM Seat) THEN id + 1
        -- Rule 2: If the seat ID is odd (1, 3...) AND it's not the very last seat, move it forward by 1
    ELSE id -- Rule 3: Otherwise (it's the very last odd seat), leave it alone
  END AS id, 
  student
FROM Seat
ORDER BY id ASC


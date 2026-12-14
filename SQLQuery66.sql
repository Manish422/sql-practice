-- Write a solution to find all dates' id with higher temperatures compared to its previous calendar dates (yesterday).
-- https://leetcode.com/problems/rising-temperature/description/
-- date difference question

SELECT w1.id
FROM Weather as w1
JOIN Weather as w2
ON Datediff(w1.recordDate, w2.recordDate) = 1
WHERE w1.temperature > w2.temperature
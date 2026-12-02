- ============================
-- HAVING and DISTINCT BASICS
- ============================

/* Find the average score for each country
considering only customers with a score not equal to 0 
and return only those countries with an average score greater than 430 */

SELECT 
	country,
	AVG(score) AS Avg_score
From customers
WHERE score != 0
Group By country
HAVING AVG(score) > 430

-- Return Unique list of all countries

SELECT DISTINCT country
From customers
- ============================
-- GROUP BY BASICS
- ============================


-- Find the total score for each country

SELECT 
	country,
	SUM (score) AS total_score
From customers
Group BY country

-- Find the total score and total number of customers for each country

SELECT 
	country,
	Sum(score) AS total_score,
	Count (id) AS total_customers
From customers
Group By country
- ============================
-- WHERE BASICS
- ============================


-- Retrieve customers with a score not equal to 0
Select *
From customers
Where score != 0

-- Retrieve customers from Germany

Select 
	first_name,
	country
From customers
where country = 'Germany'

-- Retrieve customers from USA

SELECT 
	country
From customers
Where country = 'USA'
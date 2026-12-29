-- ====================
-- NULL FUNCTION
-- ===================

-- ISNULL() OR COALESCE()

-- USE CASES

-- 1. Data Aggregation
--	Find the average scores of the customers

	Select
	CustomerID,
	Score,
	COALESCE(score,0) Score2,
	AVG(score) OVER() AvgScore,
	AVG(COALESCE(score,0)) OVER() AvgScore2
	FROM Sales.Customers

-- 2. Mathematical Operations
/*	Display the fll name of customers in a single field 
	by merging their first and last names, and add 10 
	bonus points to each customer's scores */

	SELECT
	CustomerID,
	FirstName,
	LastName,
	FirstName + ' ' + COALESCE(LastName, ' ') AS FullName2,
	score,
	COALESCE(Score, 0) + 10 AS BonusScore
	FROM Sales.Customers

-- 3. JOINS -- Handle the nulls before JOINING tables

-- 4. Sorting Data
/*	Sort the customers from lowest to highest scores,
	with Nulls appearing last */

	-- Method 1 - Replace the NULL with very Big Numbers

	SELECT
	CustomerID,
	Score,
	COALESCE(Score, 99999)
	FROM Sales.Customers
	Order BY COALESCE(Score, 99999)

	-- Method 2 

	SELECT
	CustomerID,
	Score
	FROM Sales.Customers
	Order BY CASE WHEN Score IS NULL Then 1 Else 0 END, Score

-- NULLIF() function
-- Use Case

-- 1. Preventing the error of dividing by Zero
/*	Find the sales price of each order 
	by dividing sales by quantity */
	
	SELECT
	OrderID,
	Sales,
	Quantity,
	Sales / NULLIF(Quantity,0) AS Price
	FROM Sales.Orders

-- IS NULL() Function - It will return TRUE if the value is NULL

-- USE CASE

-- 1. Filtering Data
/*	Identify the customers who have no scores */
	
	SELECT
	*
	FROM Sales.Customers
	WHERE Score IS NULL

-- IS NOT NULL() Function - Returns TRUE if the value is NOT NULL

/*	Identify the customers who have no scores */
	
	SELECT
	*
	FROM Sales.Customers
	WHERE Score IS NOT NULL

-- 2. ANTI JOINS
/*	List all details for customers who not placed
	any orders */

	SELECT
	c.*,
	o.OrderID
	FROM Sales.Customers as c
	LEFT JOIN Sales.Orders as o
	ON c.CustomerID = o.CustomerID
	WHERE o.OrderID IS NULL
	
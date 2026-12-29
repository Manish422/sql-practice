-- ===================
-- CASE STATEMENTS
-- ===================

-- Syntax

/* CASE
	  WHEN condition1 THEN result1
	  WHEN condition2 THEN result2
	  -
	  -
	  ELSE result - *Default_Value*
	END */

-- USE CASE

-- 1. Categorizing Data

/*	Generate a report showing the total sales 
	for each category: 
	- High: If the sales are higher than 50
	- Medium: If the sales between 20 & 50
	- Low: If the sales are equal or lower than 20
	Sort the result from lowest to highest */
	
	SELECT
	Category,
	SUM(Sales) AS TotalSales
	FROM(
		SELECT
		OrderID,
		sales,
		CASE
			WHEN Sales > 50 THEN 'High'
			WHEN Sales > 20 THEN 'Medium'
			ELSE 'Low'
		END Category
		FROM Sales.Orders
		) p
		GROUP BY Category
		Order BY TotalSales DESC

-- 2. Mapping Values
/*	Retrieve employee details with gender
	displayed as full text */

	SELECT
	EmployeeID,
	FirstName,
	LastName,
	Gender,
	CASE 
		WHEN Gender = 'F' THEN 'Female'
		WHEN Gender = 'M' THEN 'Male'
		ELSE 'Not Available'
	END GenderFullText
	FROM Sales.Employees

/* Retrieve customer details with abbreviated
   country code */

   SELECT
	CustomerID,
	FirstName,
	LastName,
	Country,
	CASE
		WHEN Country = 'Germany' THEN 'DE'
		WHEN Country = 'USA' THEN 'US'
		ELSE 'n/a'
	END CountryAbbr
   FROM Sales.Customers

-- Quick Format For Mapping 

/* CASE Country (Column name)
	  WHEN 'Germany' THEN 'DE'
	  WHEN 'India' THEN 'IN'
	  WHEN 'United States' THEN 'US'
	  ELSE 'n/a'
	END */

-- 3. Handling NULLS
/*	Find the average scores of customers and treat
	NULLS as 0 and Additional provide details such
	as CustomerID and LastName */

	SELECT
	CustomerID,
	LastName,
	Score,
	AVG(Score) OVER() AvgCustomer,
	CASE
		WHEN Score IS NULL THEN 0
		ELSE Score
	END ScoreClean,
	AVG(CASE
			WHEN Score IS NULL THEN 0
			ELSE Score
		END) Over() AvgCustomerClean
	FROM Sales.Customers

-- 4. Conditional Aggregation
/*	Count how many times each customer has made an order
	with sales greater than 30 */
	
	SELECT
	CustomerID,
	COUNT(*) TotalSales,
	SUM(CASE
		WHEN Sales > 30 THEN 1
		ELSE 0
	END)  SalesHigh30
	FROM Sales.Orders
	GROUP BY CustomerID
-- =============================
-- WINDOW AGGREGATE FUNCTION
-- =============================

-- =================
-- COUNT() FUNCTION
-- =================

-- Find the total number of Orders
-- Find the total number of Orders for Each Customers
-- Provide additional details such as OrderID & OrderDate

	SELECT
		OrderID,
		OrderDate,
		CustomerID,
		COUNT(*) OVER() Total_Orders,
		COUNT(*) OVER(PARTITION BY CustomerID) OrderBYCustomers
	FROM Sales.Orders

-- Find the total number of customers,
-- Additionally provide all customer's details
-- Find the total number of scores for the customers

SELECT
*,
COUNT(Score) OVER() TotalNoOfScores,
COUNT(*) OVER () TotalCustomers
FROM Sales.Customers

-- Check Whether the table 'orders' contains duplicate rows

SELECT
*
FROM (  SELECT
		OrderID,
		COUNT(*) OVER(PARTITION BY OrderID) CheckPK
		FROM Sales.OrdersArchive)t  
		WHERE CheckPK > 1


-- ================
-- SUM() FUNCTION
-- ================

-- Find the total sales across all orders
-- And the total sales for each product
-- Provide details such as OrderID and OrderDate

SELECT
OrderID,
OrderDate,
sales,
ProductID,
SUM(Sales) OVER() TotalSales,
SUM(Sales) OVER(PARTITION BY ProductID) SalesByProduct
FROM Sales.Orders

-- COMPARISON ANALYSIS
-- Find the percentage contribution of each product's sales to the total sales

	SELECT
		OrderID,
		ProductID,
		Sales,
		SUM(Sales) OVER() TotalSales,
		ROUND(CAST(Sales AS Float)/SUM(Sales) OVER() * 100, 2) PercentageofTotal
	FROM Sales.Orders


-- ===============
-- AVG() FUNCTION
-- ===============

-- Find the averge sales across all orders
-- And Find the average sales for each product
-- Additionally provide details such order ID, OrderDate

SELECT
	OrderID,
	OrderDate,
	ProductID,
	Sales,
	AVG(Sales) OVER() AvgSales,
	AVG(Sales) OVER(PARTITION BY ProductID) AvgSalesEachProduct
FROM Sales.Orders

-- Find the average scores of customers,
-- Provide details such as CUstomerID and LastName

SELECT
	CustomerID,
	LastName,
	COALESCE(Score, 0) Scores, 
	AVG(COALESCE(Score, 0)) OVER() AvgScores
FROM Sales.Customers

-- Find all orders where sales are higher than the average sales across all orders

SELECT
*
FROM(
		SELECT
			OrderID,
			ProductID,
			Sales,
			AVG(Sales) OVER() AVGSales
		FROM Sales.Orders
	)t WHERE Sales > AVGSales


-- ==================
-- MIN/MAX Function
-- ==================

-- Find the highest and lowest sales across all orders
-- and the highest and lowest sales for each product
-- Provide details such as orderID and OrderDate

SELECT
	OrderID,
	OrderDate,
	ProductID,
	Sales,
	MAX(Sales) OVER() MaxSales,
	MIN(Sales) OVER() MinSales,
	MAX(Sales) OVER(PARTITION BY ProductID) HighsalesProduct,
	MIN(Sales) OVER(PARTITION BY ProductID) MinSalesProduct
FROM Sales.Orders

-- Show the employees with highest salaries

SELECT
*
FROM(
		SELECT
		 *,
		 MAX(Salary) OVER() HighestSalary
		FROM Sales.Employees
	)t WHERE Salary = HighestSalary

-- Find the deviation of each sale from both the
-- minimum and maximum sales amount

SELECT
	OrderID,
	OrderDate,
	ProductID,
	Sales,
	MAX(Sales) OVER() highestSales,
	MIN(Sales) OVER() LowestSales,
	Sales - MIN(Sales) OVER() DeviationFromMin,
	Max(Sales) OVER() - Sales DeviationFromMax
FROM Sales.Orders


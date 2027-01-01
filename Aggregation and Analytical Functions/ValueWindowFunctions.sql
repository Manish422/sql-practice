-- ========================
-- WINDOW VALUE FUNCTIONS
-- ========================


-- -------------------------
-- LEAD() & LAG() FUNCTION
-- -------------------------

/* USE CASE - 1. TIME SERIES ANALYSIS */

-- Analyze the month-over-month Performance
-- by finding the percentage change in sales
	
	SELECT
	*,
	CurrentMonthSales - PreviousMonthSales AS MoM_Change,
	ROUND(CAST((CurrentMonthSales - PreviousMonthSales) AS float)/PreviousMonthSales * 100, 1) AS MoM_Perc
	FROM (
			SELECT
				MONTH(OrderDate) OrderMonth,
				SUM(Sales) CurrentMonthSales,
				LAG(SUM(Sales)) OVER(Order BY MONTH(OrderDate)) PreviousMonthSales
			FROM Sales.Orders
			GROUP BY 
			MONTH(OrderDate)
		 )t

/* USE CASE - 2. Customer Retention Analysis */

/* In order to analyze customer loyalty, rank customers
   based on the average days between their orders */

   SELECT
   CustomerID,
   AVG(DaysUntilNextOrder) AvgDays,
   RANK() OVER ( ORDER BY COALESCE(AVG(DaysUntilNextOrder), 9999)) RankAVG
   FROM (
		   SELECT
		   OrderID,
		   CustomerID,
		   OrderDate CurrentOrder,
		   LEAD(OrderDate) OVER (PARTITION BY CustomerID ORDER BY OrderDate) NextOrder,
		   DATEDIFF(day, OrderDate, LEAD(OrderDate) OVER (PARTITION BY CustomerID ORDER BY OrderDate)) DaysUntilNextOrder
		   FROM Sales.Orders
		)t
	GROUP BY
			CustomerID
-----------------------------------------------------------------------------------

-- ---------------------------------------
-- FIRST_VALUE() & LAST_VALUE() FUNCTION
-- ---------------------------------------

-- Find the Lowest and Highest sales for each product
-- Find the differnece in sales between the current and the lowest sales

	SELECT
		OrderID,
		ProductID,
		Sales,
		FIRST_VALUE(Sales) OVER(PARTITION BY ProductID ORDER BY Sales) LowestSales,
		LAST_VALUE(Sales) OVER(PARTITION BY ProductID ORDER BY Sales
		ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING) HighestSales,
		Sales - FIRST_VALUE(Sales) OVER(PARTITION BY ProductID ORDER BY Sales) AS SalesDiff
	FROM Sales.Orders
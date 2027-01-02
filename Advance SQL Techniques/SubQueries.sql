-- =============
-- SUB QUERIES
-- =============

-- --------------
-- RESULT TYPES
-- --------------

-- 1. Scalar Sub-Query

	SELECT
	AVG(Sales)
	FROM Sales.Orders

-------------------------------

-- 2. Row Sub-Query

	SELECT
	CustomerID
	FROM Sales.Orders

-------------------------------

-- 3. Table Sub-Query

	SELECT
	*
	FROM Sales.Orders

	SELECT
	OrderID,
	OrderDate
	FROM Sales.Orders

-------------------------------------------------------------------------

-- -------------------
-- LOCATION | CLAUSES
-- --------------------

-- 1. FROM Clause

	/* Task: Find the products that have a price
			 higher than the average price of all Products */

	-- Main Query
	 SELECT
	 *
	 FROM 
	     -- Sub Query
		( SELECT
			ProductID,
			Price,
			AVG(Price) OVER () AvgPrice
		 FROM Sales.Products
	    ) t 
	 WHERE 
		Price > AvgPrice

-----------------------------------------------------------

	/* Task: Rank Customers based on their total
			 amount of sales */

		SELECT
		*,
		RANK() OVER(ORDER BY TotalSales DESC) CustomerRank
		FROM
			(
				SELECT
					CustomerID,
					SUM(Sales) TotalSales
				FROM Sales.Orders
				GROUP BY CustomerID
			) t  
---------------------------------------------------------------

-- 2. SELECT Clause
	
	/* Task: Show the productId, names, prices
			 and total number of orders. */

		-- Main Query
		SELECT
			ProductID,
			Product,
			price,
		-- Sub-Query
			(SELECT COUNT(*) FROM Sales.Orders) AS TotalOrders
		FROM Sales.Products
-----------------------------------------------------------------

-- 3. JOIN Clause

	/* Task: Show all customer details and find the total orders
		 for each customer */

		-- Main Query
		SELECT 
			c.*,
			o.TotalOrders
		FROM Sales.Customers c
		LEFT JOIN (
					SELECT
						CustomerID,
						COUNT(*) TotalOrders
					FROM Sales.Orders
					GROUP BY CustomerID
				   ) o 
		ON c.CustomerID = o.CustomerID
-------------------------------------------------------------------

-- 4. WHERE Clause

-- COMPARISON OPERATOR

--	a. > Operator

	/* Find the products that have a price higher than
	the average price of all products */

	-- Main Query
	SELECT
		ProductID,
		Price,
		(SELECT AVG(Price) FROM Sales.Products)  AvgPrice
	FROM Sales.Products
	WHERE Price > (SELECT AVG(Price) AvgSales FROM Sales.Products) 

--------------------------------------------------------------------

-- LOGICAL OPERATORS

-- a. IN & NOT IN Operator
	 
	/* Show the details of orders made by customers in Germany */

	-- Main Query
	SELECT
	*
	FROM Sales.Orders
	WHERE CustomerID NOT In (SELECT -- Sub Query
						CustomerID
						FROM Sales.Customers
						WHERE Country = 'Germany')
------------------------------------------------------------------------------------------

-- b. ANY | ALL Operators

	/* Task: Find female emplyoees whose salaries are greater
			 than the salaries of any male employees */
		
	--  Main Query
		SELECT
			EmployeeID,
			FirstName,
			Gender,
			Salary
		FROM Sales.Employees
		WHERE Gender = 'F'
		AND Salary > ANY (SELECT Salary FROM Sales.Employees WHERE Gender = 'M')

		/* Task: Find female emplyoees whose salaries are greater
				 than the salaries of ALL male employees */
     -- Main Query
		SELECT
			EmployeeID,
			FirstName,
			Gender,
			Salary
		FROM Sales.Employees
		WHERE Gender = 'F'
		AND Salary > ALL (SELECT Salary FROM Sales.Employees WHERE Gender = 'M')

-----------------------------------------------------------------------------------------

 -- =============
 -- DEPENDENCAY
 -- =============

 -- ----------------------
 -- CORRELATED SUB QUERY
 -- ----------------------

 /* Task: Show all customers details and find the 
		  total order for each customer. */

	SELECT
	*,
	(SELECT COUNT(*) FROM Sales.Orders o WHERE o.CustomerID = c.CustomerID) totalsales
	FROM Sales.Customers c

------------------------------------------------------------------------------------------

-- c. EXISTS Operator (Example of Correlated Subquery)
	
/* Task: Show the details of orders made by customers
			in Germany */

		SELECT
		*
		FROM Sales.Orders o
		WHERE EXISTS  ( SELECT 1
						FROM Sales.Customers c
						WHERE Country = 'Germany'
						AND o.CustomerID = c.CustomerID)

		
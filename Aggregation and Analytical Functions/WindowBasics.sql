-- ========================
-- WINDOW FUNCTIONS BASICS
-- ========================

-- Find the total Sales Across all orders
	
	SELECT
	SUM(Sales) TotalSales
	FROM Sales.Orders

-- Find the total sales for each product

	SELECT
	ProductID,
	SUM(Sales) TotalSales
	FROM Sales.Orders
	GROUP BY ProductID

/*	Find the total sales for each product,
	additionally provide details such as orderId
	and order date */

	SELECT
		OrderID,
		OrderDate,
		ProductID,
		SUM(Sales) OVER(PARTITION BY ProductID) TotalSalesByProduct
	FROM Sales.Orders
	
-- PARTITION BY Clause

/*	Find the total sales across all orders
	Additionally provide details such as OrderID, OrderDate */

	SELECT
		OrderID,
		OrderDate,
		SUM(sales) OVER() Totalsale
	FROM Sales.Orders

	/*	Find the total sales for each product,
	additionally provide details such as orderId
	and order date */

	SELECT
		OrderID,
		OrderDate,
		ProductID,
		Sales,
		SUM(sales) OVER() Totalsale,
		SUM(Sales) OVER(PARTITION BY ProductID) TotalSalesByProduct
	FROM Sales.Orders

	/* Find the total sales for each combination
		of product and order status */

		SELECT
		OrderID,
		OrderDate,
		ProductID,
		OrderStatus,
		Sales,
		SUM(sales) OVER() Totalsale,
		SUM(Sales) OVER(PARTITION BY ProductID) TotalSalesByProduct,
		SUM(Sales) OVER(PARTITION BY ProductID, OrderStatus) SalesByProductsAndStatus
	FROM Sales.Orders


-- ORDER BY CLAUSE
/*	Rank each order based on their sales
	From highest to lowest, Additionally
	provide details such as orderID & 
	OrderDate */

	SELECT
		OrderID,
		OrderDate,
		Sales,
		Rank() OVER(Order BY Sales DESC) RankSales
	FROM Sales.Orders

-- FRAME CLAUSE | WINDOW FRAME
-- SYNTAX

/* AVG(Sales) OVER (PARTITION BY Category ORDER BY OrderDate

	   ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING)
	   ----         -----------     -------------------
	   Frame        Frame Boundary  Frame Boundary
	   Types        (Lower Value)   (Higher Value)

	   1. Rows      1. CURRENT ROW  1. CURRENT ROW
	   2. Range     2. N PRECEDING  2. N FOLLOWING
					3. UNBOUNDED    3. UNBOUNDED
					   PRECEDING       FOLLOWING      */

	SELECT
		OrderID,
		OrderDate,
		OrderStatus,
		Sales,
		SUM(Sales) OVER(PARTITION BY OrderStatus Order BY OrderDate
		ROWS BETWEEN CURRENT ROW AND 2 FOLLOWING) TotalSales
	FROM Sales.Orders

-- RANK Customers based on their total sales

	SELECT
		CustomerID,
		RANK() OVER(ORDER BY SUM(Sales) DESC) RankCustomers,
		SUM(Sales) TotalSales
	FROM Sales.Orders
	GROUP BY CustomerID
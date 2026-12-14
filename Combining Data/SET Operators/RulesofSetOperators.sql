-- ===================================
-- RULES AND SYNTAX FOR SET OPERATORS
-- ===================================

/* #1 RULE | SQL CLAUSES
	- SET operator can be used almost in all clauses:
	  WHERE, JOIN, GROUP BY, HAVING
	- ORDER BY is allowed only once at the end of the query */

	/* SELECT
		FirstName,
		LastName
	FROM customers
	JOIN clause
	WHERE clause
	GROUP BY clause

	Union

	SELECT
		FirstName,
		LastName
	FROM Employees
	JOIN clause
	WHERE clause
	GROUP BY clause

	ORDER BY FirstName */

/* #2 RULE | Number of columns
	- The number of columns in each query must be the same */

	SELECT
	FirstName,
	LastName
	FROM Sales.Customers

	Union

	SELECT
	FirstName,
	LastName
	FROM Sales.Employees

	/* #3 RULE | Data Types
	- The Data  Types of Columns in each query must be compatible */

	SELECT
	CustomerID, -- here CustomerID datatype is int
	FirstName,
	LastName
	FROM Sales.Customers

	Union

	SELECT
	EmployeeID, -- So here EmployeeID datatype should be int also for it execute without error
	FirstName,
	LastName
	FROM Sales.Employees
	
	/* #4 Rule | Order of columns
	   -- The order of the columns is each query must be the same */

	   SELECT
	LastName,
	CustomerID
	FROM Sales.Customers

	Union

	SELECT
	EmployeeID,
	LastName
	FROM Sales.Employees

	/* So In this example the order of columns is changed 
		it will throw an error */

	SELECT
	CustomerID,
	LastName
	FROM Sales.Customers

	Union

	SELECT
	EmployeeID,
	LastName
	FROM Sales.Employees

	/* #5 Rule | Column Aliases
	- The column name in the result set are determined by the column
	names specified in the first query */

	SELECT
	CustomerID AS ID,
	LastName 
	FROM Sales.Customers

	Union

	SELECT
	EmployeeID,
	LastName AS Last_name
	FROM Sales.Employees

	/* #6 Rule | Correct Columns
	- Even if all rules are met and SQL shows no erros,
	  the result may be incorrect
	- Incorrect column selection leads to inaccurate results */

	SELECT
	FirstName,
	LastName 
	FROM Sales.Customers

	Union

	SELECT
	LastName,
	FirstName
	FROM Sales.Employees

	-- CORRECT ORDER WOULD BE

	SELECT
	FirstName,
	LastName
	FROM Sales.Customers

	Union

	SELECT
	FirstName,
	LastName
	FROM Sales.Employees
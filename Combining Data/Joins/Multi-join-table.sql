/* Using SalesDB, Retrieve a list of all orders, along with
the related customer, product, and employee details.

For each order, display:
- Order ID
- Customer's name
- Product name
- Sales
- Product price
- Salesperson's name */

-- USE SalesDB

SELECT 
o.OrderID,
o.Sales,
c.FirstName AS CustomerFirstName,
c.LastName AS CustomerLastName,
p.Product as ProductName,
p.Price,
e.FirstName as SP_Firstname,
e.LastName as SP_lastname
FROM sales.Orders AS o
LEFT JOIN Sales.Customers AS c
ON o.CustomerID = c.CustomerID
LEFT JOIN Sales.Products AS p
ON p.ProductID = o.ProductID
LEFT JOIN Sales.Employees AS e
On o.SalesPersonID = e.EmployeeID
- =======================================
-- DATA MANIPULATION LANGUANGE COMMANDS
- =======================================


-- DML using Insert Query to insert data in the rows of a given dataset

Insert into customers 
VALUES 
	(9, 'Manish', 'India', 560)

SELECT * 
From customers

-- Insert data from 'customers' into 'persons'

INSERT INTO persons (id, person_name, birth_date, phone)
select 
	id,
	first_name,
	Null,
	'Unknown'
from customers

SELECT * from persons

/* Change the score of customer 6 to 0 */

UPDATE customers
 SET score = 0
 Where id = 6

 SELECT *
 From customers

 /* Change the score of customer with id 9 to 0
	and update the country to UK */

Update customers
SET score = 0,
	country = 'UK'
WHERE id = 9

SELECT * FROM customers

/* Update all customers with a NULL score by setting their score to 0
and country with null value to 0 */

UPDATE customers
SET score = 0
WHERE score is NULL

UPDATE customers
SET country = 0
WHERE country is NULL

SELECT * from customers

-- Delete all customers with an ID Greate than 5

DELETE FROM customers
WHERE id > 5

SELECT * FROM customers
order by score ASC
WHERE id > 5

-- DELETE all data from Table persons using TRUNCATE

TRUNCATE TABLE persons



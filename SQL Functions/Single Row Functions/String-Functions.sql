-- ================================
-- SQL FUNCTIONS - STRING FUNCTIONS
-- ================================

-- MANIPULATION

-- CONCAT

SELECT 
first_name,
country,
CONCAT(first_name, ' - ', country) AS name_country
FROM customers

--------------------------------------------------------------------------

-- UPPER AND LOWER

SELECT 
first_name,
country,
CONCAT(first_name, ' - ', country) AS name_country,
UPPER(first_name) AS UPPER_Name,
LOWER(country) AS Lower_NAME
FROM customers

------------------------------------------------------------------------------

-- Find Customers whose first name contains leading or trailing spaces
-- TRIM FUNCTION

SELECT 
first_name,
LEN(first_name)  len_name,
LEN(TRIM(first_name)) len_Trim_name,
LEN(first_name) - LEN(TRIM(first_name)) as flag
FROM customers
WHERE LEN(first_name) != LEN(TRIM(first_name))
-- WHERE first_name != TRIM(first_name)

-----------------------------------------------------------------------------------------

-- REPLACE FUNCTION
-- Remove dashes (-) from a phone number

SELECT
'123-456-7890'AS Phone_number,
REPLACE('123-456-7890', '-', '') AS clean_number

-- Replace file extension from txt to csv

SELECT
'report.txt' as old_filename,
REPLACE('report.txt', '.txt', '.csv') as new_filename

-------------------------------------------------------------------------

-- CALCULATION
-- LEN FUNCTION

SELECT
first_name,
LEN(first_name) AS len_name
FROM customers

------------------------------------------------------------------------------

-- STRING EXTRACTION
-- LEFT FUNCTION AND RIGHT FUNCTION

-- Retrieve the first two and last two characters of each first name

SELECT
first_name,
LEFT(TRIM(first_name), 2) as LEFT_FUNC,
RIGHT(first_name, 2) as RIGHT_FUNC
FROM customers

-------------------------------------------------------------------------------------

-- SUBSTRING FUNCTION
-- Retrieve a list of customers' first names removing the first character

SELECT
first_name,
SUBSTRING(TRIM(first_name), 2, LEN(first_name)) AS Short_name
FROM customers
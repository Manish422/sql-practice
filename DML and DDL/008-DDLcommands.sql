- ===================================
-- DATA DEFINITION LANGUANGE COMMANDS
- ===================================

/* Create a new table called persons
with columns: id, person_name, birth_date, and phone */

CREATE TABLE persons (
	id INT NOT NULL ,
	person_name VARCHAR(50) Not Null,
	birth_date DATE,
	phone VARCHAR(15) NOT NULL,
	CONSTRAINT pk_persons PRIMARY KEY (id)
)
SELECT * FROM persons

-- ADD a new column called email to the persons table

Alter Table persons
ADD email VARCHAR (50) Not Null

-- Remove the column phone from the persons table

Alter TABLE persons
DROP Column phone 

SELECT * From persons

-- Delete the table persons from the database

DROP TABLE persons
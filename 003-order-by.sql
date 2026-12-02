- ============================
-- ORDER BY BASICS
- ============================


/* Retrieve all customers and
   sort the results by the highest score first. */

   SELECT *
   From customers
   Order By score ASC

/* retrieve all customers and
	sort the results by the country and
	then by the highest score */

	SELECT *
	From customers
	Order By 
		country ASC,
		score DESC
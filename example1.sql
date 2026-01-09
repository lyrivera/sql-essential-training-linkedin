

-- DESCRIPTION: Query to display all costumers first, last names and email addresses

SELECT 
  c.FirstName AS [ Costumer First Name ],
  c.LastName AS "Costumer Last Name",
  c.Email AS EMAIL
FROM 
  Customer AS c
ORDER BY
  -- LastName ASC
    c.FirstName ASC, c.LastName DESC
LIMIT 10;
	

  
/*
Created By: Luis Y. Rivera-Rivera
Create Date: 1/7/2026 
DESCRIPTION: Playing with String Functions. Create a Mailing list of US Customers
*/

SELECT 
  FirstName,
  LastName,
  FirstName || ' ' || LastName || ', ' || Address || ', ' || City || ' ' || State || ' ' || PostalCode AS [Mailing Address], -- concatenate fields with double pipe
  length(PostalCode),
  substr(PostalCode, 1, 5) AS [5 Digit postal code],  -- keep characters 1-5 of PostalCode field
  upper(FirstName) AS [First name All caps],
  lower(LastName) AS [Last name ALL lower]
FROM Customer
WHERE Country == "USA"
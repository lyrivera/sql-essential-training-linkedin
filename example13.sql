/*
Created By: Luis Y. Rivera-Rivera
Create Date: 1/6/2026 
DESCRIPTION: Create a table that contains costumer and invoice information of each costumer
*/
SELECT 
--   *    -- select all fields from Invoice
  c.LastName,
  c.FirstName,
  i.InvoiceId,
  i.InvoiceDate,
  c.CustomerId,
  i.total
FROM Invoice AS  i -- alias for improved readability
INNER JOIN Customer AS c -- Select table to Join (INNER join only returns matching records)
ON c.CustomerId = i.CustomerId -- need to use dot notation
ORDER By c.CustomerId
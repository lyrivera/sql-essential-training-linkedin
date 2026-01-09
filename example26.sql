/*
Created By: Luis Y. Rivera-Rivera
Create Date: 1/7/2026 
DESCRIPTION: returning multiple values from a subquery
*/

SELECT
  InvoiceDate,
  BillingAddress,
  BillingCity,
  InvoiceId
FROM
  Invoice
WHERE
/*
The line below will only return the dates for these specific InvoiceId
not all the records for the dates. For that wee need a nested subquery 
to extract the dates associated with these Invoices
*/
--   InvoiceId IN (251, 252, 254) 
  InvoiceDate IN 
(SELECT    
  InvoiceDate
FROM Invoice
Where
  InvoiceId IN (251, 252, 254))
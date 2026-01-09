/*
Created By: Luis Y. Rivera-Rivera
Create Date: 1/6/2026 
DESCRIPTION1: How many invoices were billed on 2010-05-22 00:00:00?
DESCRIPTION2: How many invoices were billed after 2010-05-22 00:00:00 and have a total of less than 3:00?
DESCRIPTION3: Get all invoices who's billing city starts with P or D
*/

-- The % wild card means we don't care about the rest of the content

SELECT InvoiceDate, BillingAddress, BillingCity, total
FROM Invoice
-- WHERE InvoiceDate = '2010-05-22 00:00:00' -- query 1: treat date as text or
-- WHERE DATE(InvoiceDate) = '2010-05-22' -- query 1 alt: use DATE function to remove time component
-- WHERE Date(InvoiceDate) > '2010-05-22' AND total < 3.00  --  query 2
WHERE BillingCity LIKE 'P%' OR BillingCity LIKE 'D%' -- query3 
ORDER BY InvoiceDate

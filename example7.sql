/*
Created By: Luis Y. Rivera-Rivera
Create Date: 1/6/2026 
DESCRIPTION1: How many invoices were billed in cities that start with Bs?
DESCRIPTION2: How many invoices were billed in cities that that have a B anywhere?
*/

-- The % wild card means we don't care about the rest of the content
SELECT InvoiceDate, BillingAddress, BillingCity, total
FROM Invoice
-- WHERE BillingCity LIKE 'B%'  -- query # 1: cities that start with B
WHERE BillingCity LIKE '%B%'   -- query # 2: cities with a B anywhere, ignore anything before and after B (case insensitive)
ORDER BY InvoiceDate

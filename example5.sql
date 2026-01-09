/*
Created By: Luis Y. Rivera-Rivera
Create Date: 1/6/2026 
DESCRIPTION: How many invoices were billed to Brussels?
*/

SELECT InvoiceDate, BillingAddress, BillingCity, total
FROM Invoice
WHERE BillingCity = 'Brussels'  -- Note: when filtering text data, it must be enclosed in quotes but aliasing does not requires it
ORDER BY InvoiceDate

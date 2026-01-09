/*
Created By: Luis Y. Rivera-Rivera
Create Date: 1/6/2026 
Description: Code Challenge: Categorize tracks by price
*/
SELECT
  t.Name AS 'Track Name',
  t.Composer,
  t.UnitPrice AS 'Price',
  CASE
    WHEN UnitPrice < 1.00 THEN 'Budget'
    WHEN UnitPrice BETWEEN 1.00 AND 1.49 THEN 'Regular'
    WHEN UnitPrice BETWEEN 1.50 AND 1.99 THEN 'Premium'
    ELSE 'Exclusive'
  END AS PriceCategory
FROM Track as t
ORDER BY t.UnitPrice
/*
Created By: Luis Y. Rivera-Rivera
Create Date: 1/7/2026 
DESCRIPTION: Subqueries in the SELECT clause | How is each city performing against the global sales average?
*/

SELECT
  BillingCity,
  ROUND(AVG(total),2) AS [City Average],
  ( SELECT ROUND(AVG(total),2) FROM Invoice ) AS [Global Average]
FROM 
   Invoice
GROUP By
   BillingCity
-- HAVING 
--    ROUND(AVG(total),2) < ( SELECT ROUND(AVG(total),2) FROM Invoice )  -- this HAVING statement selects only cities underperforming
ORDER BY
  BillingCity

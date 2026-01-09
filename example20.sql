/*
Created By: Luis Y. Rivera-Rivera
Create Date: 1/7/2026 
DESCRIPTION1: Grouping in SQL | What are the average Invoice totals by City?
DESCRIPTION2: Grouping in SQL | What are the average Invoice for cities that start with L only?
DESCRIPTION3: Grouping in SQL | What are the average Invoice totals > $5.00?
*/

SELECT
  BillingCity,
  ROUND(AVG(total),2) AS Average
FROM
  Invoice
-- WHERE
--   BillingCity LIKE 'L%' -- query 2
--   AVG(total) > 5.00  -- query 3 | this will error out, cannot create filter conditions based on aggregate functions, need the HAVING clause
GROUP BY
  BillingCity -- query 1 | group by non-aggregated fields
HAVING
  AVG(total) > 5.00 -- query 3
ORDER BY
  BillingCity
 
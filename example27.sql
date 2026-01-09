/*
Created By: Luis Y. Rivera-Rivera
Create Date: 1/8/2026 
DESCRIPTION: Subqueries and DISTINCT | Which tracks are not selling?
*/

/*
Track sales are stored in the InvoiceLine table (only sold tracks).
Find all unique TrackIds in InvoiceLine  via a subquery and then find
all the tracks in Track table that are not in the subquery result.
*/
SELECT
  TrackId,
  Composer,
  Name
FROM
  Track
WHERE 
   TrackId NOT IN
(SELECT
  DISTINCT
  TrackId
FROM
  InvoiceLine
ORDER BY
  TrackId)

/*
Created By: Luis Y. Rivera-Rivera
Create Date: 1/8/2026 
DESCRIPTION: Playing with Views
*/

CREATE VIEW V_AvgTotal AS  --- by convention start View names with V_
SELECT
  round(avg(total),2) AS [Total average]
from Invoice
-- Compare each months sales with the same month in the previous year

WITH MonthlySales AS
(
SELECT
YEAR(OrderDate) AS SalesYear,
MONTH(OrderDate) AS SalesMonth,
SUM(Sales) as MonthlySales
FROM vwSales
GROUP BY YEAR(OrderDate),
		MONTH(OrderDate)
),
 PreviousYearSales as
(
SELECT 
SalesYear,
SalesMonth,
MonthlySales,
LAG(MonthlySales,12) OVER(ORDER BY SalesYear, SalesMonth) AS PreviousYearSales
FROM MonthlySales

)

SELECT
SalesYear,
SalesMonth,
MonthlySales,
PreviousYearSales,
MonthlySales - PreviousYearSales AS Growth,
ROUND((MonthlySales - PreviousYearSales)*100.0/NULLIF(PreviousYearSales,0),2) AS GrowthPercent
FROM PreviousYearSales
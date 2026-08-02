--show me the monthlsales,previous months Sales, and month over month growth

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
 PreviousMonthSales as
(
SELECT 
SalesYear,
SalesMonth,
MonthlySales,
LAG(MonthlySales) OVER(ORDER BY SalesYear, SalesMonth) AS PreviousMonthlySales
FROM MonthlySales

)

SELECT
SalesYear,
SalesMonth,
MonthlySales,
PreviousMonthlySales,
MonthlySales - PreviousMonthlySales AS Growth,
ROUND((MonthlySales - PreviousMonthlySales)*100.0/PreviousMonthlySales,2) AS GrowthPercent
FROM PreviousMonthSales

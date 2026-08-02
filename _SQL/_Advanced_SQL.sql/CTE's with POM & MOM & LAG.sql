
--find monthly sales and previous monthlty sales

WITH MonthlySales AS
(
SELECT
YEAR(OrderDate) AS SalesYear,
MONTH(OrderDate) AS SalesMonth,
SUM(Sales) as MonthlySales
FROM vwSales
GROUP BY YEAR(OrderDate),
		MONTH(OrderDate)
)
SELECT 
SalesYear,
SalesMonth,
MonthlySales,
LAG(MonthlySales) OVER(ORDER BY SalesYear, SalesMonth) AS PreviousMonthlySales
FROM MonthlySales;

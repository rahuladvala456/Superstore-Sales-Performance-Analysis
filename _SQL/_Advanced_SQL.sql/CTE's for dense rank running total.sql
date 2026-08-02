--- CTE's 

WITH CustomerSales AS 
(
SELECT
CustomerName,
SUM(Sales) as TotalSales
FROM vwSales
GROUP BY CustomerName
)


SELECT
CustomerName,
TotalSales,
DENSE_RANk() OVER (ORDER BY TotalSales DESC) AS SalesRank
FROM CustomerSales


WITH MonthlySales AS
(
SELECT
YEAR(OrderDate) as SalesYear,
MONTH(OrderDate) as SalesMonth,
SUM(Sales) as MonthlySales
FROM vwSales
GROUP BY YEAR(OrderDate),
		MONTH(OrderDate)
)

SELECT
SalesYear,
SalesMonth,
SUM(MonthlySales) OVER( ORDER BY SalesYear, SalesMonth) as RunningTotal
FROM MonthlySales















--Creating veiws

CREATE VIEW  vwRegionalPerformance AS 
SELECT
Region,
SUM(Sales) AS TotalSales,
SUM(Profit) AS TotalProfit
FROM vwSales
GROUP BY Region


SELECT*
FROM vwRegionalPerformance
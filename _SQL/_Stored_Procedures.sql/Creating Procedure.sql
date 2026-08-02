--Creating Procedures


CREATE PROCEDURE GetRegionalSales
AS
BEGIN
SELECT
Region,
SUM(Sales) as TotalSales,
SUM(Profit) as TotalProfit
FROM vwSales
GROUP BY Region;
END;


EXEC GetRegionalSales
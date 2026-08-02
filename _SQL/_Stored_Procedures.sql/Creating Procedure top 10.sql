--CREATING PROCEDURE
--top 10 Customers

CREATE PROCEDURE GetTop10Customerss AS
BEGIN
SELECT TOP 10
CustomerName,
SUM(Sales) AS TotalSales
FROM vwSales
GROUP BY CustomerName
ORDER BY TotalSales DESC;
END;


EXEC GetTop10Customerss


SELECT * FROM vwPeople

--Dupllicate Checks


SELECT *
FROM OrdersClean
WHERE OrderID = 'US-2023-150119'
AND ProductID = 'FUR-CH-10002965';





WITH DuplicateCTE AS
(
    SELECT *,
           ROW_NUMBER() OVER (
               PARTITION BY
                   OrderID,
                   ProductID,
                   OrderDate,
                   ShipDate,
                   CustomerID,
                   CustomerName,
                   Segment,
                   Country,
                   City,
                   State,
                   PostalCode,
                   Region,
                   Category,
                   SubCategory,
                   ProductName,
                   Sales,
                   Quantity,
                   Discount,
                   Profit
               ORDER BY RowID
           ) AS RN
    FROM OrdersClean
)
SELECT *
FROM DuplicateCTE
WHERE RN > 1;



WITH DuplicateCTE AS
(
    SELECT *,
           ROW_NUMBER() OVER (
               PARTITION BY
                   OrderID,
                   ProductID,
                   OrderDate,
                   ShipDate,
                   CustomerID,
                   CustomerName,
                   Segment,
                   Country,
                   City,
                   State,
                   PostalCode,
                   Region,
                   Category,
                   SubCategory,
                   ProductName,
                   Sales,
                   Quantity,
                   Discount,
                   Profit
               ORDER BY RowID
           ) AS RN
    FROM OrdersClean
)
DELETE
FROM DuplicateCTE
WHERE RN > 1;



SELECT COUNT(*)
FROM OrdersClean;
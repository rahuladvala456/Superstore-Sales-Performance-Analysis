
-- Creating views from main table

CREATE VIEW vwSales AS
SELECT * 
FROM OrdersClean;

CREATE VIEW vwReturns AS
SELECT * 
FROM ReturnsClean;

CREATE VIEW vwPeople AS
SELECT * 
FROM PeopleClean;
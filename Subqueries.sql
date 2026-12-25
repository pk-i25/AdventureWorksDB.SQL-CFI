--Creating dynamic results using subqueires. 
SELECT
InvoiceLineNumber,
OrderDate,
SalesAmount,
ProductName,
ProductSubcategory

FROM VWOrdersALL
WHERE OrderDate = (SELECT MAX(OrderDate) FROM VWOrdersALL)
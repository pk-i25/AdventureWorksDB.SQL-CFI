--Query returns top 5 best selling products from the North American territory as well as the quantity sold and total sales amounts of all those products.
	--All tables in the AdventureWorksDW.
SELECT TOP 5 
    EnglishProductName AS Name,
    SUM(fs.OrderQuantity) AS Units,
    SUM(fs.SalesAmount) AS Revenue
FROM FactInternetSales AS fs
INNER JOIN DimProduct AS dp  
ON  fs.ProductKey = dp.ProductKey
INNER JOIN DimSalesTerritory AS dst  
ON fs.SalesTerritoryKey = dst.SalesTerritoryKey
WHERE dst.SalesTerritoryCountry = N'North America'
GROUP BY EnglishProductName



SELECT TOP 5
    dp.EnglishProductName AS Name,
    SUM(fs.OrderQuantity) AS Units,
    SUM(fs.SalesAmount) AS Revenue
FROM FactInternetSales AS fs
INNER JOIN DimProduct AS dp
    ON fs.ProductKey = dp.ProductKey
INNER JOIN DimSalesTerritory AS dst
    ON fs.SalesTerritoryKey = dst.SalesTerritoryKey
WHERE dst.SalesTerritoryGroup = N'North America'
GROUP BY dp.EnglishProductName
ORDER BY Revenue DESC;

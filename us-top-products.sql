SELECT TOP 5
    dp.EnglishProductName AS Name,
    dp.[Status],
    SUM(fs.SalesAmount) AS TotalSales,
    dst.SalesTerritoryCountry,
    dcy.CurrencyName AS Currency
FROM FactInternetSales AS fs
INNER JOIN DimProduct AS dp
    ON fs.ProductKey = dp.ProductKey
INNER JOIN DimProductSubcategory AS dpsc
    ON dp.ProductSubcategoryKey = dpsc.ProductSubcategoryKey
INNER JOIN DimSalesTerritory AS dst
    ON fs.SalesTerritoryKey = dst.SalesTerritoryKey
INNER JOIN DimCurrency AS dcy
    ON fs.CurrencyKey = dcy.CurrencyKey
WHERE dst.SalesTerritoryCountry = 'United States'
    AND dcy.CurrencyName = 'US Dollar'
    AND dp.[Status] = 'Current'
GROUP BY dp.EnglishProductName, dp.[Status], dst.SalesTerritoryCountry, dcy.CurrencyName
ORDER BY TotalSales DESC;

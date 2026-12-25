SELECT
    dp.EnglishProductName,
    dp.Color,
    SUM(fs.SalesAmount) AS TotalRevenue,
    dp.[Status],
    ISNULL(dp.Size, 0) AS Size
FROM FactInternetSales AS fs
INNER JOIN DimProduct AS dp
    ON fs.ProductKey = dp.ProductKey
WHERE dp.[Status] = N'Current'
GROUP BY dp.EnglishProductName, dp.Color, dp.[Status], dp.Size
ORDER BY TotalRevenue DESC;

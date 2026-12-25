SELECT
    Region,
    ProductCategory,
    SUM(SalesAmount) AS TotalSales
FROM vwOrdersALL
GROUP BY CUBE (Region, ProductCategory)
ORDER BY TotalSales DESC;

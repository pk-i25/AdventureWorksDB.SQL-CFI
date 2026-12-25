--Basic example of using the CUBE function to group region and product category whilst returning both subtotals and totals. 
SELECT 
    Region,
    ProductCategory,
    SUM(SalesAmount) AS TotalSales

FROM vwOrdersALL
GROUP BY CUBE(Region,ProductCategory)
ORDER BY TotalSales Desc;

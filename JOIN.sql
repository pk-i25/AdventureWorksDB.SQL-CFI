--Uses Inner Join to pull rows from FactInternetSales and DimProduct.
	--Sets results to be matches in rows from both tables with matching ProductKey
	-- Returns product name, color, salesamount, and Statusk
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
GROUP BY
    dp.EnglishProductName,
    dp.Color,
    dp.[Status],
    dp.Size
ORDER BY TotalRevenue DESC;

--Using join to link columns from multiple table in one query
	--Uses Inner join to pull colums from table FactInternetSales, FactInternetSalesReason, and DimSalesReason.
SELECT 
fs.SalesOrderNumber AS InvoiceNumber,
dsR.SalesReasonReasonType AS SaleReason

FROM FactInternetSales AS fs
    INNER JOIN FactInternetSalesReason AS fsr   
    ON fs.SalesOrderNumber = fsr.SalesOrderNumber
    INNER JOIN DimSalesReason AS dsr  
    ON fsr.SalesReasonKey = dsr.SalesReasonKey

WHERE dsR.SalesReasonReasonType IN ('Promotion', 'Marketing')
GROUP BY fs.SalesOrderNumber, dsR.SalesReasonReasonType
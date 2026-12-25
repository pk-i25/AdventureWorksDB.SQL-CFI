SELECT
    fs.SalesOrderNumber AS InvoiceNumber,
    dsr.SalesReasonReasonType AS SaleReason
FROM FactInternetSales AS fs
INNER JOIN FactInternetSalesReason AS fsr
    ON fs.SalesOrderNumber = fsr.SalesOrderNumber
INNER JOIN DimSalesReason AS dsr
    ON fsr.SalesReasonKey = dsr.SalesReasonKey
WHERE dsr.SalesReasonReasonType IN ('Promotion', 'Marketing')
GROUP BY fs.SalesOrderNumber, dsr.SalesReasonReasonType;

--Sales and promo summary from FactInternetSales
SELECT
    fs.SalesOrderNumber AS OrderNumber,
    fs.SalesOrderLineNumber AS OrderLineNumber,
    fs.TaxAmt AS Taxes,
    fs.OrderDate AS Date,
    fs.Freight AS Freight,
    fs.OrderQuantity AS Quantity,
    dp.EnglishProductName,
    dpsc.EnglishProductSubcategoryName AS SubCategory,
    dpc.EnglishProductCategoryName AS ProductCategory,
    dst.SalesTerritoryCountry AS Country,
    dst.SalesTerritoryRegion AS Region,
    dcy.CurrencyName AS Currency

FROM FactInternetSales AS fs
    INNER JOIN DimProduct AS dp
        ON fs.ProductKey = dp.ProductKey
    INNER JOIN DimProductSubcategory AS dpsc
        ON dp.ProductSubcategoryKey = dpsc.ProductSubcategoryKey
    INNER JOIN DimProductCategory AS dpc
        ON dpsc.ProductCategoryKey = dpc.ProductCategoryKey
    INNER JOIN DimSalesTerritory AS dst
        ON fs.SalesTerritoryKey = dst.SalesTerritoryKey
    INNER JOIN DimCurrency AS dcy
        ON fs.CurrencyKey = dcy.CurrencyKey
    AND YEAR(fs.OrderDate) IN (2012, 2013)

UNION

--Sales and promo summary from resellers, combined into one query using UNION. 
SELECT
    fs.SalesOrderNumber AS OrderNumber,
    fs.SalesOrderLineNumber AS OrderLineNumber,
    fs.TaxAmt AS Taxes,
    fs.OrderDate AS Date,
    fs.Freight AS Freight,
    fs.OrderQuantity AS Quantity,
    dp.EnglishProductName,
    dpsc.EnglishProductSubcategoryName AS SubCategory,
    dpc.EnglishProductCategoryName AS ProductCategory,
    dst.SalesTerritoryCountry AS Country,
    dst.SalesTerritoryRegion AS Region,
    dcy.CurrencyName AS Currency

FROM FactResellerSales AS fs
    INNER JOIN DimProduct AS dp
        ON fs.ProductKey = dp.ProductKey
    INNER JOIN DimProductSubcategory AS dpsc
        ON dp.ProductSubcategoryKey = dpsc.ProductSubcategoryKey
    INNER JOIN DimProductCategory AS dpc
        ON dpsc.ProductCategoryKey = dpc.ProductCategoryKey
    INNER JOIN DimSalesTerritory AS dst
        ON fs.SalesTerritoryKey = dst.SalesTerritoryKey
    INNER JOIN DimCurrency AS dcy
        ON fs.CurrencyKey = dcy.CurrencyKey
    AND YEAR(fs.OrderDate) IN (2012, 2013)


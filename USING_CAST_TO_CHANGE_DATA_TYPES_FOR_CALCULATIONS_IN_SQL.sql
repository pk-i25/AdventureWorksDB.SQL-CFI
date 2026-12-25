--Using CAST to change ReorderPoint ane SafetyStockLevel to decimals, to compute %OfSafetyStock column. 
--The ORDERBY clause at the bottom puts the query result in DESC by %OfSafetyStock. (Written in the OrderBy clause as 
--CAST(ReorderPoint AS DECIMAL(8,4)) / CAST(SafetyStockLevel AS DECIMAL(8,4))

SELECT
    CASE
        WHEN EnglishProductName = 'Blade' THEN 'Blade'
        ELSE 'Internal Combustion Engine'
    END AS ProductCategory,
    CAST(ReorderPoint AS DECIMAL(8,4)) / CAST(SafetyStockLevel AS DECIMAL(8,4)) AS [%OfSafetyStock]
FROM DimProduct
WHERE [STATUS] = 'Current'
GROUP BY
    CASE
        WHEN EnglishProductName = 'Blade' THEN 'Blade'
        ELSE 'Internal Combustion Engine'
    END,
    ReorderPoint,
    SafetyStockLevel
ORDER BY CAST(ReorderPoint AS DECIMAL(8,4)) / CAST(SafetyStockLevel AS DECIMAL(8,4)) DESC;
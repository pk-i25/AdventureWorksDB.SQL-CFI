SELECT
    EnglishProductName,
    EnglishDescription,
    ProductKey,
    ProductAlternateKey,
    CONCAT(EnglishProductName, ' - ', EnglishDescription) AS ProductInfo,
    LEN(EnglishProductName) AS NameLength,
    UPPER(EnglishProductName) AS UpperProductName,
    LOWER(EnglishProductName) AS LowerProductName,
    REPLACE(EnglishProductName, 'Front', 'Ultra Durable Front') AS ReplacedProductName,
    LEFT(ProductAlternateKey, 2) AS ShortProductAlternateKey,
    RIGHT(ProductAlternateKey, LEN(ProductAlternateKey) - 3) AS RemainingProductAlternateKey
FROM DimProduct
WHERE ProductKey = 555;

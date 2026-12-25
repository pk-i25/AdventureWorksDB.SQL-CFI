SELECT TOP 35
    FirstName,
    COALESCE(MiddleName, 'N/A',) AS MiddleName,
    LastName,
    EmailAddress,
    Phone,
    AddressLine1,
    YearlyIncome,
    CASE
        WHEN YearlyIncome < 100000 THEN 'Low Income'
        WHEN YearlyIncome BETWEEN 110000 AND 200000 THEN 'Middle Income'
        ELSE 'High Income'
    END AS SocialClass
FROM DimCustomer
WHERE CASE
        WHEN YearlyIncome < 100000 THEN 'Low Income'
        WHEN YearlyIncome BETWEEN 110000 AND 200000 THEN 'Middle Income'
        ELSE 'High Income'
    END = 'High Income'
ORDER BY YearlyIncome DESC, SocialClass DESC;

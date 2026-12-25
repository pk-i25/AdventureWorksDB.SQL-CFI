SELECT TOP 35
    FirstName,
    LastName,
    EmailAddress,
    Phone,
    AddressLine1,
    YearlyIncome,
    CASE
        WHEN YearlyIncome < 100000 THEN 'Low Income'
        WHEN YearlyIncome < 150000 THEN 'Middle Income'
        ELSE 'High Income'
    END AS SocialClass
FROM DimCustomer
WHERE YearlyIncome BETWEEN 100000 AND 150000
ORDER BY YearlyIncome DESC;

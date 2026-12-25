--Basic use of a sub query SUM(SalesAmount)/(SELECT SUM(SalesAmount) FROM vwOrdersALL WHERE Country = N'United States' AND Source <> N'Web') to 
	--calculate the % total column 
SELECT
   Source AS Reseller,
   SUM(SalesAmount) AS Sales  
   SUM(SalesAmount)/(SELECT SUM(SalesAmount) FROM vwOrdersALL WHERE Country = N'United States' AND Source <> N'Web') AS PercentTotal
   
FROM vwOrdersALL
WHERE Country = N'United States' AND Source <> N'Web'
GROUP BY Source
ORDER BY Sales
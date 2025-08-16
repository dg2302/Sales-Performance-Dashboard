SELECT ProductCategory,
       ROUND(SUM(Profit) / SUM(TotalSales) * 100, 2) AS Profit_Margin_Percent
FROM sales_data
GROUP BY ProductCategory
ORDER BY Profit_Margin_Percent DESC;

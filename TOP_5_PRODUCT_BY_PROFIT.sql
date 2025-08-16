SELECT ProductCategory, SUM(Profit) AS Total_Profit
FROM sales_data
GROUP BY ProductCategory
ORDER BY Total_Profit DESC
LIMIT 5;

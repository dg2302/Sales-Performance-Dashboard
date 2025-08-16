WITH MonthlyRevenue AS (
    SELECT 
        DATE_FORMAT(OrderDate, '%Y-%m') AS Month,
        SUM(TotalSales) AS Total_Sales
    FROM sales_data
    GROUP BY Month
)
SELECT 
    Month,
    Total_Sales,
    LAG(Total_Sales) OVER (ORDER BY Month) AS Previous_Month_Sales,
    ROUND(
        ((Total_Sales - LAG(Total_Sales) OVER (ORDER BY Month)) / 
         LAG(Total_Sales) OVER (ORDER BY Month)) * 100, 2
    ) AS MoM_Growth_Percent
FROM MonthlyRevenue;

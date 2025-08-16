SELECT 
    DATE_FORMAT(OrderDate, '%Y-%m') AS Month,
    SUM(TotalSales) AS Monthly_Sales,
    SUM(SUM(TotalSales)) OVER (ORDER BY DATE_FORMAT(OrderDate, '%Y-%m')) AS Cumulative_Sales
FROM sales_data
GROUP BY Month
ORDER BY Month;

SELECT DATE_FORMAT(OrderDate, '%Y-%m') AS Month, 
       SUM(TotalSales) AS Total_Sales
FROM sales_data
GROUP BY Month
ORDER BY Month;

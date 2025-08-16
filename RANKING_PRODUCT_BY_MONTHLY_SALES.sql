WITH MonthlySales AS (
    SELECT 
        ProductCategory,
        DATE_FORMAT(OrderDate, '%Y-%m') AS Month,
        SUM(TotalSales) AS Monthly_Total
    FROM sales_data
    GROUP BY ProductCategory, Month
)
SELECT 
    Month,
    ProductCategory,
    Monthly_Total,
    RANK() OVER (PARTITION BY Month ORDER BY Monthly_Total DESC) AS Rank_In_Month
FROM MonthlySales
ORDER BY Month, Rank_In_Month;

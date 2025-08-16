WITH ProfitByRegion AS (
    SELECT 
        Region,
        ProductCategory,
        SUM(Profit) AS Total_Profit
    FROM sales_data
    GROUP BY Region, ProductCategory
)
SELECT *
FROM (
    SELECT *,
           ROW_NUMBER() OVER (PARTITION BY Region ORDER BY Total_Profit DESC) AS rn
    FROM ProfitByRegion
) t
WHERE rn = 1;

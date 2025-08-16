SELECT InventoryStatus, COUNT(*) AS Count
FROM sales_data
GROUP BY InventoryStatus;

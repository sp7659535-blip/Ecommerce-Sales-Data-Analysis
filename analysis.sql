SELECT 
    Category,
    ROUND(SUM(CAST(Sales AS FLOAT)), 2) AS Total_Sales,
    ROUND(SUM(CAST(Profit AS FLOAT)), 2) AS Total_Profit
FROM orders
GROUP BY Category
ORDER BY Total_Profit DESC;

SELECT 
    Region,
    COUNT(*) AS Order_Count,
    ROUND(SUM(CAST(Sales AS FLOAT)), 2) AS Total_Sales,
    ROUND(SUM(CAST(Profit AS FLOAT)), 2) AS Total_Profit
FROM orders
GROUP BY Region
ORDER BY Total_Profit DESC;

SELECT 
    "Sub-Category",
    ROUND(SUM(CAST(Sales AS FLOAT)), 2) AS Total_Sales,
    ROUND(SUM(CAST(Profit AS FLOAT)), 2) AS Total_Profit
FROM orders
GROUP BY "Sub-Category"
ORDER BY Total_Profit ASC
LIMIT 5;

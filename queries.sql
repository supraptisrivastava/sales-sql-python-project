
-- 1. Total Sales (Overall Revenue)
SELECT ROUND(SUM(Sales), 2) AS total_sales
FROM sales;

-- 2. Sales by Region
SELECT 
    Region, 
    ROUND(SUM(Sales), 2) AS region_sales
FROM sales
GROUP BY Region
ORDER BY region_sales DESC;

-- 3. Sales by Category
SELECT 
    Category, 
    ROUND(SUM(Sales), 2) AS category_sales
FROM sales
GROUP BY Category
ORDER BY category_sales DESC;

-- 4. Top 10 Products by Sales
SELECT 
    "Product Name", 
    ROUND(SUM(Sales), 2) AS product_sales
FROM sales
GROUP BY "Product Name"
ORDER BY product_sales DESC
LIMIT 10;

-- 5. Monthly Sales Trend
SELECT 
    strftime('%Y-%m', "Order Date") AS month,
    ROUND(SUM(Sales), 2) AS monthly_sales
FROM sales
GROUP BY month
ORDER BY month;

-- 6. Average Order Value
SELECT 
    ROUND(AVG(Sales), 2) AS avg_order_value
FROM sales;


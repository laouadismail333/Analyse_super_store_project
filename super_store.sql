
CREATE TABLE store(
	 category         VARCHAR(50),
    country          VARCHAR(50),
    discount         NUMERIC(5,2),
    market           VARCHAR(50),
    order_date       DATE,
    order_priority   VARCHAR(20),
    product_name     VARCHAR(100),
    profit           NUMERIC(12,2),
    quantity         INT,
    region           VARCHAR(50),
    sales            NUMERIC(12,2),
    segment          VARCHAR(50),
    ship_date        DATE,
    ship_mode        VARCHAR(50),
    shipping_cost    NUMERIC(12,2),
    sub_category     VARCHAR(50),
    year             INT,
    order_year       INT,
    order_month      INT,
    product_margin   NUMERIC(8,4)
);

SELECT * FROM store;

-- =========================================
-- 1) Total sales per category
-- Find the total sales for each product category, sorted descending.
SELECT  category,
		SUM(sales) as Total_sales
FROM store
GROUP BY category
ORDER BY Total_sales desc
; 

-- 2) Top 5 profitable sub-categories
-- List the top 5 sub-categories by total profit.

SELECT sub_category,
	   SUM(profit) as Total_profit	
FROM store
GROUP BY sub_category
ORDER BY Total_profit
LIMIT 5;

-- 3) Sales by country
-- Show total sales per country, sorted descending.
SELECT country,
	   SUM(sales) AS Total_sales
FROM store
GROUP BY country
Order BY Total_sales desc;

-- 4) Average discount per category
-- Calculate the average discount applied for each category.
SELECT category,
	   AVG(discount) as average_discount
FROM store
GROUP BY category
ORDER BY average_discount desc;

-- 5) Orders with loss
-- List all products that had negative profit (loss-making products), along with total loss.
SELECT product_name,
	   SUM(profit) as total_profit
from store 
GROUP BY product_name
HAVING SUM(profit) < 0
ORDER BY total_profit DESC
;

-- 6) Monthly sales trend
-- Show total sales grouped by year and month.
SELECT order_year AS year_trend,
	   order_month AS month_trend,
	   SUM(sales) AS total_sales
FROM store
GROUP BY year_trend,month_trend
ORDER BY year_trend,month_trend desc;

-- 7) What is the total profit for each customer segment, and which segment is the most profitable?
SELECT segment,
       SUM(profit) AS total_profit
FROM store
GROUP BY segment
ORDER BY total_profit DESC;

-- 8) Top 3 products per country by sales
-- For each country, show the top 3 products based on total sales.
-- Hint: Use ROW_NUMBER() or RANK() window function.
SELECT product_name, country, Total_sales
FROM(
SELECT product_name, 
	   country, 
	   SUM(sales) AS Total_sales,
	   ROW_NUMBER() OVER(partition BY country ORDER BY SUM(sales) DESC) AS RN
	   FROM store 
	   GROUP BY product_name, country
) AS T
WHERE RN <= 3
ORDER BY country, total_sales DESC;

-- 9) Profit margin analysis (Advanced)
-- Calculate profit margin (SUM(profit)/SUM(sales)) per category and rank 
-- categories from highest to lowest margin.
SELECT category,
	   ROUND((SUM(profit) / SUM(sales))::numeric,4) AS profit_margin
FROM store
GROUP BY category
ORDER BY profit_margin desc


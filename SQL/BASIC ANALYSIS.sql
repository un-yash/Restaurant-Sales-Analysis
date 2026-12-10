use restaurant_analytics;
-- basic analysis
SELECT * FROM restaurant_orders;

-- toal orders
SELECT COUNT(*) AS Total_orders
FROM restaurant_orders;

-- UNIQUE CUSTEMERS 
SELECT COUNT(DISTINCT customer_id) AS UNIQUE_CUSTOMER 
FROM restaurant_orders;

-- RESTAURANT COUNT
SELECT COUNT(DISTINCT restaurant_name) AS RESTAURANT_COUNT
FROM restaurant_orders;

-- City-wise Orders
SELECT city, COUNT(*) AS TOTAL_ORDERS
FROM restaurant_orders
group by city
order by total_orders DESC;

-- CUISINE WISE ORDERS
SELECT cuisine_type, COUNT(*) AS TOTAL_ORDERS
FROM restaurant_orders 
GROUP BY cuisine_type
ORDER BY TOTAL_ORDERS DESC;









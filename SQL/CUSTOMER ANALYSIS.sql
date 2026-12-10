-- CUSTOMER ANALYSIS
SELECT * FROM restaurant_orders;

-- top 10 Customers by Spending
SELECT
    Customer_ID,
    COUNT(*) AS Total_Orders,
    SUM(
        CAST(
            REGEXP_REPLACE(
                Total_Amount_INR,
                '[^0-9.]',
                ''
            ) AS DECIMAL(10,2)
        )
    ) AS Total_Spending
FROM restaurant_orders
WHERE Order_Status = 'Completed'
GROUP BY Customer_ID
ORDER BY Total_Spending DESC
LIMIT 10;

-- REPEAT CUSTOMERS
SELECT customer_ID, 
count(*) AS TOTAL_ORDERS
FROM restaurant_orders
GROUP BY Customer_ID
HAVING COUNT(*) > 1
ORDER BY TOTAL_ORDERS DESC;

-- Average Spending per Customer
SELECT CUSTOMER_ID , 
        ROUND(
        AVG(
            CAST(
                REGEXP_REPLACE(
                    Total_Amount_INR,
                    '[^0-9.]',
                    ''
                ) AS DECIMAL(10,2)
            )
        ), 2
    ) AS Average_Spending
FROM restaurant_orders
GROUP BY Customer_ID
ORDER BY Average_Spending DESC;

--
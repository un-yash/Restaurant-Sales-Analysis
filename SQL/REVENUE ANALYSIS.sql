-- Revenue Analysis

SELECT * FROM 
restaurant_orders;

-- HERE IN THIS TABLE OUR 'Total_Amount_INR' columns has datatype as 'TEXT' so rather than changing the whole datatypes we replace its data types in querys 

-- TOTAL REVENUE
SELECT
    SUM(
        CAST(
            REGEXP_REPLACE(Total_Amount_INR, '[^0-9.]', '')
            AS DECIMAL(10,2)
        )
    ) AS Total_Revenue
FROM restaurant_orders;

-- Average order values
SELECT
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
    ) AS Average_Order_Value_INR
FROM restaurant_orders
WHERE Order_Status = 'Completed';

-- revenue by restaurant 
SELECT
    Restaurant_Name,
    SUM(
        CAST(
            REGEXP_REPLACE(
                Total_Amount_INR,
                '[^0-9.]',
                ''
            ) AS DECIMAL(10,2)
        )
    ) AS Total_Revenue
FROM restaurant_orders
GROUP BY Restaurant_Name
ORDER BY Total_Revenue DESC;

-- Revenue by City
SELECT
    City,
    SUM(
        CAST(
            REGEXP_REPLACE(
                Total_Amount_INR,
                '[^0-9.]',
                ''
            ) AS DECIMAL(10,2)
        )
    ) AS Total_Revenue
FROM restaurant_orders
GROUP BY City
ORDER BY Total_Revenue DESC;

-- REVENUE BY CUISINE
SELECT
    Cuisine_Type,
    SUM(
        CAST(
            REGEXP_REPLACE(
                Total_Amount_INR,
                '[^0-9.]',
                ''
            ) AS DECIMAL(10,2)
        )
    ) AS Total_Revenue
FROM restaurant_orders
GROUP BY Cuisine_Type
ORDER BY Total_Revenue DESC;


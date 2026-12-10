-- PRODUCT PAYMENT ANALYSIS 

SELECT * FROM restaurant_orders;

-- MOST ORDERED FOOD ITEMS
SELECT Item_Name ,
	  SUM(Quantity) AS TOTAL_QUANTITY
      FROM restaurant_orders
      GROUP BY Item_Name
      ORDER BY TOTAL_QUANTITY DESC
      LIMIT 10;
      
-- Payment Method Distribution
SELECT Payment_Method ,
       COUNT(*) AS TOTAL_ORDERS
       FROM restaurant_orders
       GROUP BY Payment_Method
       ORDER BY TOTAL_ORDERS DESC;
       

-- ORDER STATUS ANALYSIS

SELECT Order_Status ,
	COUNT(*) AS TOTAL_ORDERS
    FROM restaurant_orders
    GROUP BY ORDER_STATUS;
    

-- AVERAGE DISCOUNT BY RESTAURANTS
SELECT Restaurant_name,
      AVG(Discount_Percent) AS AVERAGE_DISCOUNT
      FROM restaurant_orders
      GROUP BY Restaurant_Name
      ORDER BY AVERAGE_DISCOUNT DESC;
    

    
      

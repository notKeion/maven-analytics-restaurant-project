-- 1. View the order_details table. 
SELECT * FROM order_details;

-- 2. What is the date range of the table?
SELECT MAX(order_date), MIN(order_date) from order_details;

-- 3. How many orders were made within this date range? 
SELECT COUNT(DISTINCT order_id) from order_details;

-- 4. How many items were ordered within this date range?
SELECT COUNT(*) from order_details;

-- 5. Which orders had the most number of items?

SELECT order_id, COUNT(item_id) from order_details
GROUP BY order_id
ORDER BY count(item_id) DESC;

-- 6. How many orders had more than 12 items?

SELECT order_id, COUNT(item_id) as num_items 
from order_details
GROUP BY order_id
HAVING num_items>12
ORDER BY count(item_id) DESC;

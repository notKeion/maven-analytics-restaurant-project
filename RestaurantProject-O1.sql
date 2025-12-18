USE restaurant_db;

-- 1. View the menu_items table
SELECT * FROM menu_items;

-- 2. Find the number of items on the menu
SELECT COUNT(*) as "Total Number of Items" from menu_items;

-- 3. What are the least and most expensive items on the menu?
SELECT item_name, price as "Most Expensive item" from menu_items
ORDER BY price DESC
LIMIT 1;

SELECT item_name, price as "Least Expensive item" from menu_items
ORDER BY price ASC
LIMIT 1;


-- 4. How many italian dishes are on the menu?
SELECT COUNT(*) as "Number of Italian Dishes" from menu_items
WHERE category="Italian";

-- 5. What are the least and most expensive Italian dishes on the menu?
SELECT item_name, price as "Most Expensive item (Italian)" from menu_items
WHERE category="Italian"
ORDER BY price DESC
LIMIT 1;

SELECT item_name, price as "Least Expensive item (Italian)" from menu_items
WHERE category="Italian"
ORDER BY price ASC
LIMIT 1;

-- 6. How many dishes are in each category?
SELECT 
	category, 
	COUNT(*) as "Number of Dishes" 
from menu_items
GROUP BY category;

-- 7. What is the average dish price within each category?
SELECT 
	category, 
	AVG(price) as "Average Price" 
from menu_items
GROUP BY category;


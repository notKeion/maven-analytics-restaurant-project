
-- 1. Combine the menu_items and order_details tables into a single table
SELECT o.*, m.*
FROM order_details as o
LEFT JOIN menu_items as m
	ON m.menu_item_id=o.item_id;

-- 2. What were the least and most ordered items? What categories were they in?
SELECT m.item_name, m.category, COUNT(o.order_id) 
FROM order_details as o
LEFT JOIN menu_items as m
	ON m.menu_item_id=o.item_id
GROUP BY m.item_name, m.category
ORDER BY COUNT(o.order_id) DESC
LIMIT 1;

SELECT m.item_name, m.category, COUNT(o.order_id) 
FROM order_details as o
LEFT JOIN menu_items as m
	ON m.menu_item_id=o.item_id
GROUP BY m.item_name, m.category
ORDER BY COUNT(o.order_id) ASC
LIMIT 1;

-- 3. What were the top 5 orders that spent the most money? id=440

SELECT o.order_id, SUM(m.price) as total from order_details as o
LEFT JOIN menu_items as m
ON o.item_id = m.menu_item_id
GROUP BY o.order_id
ORDER BY total DESC
LIMIT 5;



-- 4. View the details of the highest spend order. Which specific items were purchased?
SELECT *, m.* from order_details
LEFT JOIN menu_items as m
ON item_id=m.menu_item_id
where order_id=440;


-- 5. BONUS: View the details of the top 5 highest spend orders
SELECT od.*, m.*
FROM order_details od
JOIN menu_items m
  ON od.item_id = m.menu_item_id
JOIN (
  SELECT o.order_id
  FROM order_details o
  JOIN menu_items m2
    ON o.item_id = m2.menu_item_id
  GROUP BY o.order_id
  ORDER BY SUM(m2.price) DESC
  LIMIT 5
) top_orders
  ON od.order_id = top_orders.order_id
ORDER BY od.order_id;

-- 6. How much was the 
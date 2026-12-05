-- How many loyalty account holders are there in each tier? Show the tier and the count.

--SELECT tier,
       --COUNT(account_id)
--FROM loyalty_accounts
--GROUP BY tier;

-- Show each order's ID next to the name of the restaurant it came from.

--SELECT o.order_id,
       --r.name
--FROM orders AS o
--INNER JOIN restaurants AS r
--ON o.restaurant_id = r.restaurant_id
--GROUP BY r.name;

-- Show each menu item's name next to its restaurant's name.

--ELECT *
--FROM menu_items AS m
--INNER JOIN restaurants AS r
--ON m.restaurant_id = r.restaurant_id;

-- Show each loyalty account's tier next to the customer's name.

--SELECT l.tier,
       --c.name
--FROM loyalty_accounts AS l
--INNER JOIN customers AS c
--ON l.customer_id = c.customer_id;

-- List all orders from Italian restaurants, newest first.

--SELECT o.order_id
--FROM orders AS o
--INNER JOIN restaurants AS r
--ON o.restaurant_id = r.restaurant_id
--WHERE r.cuisine = 'Italian'
--ORDER BY o.order_time ASC;

-- Show every reward transaction with the reward's name instead of its ID.

--SELECT l.order_id,
       --r.name,
       --l.points_cost
--FROM reward_transactions AS l
--INNER JOIN rewards AS r
--ON l.reward_id = r.reward_id;

-- How many menu items does each restaurant offer? Show the restaurant's name.

--SELECT COUNT(m.item_id),
       --r.name
--FROM menu_items AS m
--INNER JOIN restaurants AS r
--ON m.restaurant_id = r.restaurant_id
--GROUP BY r.name;

-- How many orders has each driver delivered? Show the driver's name, busiest first.

--SELECT COUNT(o.order_id),
       --d.name
--FROM orders AS o
--INNER JOIN drivers AS d
--ON o.driver_id = d.driver_id
--GROUP BY d.name
--ORDER BY COUNT(o.order_id) DESC;

-- Which reward has been used the most? Show its name.

--SELECT r.name,
       --MAX(t.order_id)
--FROM rewards AS r
--INNER JOIN reward_transactions AS t
--ON r.reward_id = t.reward_id;

-- Challenge: What is the average rating of reviews for each restaurant? Show the restaurant's name, rounded to 1 decimal place.

--SELECT ROUND(AVG(re.rating),1),
       --r.name
--FROM reviews AS re
--INNER JOIN orders AS o
--ON re.order_id = o.order_id
--INNER JOIN restaurants AS r
--ON o.restaurant_id = r.restaurant_id
--GROUP BY r.name;
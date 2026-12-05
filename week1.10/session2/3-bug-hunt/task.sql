-- To un-comment the later tasks remove /* and */.


-- 1

--SELECT o.restaurant_id, r.name
--FROM orders AS o
--JOIN restaurants AS r
--ON o.restaurant_id = r.restaurant_id;


-- 2

--SELECT o.order_id, d.name
--FROM orders AS o
--JOIN drivers AS d
--ON o.customer_id = d.driver_id;


-- 3

--SELECT o.order_id, c.name
--FROM orders AS o
--INNER JOIN customers AS c
--ON o.customer_id = c.customer_id;

-- 4

--SELECT o.order_id, m.name
--FROM order_items AS o
--INNER JOIN menu_items AS m
--ON o.item_id = m.item_id;

-- 5

SELECT r.name, COUNT(*)
FROM orders AS o
INNER JOIN restaurants AS r
ON o.restaurant_id = r.restaurant_id;


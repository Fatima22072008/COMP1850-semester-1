-- Email 1

--SELECT restaurant_id,
       --m.name
--FROM order_items AS o
--RIGHT JOIN menu_items AS m
--ON o.item_id = m.item_id
--WHERE o.item_id IS NULL;

-- Email 2

--SELECT o.order_id,
       --o.customer_id
--FROM orders AS o
--RIGHT JOIN reviews AS r
--ON o.order_id = r.order_id
--WHERE comment IS NULL;

-- Email 3

--SELECT c.name,
       --c.email
--FROM customers AS c
--LEFT JOIN loyalty_accounts AS la
--ON c.customer_id = la.customer_id
--WHERE la.date_created IS NULL;

-- Email 4

--SELECT COUNT(o.order_id),
       --r.name
--FROM orders AS o
--RIGHT JOIN restaurants AS r
--ON o.restaurant_id = r.restaurant_id
--GROUP BY r.name
--ORDER BY COUNT(o.order_id) DESC;

-- Email 5

--SELECT COUNT(m.item_id),
       --r.name
--FROM menu_items AS m
--LEFT JOIN restaurants AS r
--ON m.restaurant_id = r.restaurant_id
--GROUP BY r.name
--ORDER BY COUNT(m.item_id) ASC;

-- Email 6

--SELECT one.customer_id,
       --two.referred_by
--FROM customers AS one
--LEFT JOIN customers AS two
--ON one.customer_id = two.customer_id;

-- Email 7

--SELECT COUNT(o.order_id),
       --d.name
--FROM orders AS o
--RIGHT JOIN drivers AS d
--ON o.driver_id = d.driver_id
--WHERE status = 'delivered'
--GROUP BY d.name
--ORDER BY COUNT(o.order_id) DESC;

-- Email 8

--SELECT COUNT(re.review_id),
       --r.name
--FROM reviews AS re
--RIGHT JOIN orders AS o
--ON o.order_id = re.order_id
--RIGHT JOIN restaurants AS r
--ON r.restaurant_id = o.restaurant_id
--WHERE COUNT(re.review_id) = 0;


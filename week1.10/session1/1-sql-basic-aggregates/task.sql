
-- this is the number of restaurants in the leeds eats database
--SELECT COUNT(restaurant_id)
--FROM restaurants;

-- this is the most expesnive item's price and the least expesnive item
--SELECT MAX(price),
       --MIN(price)
--FROM menu_items;

-- this retrieves the average rating of an order
--SELECT ROUND(AVG(rating), 2) AS AverageRating
--FROM reviews;

-- the number of vegetarian menu items
--SELECT COUNT(is_vegetarian) AS number_of_vegetarian_items
--FROM menu_items
--WHERE is_vegetarian = 1;

-- the total delivery fees charged by leeds eats
--SELECT ROUND(SUM(delivery_fee), 2) AS total_delivery_fee
--FROM orders;

-- 6 (the number of orders played in november 2026)
--SELECT COUNT(order_id) AS orders_2026
--FROM orders
--WHERE order_time LIKE '2026-11%';

--7 it won't produce the same output because one is counting everything in the database and the other is for a column

--8 selects the different kinds of cusinies
--SELECT DISTINCT COUNT(cuisine) AS types_of_cuisine
--FROM restaurants;
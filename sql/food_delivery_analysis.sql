create database food_delivery_db;
USE food_delivery_db;

RENAME TABLE zomato_orders TO orders;
RENAME TABLE zomato_restaurants TO restaurants;

ALTER TABLE orders
RENAME COLUMN `ï»¿order_id` TO order_id;

ALTER TABLE restaurants
RENAME COLUMN `ï»¿restaurant_id` TO restaurant_id;

SELECT COUNT(*) AS total_orders FROM orders;
SELECT COUNT(*) AS total_restaurants FROM restaurants;

-- Query 1: Overall KPI
SELECT
    COUNT(*) AS total_orders,
    ROUND(SUM(total_cost), 2) AS total_order_value_inr,
    ROUND(AVG(total_cost), 2) AS average_order_value_inr,
    ROUND(AVG(delivery_time), 2) AS avg_delivery_time_min,
    ROUND(AVG(customer_rating), 2) AS avg_customer_rating
FROM orders;

-- Query 2: City-wise analysis
SELECT
    r.city,
    COUNT(*) AS orders,
    ROUND(SUM(o.total_cost), 2) AS total_order_value_inr,
    ROUND(AVG(o.total_cost), 2) AS average_order_value_inr,
    ROUND(AVG(o.customer_rating), 2) AS avg_customer_rating
FROM orders o
JOIN restaurants r
    ON o.restaurant_id = r.restaurant_id
GROUP BY r.city
ORDER BY orders DESC;

-- Query 3: Cuisine-wise analysis
SELECT
    r.cuisine,
    COUNT(*) AS orders,
    ROUND(SUM(o.total_cost), 2) AS total_order_value_inr,
    ROUND(AVG(o.total_cost), 2) AS average_order_value_inr,
    ROUND(AVG(o.item_count), 2) AS avg_items_per_order,
    ROUND(AVG(o.customer_rating), 2) AS avg_customer_rating
FROM orders o
JOIN restaurants r
    ON o.restaurant_id = r.restaurant_id
GROUP BY r.cuisine
ORDER BY orders DESC;

-- Query 4: Payment method analysis
SELECT
    payment_method,
    COUNT(*) AS orders,
    ROUND(SUM(total_cost), 2) AS total_order_value_inr,
    ROUND(AVG(total_cost), 2) AS average_order_value_inr
FROM orders
GROUP BY payment_method
ORDER BY orders DESC;

-- Query 5: Monthly trend
SELECT
    MONTH(STR_TO_DATE(order_date, '%Y-%m-%d')) AS month_number,
    DATE_FORMAT(STR_TO_DATE(order_date, '%Y-%m-%d'), '%b') AS month_name,
    COUNT(*) AS orders,
    ROUND(SUM(total_cost), 2) AS total_order_value
FROM orders
GROUP BY month_number, month_name
ORDER BY month_number;

-- Query 6: Top 10 restaurants by order value
SELECT
    r.restaurant_name,
    r.city,
    r.cuisine,
    COUNT(*) AS orders,
    ROUND(SUM(o.total_cost), 2) AS total_order_value_inr,
    ROUND(AVG(o.customer_rating), 2) AS avg_customer_rating,
    ROUND(AVG(o.delivery_time), 2) AS avg_delivery_time_min
FROM orders o
JOIN restaurants r
    ON o.restaurant_id = r.restaurant_id
GROUP BY r.restaurant_id, r.restaurant_name, r.city, r.cuisine
ORDER BY total_order_value DESC
LIMIT 10;
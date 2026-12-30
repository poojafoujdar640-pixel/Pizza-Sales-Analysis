-- Pizza Sales Analysis | MySQL
-- Tables used: orderss, order_details_converted, pizza, pizza_type
-- Import the four CSV files and use these table names before running the queries.

-- 1. Retrieve the total number of orders placed.
SELECT COUNT(order_id) AS total_orders
FROM orderss;

-- 2. Calculate the total revenue generated from pizza sales.
SELECT ROUND(SUM(order_details_converted.quantity * pizza.price), 2) AS total_revenue
FROM order_details_converted
JOIN pizza
  ON pizza.pizza_id = order_details_converted.pizza_id;

-- 3. Identify the highest-priced pizza.
SELECT pizza_type.name, pizza.price
FROM pizza_type
JOIN pizza
  ON pizza_type.pizza_type_id = pizza.pizza_type_id
ORDER BY pizza.price DESC
LIMIT 1;

-- 4. Identify the most frequent pizza size by order-detail record count.
SELECT pizza.size,
       COUNT(order_details_converted.order_details_id) AS order_count
FROM pizza
JOIN order_details_converted
  ON pizza.pizza_id = order_details_converted.pizza_id
GROUP BY pizza.size
ORDER BY order_count DESC;

-- 5. Find the total quantity of each pizza category ordered.
SELECT pizza_type.category,
       SUM(order_details_converted.quantity) AS quantity
FROM pizza_type
JOIN pizza
  ON pizza_type.pizza_type_id = pizza.pizza_type_id
JOIN order_details_converted
  ON order_details_converted.pizza_id = pizza.pizza_id
GROUP BY pizza_type.category
ORDER BY quantity DESC;

-- 6. Determine the distribution of orders by hour of the day.
SELECT HOUR(time) AS hours,
       COUNT(order_id) AS order_count
FROM orderss
GROUP BY HOUR(time)
ORDER BY hours;

-- 7. Find the category-wise count of pizza types.
SELECT category, COUNT(pizza_type_id) AS pizza_type_count
FROM pizza_type
GROUP BY category;

-- 8. Calculate the average number of pizzas ordered per active day.
SELECT ROUND(AVG(daily_quantity), 0) AS average_pizzas_per_active_day
FROM (
    SELECT orderss.date,
           SUM(order_details_converted.quantity) AS daily_quantity
    FROM orderss
    JOIN order_details_converted
      ON orderss.order_id = order_details_converted.order_id
    GROUP BY orderss.date
) AS daily_orders;

-- 9. Determine the top 3 pizza types by revenue.
SELECT pizza_type.name,
       SUM(order_details_converted.quantity * pizza.price) AS revenue
FROM order_details_converted
JOIN pizza
  ON order_details_converted.pizza_id = pizza.pizza_id
JOIN pizza_type
  ON pizza.pizza_type_id = pizza_type.pizza_type_id
GROUP BY pizza_type.name
ORDER BY revenue DESC
LIMIT 3;

-- 10. Calculate the percentage contribution of each pizza category to total revenue.
SELECT pizza_type.category,
       ROUND(
           SUM(order_details_converted.quantity * pizza.price) /
           (
               SELECT SUM(order_details_converted.quantity * pizza.price)
               FROM order_details_converted
               JOIN pizza
                 ON pizza.pizza_id = order_details_converted.pizza_id
           ) * 100,
           2
       ) AS revenue_percentage
FROM pizza_type
JOIN pizza
  ON pizza_type.pizza_type_id = pizza.pizza_type_id
JOIN order_details_converted
  ON order_details_converted.pizza_id = pizza.pizza_id
GROUP BY pizza_type.category
ORDER BY revenue_percentage DESC;

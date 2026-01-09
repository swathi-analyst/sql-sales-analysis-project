-- Total orders per customer
SELECT customer_name, COUNT(order_id) AS total_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY customer_name;

-- Monthly sales
SELECT 
MONTH(order_date) AS month,
SUM(quantity * price) AS monthly_sales
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY MONTH(order_date);

-- Top customer by revenue
SELECT 
customer_name,
SUM(quantity * price) AS revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN products p ON o.product_id = p.product_id
GROUP BY customer_name
ORDER BY revenue DESC
LIMIT 1;

-- Best selling product
SELECT 
p.product_name,
SUM(o.quantity) AS total_quantity
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_quantity DESC;

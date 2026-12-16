
USE ecommerce_business_analysis;
-- 1. Overall Business Performance
SELECT
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(DISTINCT o.customer_id) AS total_customers,
    ROUND(SUM(oi.price), 2) AS total_product_revenue,
    ROUND(AVG(oi.price), 2) AS average_item_price
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id;

-- 2. Order Status Overview
SELECT
    order_status,
    COUNT(*) AS total_orders,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM orders),
        2
    ) AS order_percentage
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;


-- 3. Top 10 Revenue Generating Product Categories
SELECT
    p.product_category_name,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
WHERE p.product_category_name IS NOT NULL
  AND p.product_category_name <> ''
GROUP BY p.product_category_name
ORDER BY total_revenue DESC
LIMIT 10;


-- 4. Top 10 Customer States
SELECT
    c.customer_state,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_state
ORDER BY total_orders DESC
LIMIT 10;


-- 5. Payment Method Performance
SELECT
    payment_type,
    COUNT(*) AS transactions,
    ROUND(SUM(payment_value), 2) AS total_payment
FROM order_payments
GROUP BY payment_type
ORDER BY total_payment DESC;


-- 6. Average Delivery Time
SELECT
    ROUND(
        AVG(
            DATEDIFF(
                order_delivered_customer_date,
                order_purchase_timestamp
            )
        ), 2
    ) AS average_delivery_days
FROM orders
WHERE order_delivered_customer_date IS NOT NULL;


-- 7. Top 10 Product Categories by Items Sold
SELECT
    p.product_category_name,
    COUNT(*) AS total_items_sold
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
WHERE p.product_category_name IS NOT NULL
  AND p.product_category_name <> ''
GROUP BY p.product_category_name
ORDER BY total_items_sold DESC
LIMIT 10;


-- 8. Orders Without Delivery Date
SELECT
    COUNT(*) AS orders_without_delivery_date
FROM orders
WHERE order_delivered_customer_date IS NULL;

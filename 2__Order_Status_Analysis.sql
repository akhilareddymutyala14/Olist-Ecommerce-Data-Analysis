SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;
SELECT
    COUNT(*) AS total_orders
FROM orders;
SELECT
    COUNT(*) AS delivered_orders
FROM orders
WHERE order_status = 'delivered';
SELECT
    COUNT(*) AS cancelled_orders
FROM orders
WHERE order_status = 'canceled';

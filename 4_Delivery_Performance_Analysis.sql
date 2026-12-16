-- 1. Average Delivery Time (in Days)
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

-- 2. Delivered Orders Count
SELECT
    COUNT(*) AS delivered_orders
FROM orders
WHERE order_status = 'delivered';

-- 3. Orders Not Yet Delivered
SELECT
    COUNT(*) AS undelivered_orders
FROM orders
WHERE order_delivered_customer_date IS NULL;

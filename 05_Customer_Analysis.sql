-- 1. Total Customers

SELECT
    COUNT(*) AS total_customers
FROM customers;

-- 2. Unique Customers
SELECT
    COUNT(DISTINCT customer_unique_id)
    AS unique_customers
FROM customers;

-- 3. Top 10 Customer Cities
SELECT
    customer_city,
    COUNT(*) AS total_customers
FROM customers
GROUP BY customer_city
ORDER BY total_customers DESC
LIMIT 10;

-- 4. State-wise Customer Distribution
SELECT
    customer_state,
    COUNT(*) AS total_customers
FROM customers
GROUP BY customer_state
ORDER BY total_customers DESC;

-- 1. Total Payment Records
SELECT
    COUNT(*) AS total_payment_records
FROM order_payments;

-- 2. Payment Method Distribution
SELECT
    payment_type,
    COUNT(*) AS total_transactions
FROM order_payments
GROUP BY payment_type
ORDER BY total_transactions DESC;

-- 3. Total Payment Value by Method
SELECT
    payment_type,
    ROUND(SUM(payment_value), 2) AS total_payment
FROM order_payments
GROUP BY payment_type
ORDER BY total_payment DESC;

-- 4. Average Payment Value
SELECT
    ROUND(AVG(payment_value), 2) AS average_payment
FROM order_payments;

-- 5. Installment Analysis
SELECT
    payment_installments,
    COUNT(*) AS total_transactions
FROM order_payments
GROUP BY payment_installments
ORDER BY payment_installments;

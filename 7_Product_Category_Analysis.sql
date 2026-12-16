USE ecommerce_business_analysis;

-- 1. Total Products by Category
SELECT
    product_category_name,
    COUNT(*) AS total_products
FROM products
WHERE product_category_name IS NOT NULL
  AND product_category_name <> ''
GROUP BY product_category_name
ORDER BY total_products DESC
LIMIT 10;
-- 2. Total Products by Category (Percentage)
SELECT
    product_category_name,
    COUNT(*) AS total_products,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*)
         FROM products
         WHERE product_category_name IS NOT NULL
           AND product_category_name <> ''),
        2
    ) AS percentage
FROM products
WHERE product_category_name IS NOT NULL
  AND product_category_name <> ''
GROUP BY product_category_name
ORDER BY percentage DESC
LIMIT 10;
-- 3. Products Without Category
SELECT
    COUNT(*) AS products_without_category
FROM products
WHERE product_category_name IS NULL
   OR product_category_name = '';
   -- 4. Average Product Weight by Category
SELECT
    product_category_name,
    ROUND(AVG(product_weight_g), 2) AS average_weight_g,
    COUNT(*) AS total_products
FROM products
WHERE product_category_name IS NOT NULL
  AND product_category_name <> ''
GROUP BY product_category_name
ORDER BY average_weight_g DESC
LIMIT 10;
-- 5. Average Product Price by Category
SELECT
    p.product_category_name,
    ROUND(AVG(oi.price), 2) AS average_price,
    COUNT(*) AS total_order_items
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
WHERE p.product_category_name IS NOT NULL
  AND p.product_category_name <> ''
GROUP BY p.product_category_name
ORDER BY average_price DESC
LIMIT 10;
-- 6. Total Revenue by Product Category
SELECT
    p.product_category_name,
    ROUND(SUM(oi.price), 2) AS total_revenue,
    COUNT(*) AS total_order_items
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
WHERE p.product_category_name IS NOT NULL
  AND p.product_category_name <> ''
GROUP BY p.product_category_name
ORDER BY total_revenue DESC
LIMIT 10;
-- 7. Category-wise Total Items Sold
SELECT
    p.product_category_name,
    SUM(oi.order_item_id * 0 + 1) AS total_items_sold
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
WHERE p.product_category_name IS NOT NULL
  AND p.product_category_name <> ''
GROUP BY p.product_category_name
ORDER BY total_items_sold DESC
LIMIT 10;
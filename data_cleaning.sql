
USE ecommerce_business_analysis;

-- Check missing values in products
SELECT
    SUM(product_name_length IS NULL) AS missing_name_length,
    SUM(product_description_length IS NULL) AS missing_description_length,
    SUM(product_photos_qty IS NULL) AS missing_photos,
    SUM(product_weight_g IS NULL) AS missing_weight
FROM products;

-- Convert invalid zero values into NULL
SET SQL_SAFE_UPDATES = 0;

UPDATE products
SET
    product_name_length = NULLIF(product_name_length, 0),
    product_description_length = NULLIF(product_description_length, 0),
    product_photos_qty = NULLIF(product_photos_qty, 0),
    product_weight_g = NULLIF(product_weight_g, 0)
WHERE product_name_length = 0
   OR product_description_length = 0
   OR product_photos_qty = 0
   OR product_weight_g = 0;

use flipkart_Analysis ;

select * from flipkart_products
limit 10 ;

# different products
select COUNT(*) AS total_products,
    COUNT(DISTINCT pid) AS unique_products
from flipkart_products;

# top 10  brands 
SELECT
    brand,
    COUNT(*) AS total_products
FROM flipkart_products
WHERE brand IS NOT NULL
  AND brand <> 'Unknown'
GROUP BY brand
ORDER BY total_products DESC
LIMIT 10;

# Top 10 product categories
SELECT
    category_level_1 AS product_category,
    COUNT(*) AS total_products
FROM flipkart_products
WHERE category_level_1 IS NOT NULL
GROUP BY category_level_1
ORDER BY total_products DESC
LIMIT 10;

# Average discount by category
SELECT
    category_level_1 AS category,
    ROUND(AVG(
        (retail_price - discounted_price)
        / retail_price * 100
    ), 2) AS avg_discount_percentage
FROM flipkart_products
WHERE retail_price > 0
  AND discounted_price IS NOT NULL
GROUP BY category_level_1
ORDER BY avg_discount_percentage DESC;

# Products with the highest discounts
SELECT
    product_name,
    brand,
    retail_price,
    discounted_price,
    ROUND(
        (retail_price - discounted_price)
        / retail_price * 100, 2
    ) AS discount_percentage
FROM flipkart_products
WHERE retail_price > 0
  AND discounted_price IS NOT NULL
ORDER BY discount_percentage DESC
LIMIT 10;

# Average product rating by brand

SELECT
    brand,
    ROUND(AVG(product_rating), 2) AS avg_product_rating,
    COUNT(product_rating) AS rated_products
FROM flipkart_products
WHERE brand IS NOT NULL
  AND brand <> 'Unknown'
  AND product_rating BETWEEN 0 AND 5
GROUP BY brand
HAVING COUNT(product_rating) >= 10
ORDER BY avg_product_rating DESC
LIMIT 10;

# Products with the highest retail prices

SELECT
    product_name,
    brand,
    category_level_1,
    retail_price,
    discounted_price
FROM flipkart_products
WHERE retail_price IS NOT NULL
ORDER BY retail_price DESC
LIMIT 10;

# Flipkart Advantage vs non-Advantage products
SELECT
    is_FK_Advantage_product,
    COUNT(*) AS total_products,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM flipkart_products), 2
    ) AS percentage
FROM flipkart_products
GROUP BY is_FK_Advantage_product;

# Products with missing brand information
SELECT
    COUNT(*) AS missing_brand_products
FROM flipkart_products
WHERE brand IS NULL
   OR TRIM(brand) = ''
   OR brand = 'Unknown';

# Calculate missing brand percentage:
SELECT
    COUNT(*) AS total_products,
    SUM(
        CASE
            WHEN brand IS NULL
              OR TRIM(brand) = ''
              OR brand = 'Unknown'
            THEN 1 ELSE 0
        END
    ) AS missing_brands,
    ROUND(
        SUM(
            CASE
                WHEN brand IS NULL
                  OR TRIM(brand) = ''
                  OR brand = 'Unknown'
                THEN 1 ELSE 0
            END
        ) * 100.0 / COUNT(*), 2
    ) AS missing_brand_percentage
FROM flipkart_products;

#Category-wise pricing analysis
SELECT
    category_level_1 AS category,
    COUNT(*) AS total_products,
    ROUND(AVG(retail_price), 2) AS avg_retail_price,
    ROUND(AVG(discounted_price), 2) AS avg_discounted_price,
    ROUND(
        AVG(retail_price - discounted_price), 2
    ) AS avg_price_difference
FROM flipkart_products
WHERE retail_price IS NOT NULL
  AND discounted_price IS NOT NULL
GROUP BY category_level_1
ORDER BY avg_retail_price DESC;

# Rank brands based on average ratings

WITH brand_ratings AS (
    SELECT
        brand,
        ROUND(AVG(product_rating), 2) AS avg_rating,
        COUNT(product_rating) AS total_rated_products
    FROM flipkart_products
    WHERE brand IS NOT NULL
      AND brand <> 'Unknown'
      AND product_rating BETWEEN 0 AND 5
    GROUP BY brand
    HAVING COUNT(product_rating) >= 10
),
ranked_brands AS (
    SELECT
        brand,
        avg_rating,
        total_rated_products,
        DENSE_RANK() OVER (
            ORDER BY avg_rating DESC
        ) AS brand_rank
    FROM brand_ratings
)
SELECT *
FROM ranked_brands
ORDER BY brand_rank
LIMIT 10;

# Find the second-highest retail price
SELECT MAX(retail_price) AS second_highest_price
FROM flipkart_products
WHERE retail_price < (
    SELECT MAX(retail_price)
    FROM flipkart_products
);

# Find brands with more than 100 products
SELECT
    brand,
    COUNT(*) AS total_products
FROM flipkart_products
WHERE brand IS NOT NULL
  AND brand <> 'Unknown'
GROUP BY brand
HAVING COUNT(*) > 100
ORDER BY total_products DESC;

# Identify duplicate product IDs
SELECT
    pid,
    COUNT(*) AS duplicate_count
FROM flipkart_products
WHERE pid IS NOT NULL
GROUP BY pid
HAVING COUNT(*) > 1
ORDER BY duplicate_count DESC;

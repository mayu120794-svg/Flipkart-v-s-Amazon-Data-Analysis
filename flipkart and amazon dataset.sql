--Which Platform Has the Highest Average Product Rating?
SELECT
    platform,
    ROUND(AVG(rating), 2) AS average_rating
FROM flipkart_products
GROUP BY platform
ORDER BY average_rating DESC;

--Top 10 Most Expensive Products
SELECT
    product_name,
    platform,
    price,
    rating
FROM flipkart_products
ORDER BY price DESC
LIMIT 10;

--Average Price by Gender Category
SELECT
    gender,
    COUNT(*) AS total_products,
    ROUND(AVG(price), 2) AS average_price
FROM flipkart_products
GROUP BY gender
ORDER BY average_price DESC;

--Rating Category Distribution
SELECT
    rating_category,
    COUNT(*) AS total_products
FROM flipkart_products
GROUP BY rating_category
ORDER BY total_products DESC;

--Top 5 Highest-Rated Products
SELECT
    product_name,
    platform,
    rating,
    price
FROM flipkart_products
ORDER BY rating DESC, price DESC
LIMIT 5;

--Ranks products by price within each platform, making it easy to identify premium products on every platform.
SELECT
    product_name,
    platform,
    price,
    RANK() OVER(
        PARTITION BY platform
        ORDER BY price DESC
    ) AS price_rank
FROM flipkart_products;

WITH avg_price AS (
    SELECT AVG(price) AS avg_product_price
    FROM flipkart_products
)

SELECT
    product_name,
    platform,
    price
FROM flipkart_products, avg_price
WHERE price > avg_product_price
ORDER BY price DESC;

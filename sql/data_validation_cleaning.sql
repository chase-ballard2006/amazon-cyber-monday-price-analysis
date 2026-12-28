USE amazon_cyber_monday;

-- 1. Verify total row count
SELECT COUNT(*) AS total_rows
FROM amazon_prices;

-- 2. Inspect sample data
SELECT *
FROM amazon_prices
LIMIT 20;

-- 3. Verify date range
SELECT MIN(date) AS earliest_date,
       MAX(date) AS latest_date
FROM amazon_prices;

-- 4. Count unique products
SELECT COUNT(DISTINCT asin) AS unique_products
FROM amazon_prices;

-- 5. Count observations with missing prices
SELECT COUNT(*) AS missing_prices
FROM amazon_prices
WHERE price IS NULL OR price = '';

SELECT COUNT(*) AS missing_prices
FROM amazon_prices
WHERE original_price IS NULL OR price = '';

SELECT COUNT(*) AS missing_prices
FROM amazon_prices
WHERE discount_percentage IS NULL OR price = '';

-- 6. Count unique products with missing prices
SELECT COUNT(DISTINCT asin) AS affected_products
FROM amazon_prices
WHERE price IS NULL OR price = '';

SELECT COUNT(DISTINCT asin) AS affected_products
FROM amazon_prices
WHERE original_price IS NULL OR price = '';

-- 7. Checking for duplicates
SELECT asin, date, COUNT(*)
FROM amazon_prices
GROUP BY asin, date
HAVING COUNT(*) >= 2;

-- 8. Checking product coverage
SELECT COUNT(DISTINCT asin), date
FROM amazon_prices
GROUP BY date
ORDER BY date ASC;

-- 9. Checking for invalid prices
SELECT COUNT(*)
FROM amazon_prices
WHERE CAST(price AS decimal(10,2)) <= 0
AND price IS NOT null 
AND price <> "";

-- 10a. Count missing prices by availability
SELECT COUNT(*), is_available
FROM amazon_prices
WHERE price IS null
OR price = ''
GROUP BY is_available;

-- 10b. Count total observations by availability

SELECT COUNT(*), is_available
FROM amazon_prices
GROUP BY is_available;

-- Findings:
-- 4.47% of available observations have missing prices.
-- 100% of unavailable observations have missing prices.
-- 100% of observations with blank availability have missing prices.

-- 11. Check discount percentage
SELECT COUNT(*)
FROM amazon_prices
WHERE CAST(discount_percentage AS decimal(10,2)) < 0
OR CAST(discount_percentage AS decimal(10,2)) > 100;
-- 1. Daily average price
-- Start on November 5 when all 5,500 products are represented.
-- Exclude missing prices from price calculations.

SELECT date,
       ROUND(AVG(price), 2) AS avg_price,
       COUNT(price) AS valid_price_count
FROM amazon_prices
WHERE date >= '2026-11-05'
    AND price IS NOT NULL
    AND price <> ''
GROUP BY date
ORDER BY date ASC;

-- 2. Identify products with valid prices on all four key dates
SELECT asin
FROM amazon_prices
WHERE date IN ('2026-11-19', '2026-11-24',
               '2026-11-30', '2026-12-02')
    AND price IS NOT NULL
    AND price <> ''
GROUP BY asin
HAVING COUNT(DISTINCT date) = 4;

-- 3. Matched product price comparison
-- Use a CTE to identify the 4,806 products with valid prices on all four key dates.
-- Compare average prices across the same products to reduce the influence
-- of changing product availability on our pricing analysis.

WITH matched_products AS 
(SELECT asin
FROM amazon_prices
WHERE date IN ('2026-11-19', '2026-11-24',
               '2026-11-30', '2026-12-02')
    AND price IS NOT NULL
    AND price <> ''
GROUP BY asin
HAVING COUNT(DISTINCT date) = 4)
SELECT amazon_prices.date,
       ROUND(AVG(amazon_prices.price), 2) AS avg_price,
       COUNT(amazon_prices.price) AS valid_price_count
FROM amazon_prices
INNER JOIN matched_products
    ON amazon_prices.asin = matched_products.asin
WHERE amazon_prices.date IN ('2026-11-19', '2026-11-24',
                             '2026-11-30', '2026-12-02')
    AND amazon_prices.price IS NOT NULL
    AND amazon_prices.price <> ''
GROUP BY amazon_prices.date
ORDER BY amazon_prices.date ASC;

-- FINAL FINDINGS
-- 1. Average prices decreased by 7.67% on November 20,
--    ten days before Cyber Monday.

-- 2. The lowest overall daily average price was $59.45
--    on November 24.

-- 3. Among 4,806 matched products, average prices fell
--    from $62.25 on November 19 to $57.31 on Cyber Monday.

-- 4. By December 2, the matched average recovered to
--    $62.14, recovering 97.77% of the price decline.

-- CONCLUSION
-- Holiday price reductions began before Black Friday,
-- and average prices recovered rapidly after Cyber Monday.


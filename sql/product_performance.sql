-- FashionPulse: product and search queries (popularity = cart adds)

-- 1. Cart adds by category, with a rate that corrects for catalog size
SELECT master_category,
       COUNT(*) AS products,
       SUM(cart_adds) AS cart_adds,
       ROUND(100 * SUM(cart_adds) / COUNT(*), 1) AS cart_adds_per_100_products
FROM workspace.fashionpulse.gold_product_performance
GROUP BY master_category
ORDER BY cart_adds DESC;

-- 2. Top 20 products
SELECT product_id, product_name, master_category, article_type, cart_adds, units_added
FROM workspace.fashionpulse.gold_product_performance
ORDER BY cart_adds DESC, units_added DESC, product_id
LIMIT 20;

-- 3. Share of the catalog never added to a cart
SELECT ROUND(100 * COUNT_IF(NOT was_added_to_cart) / COUNT(*), 1) AS never_in_cart_pct
FROM workspace.fashionpulse.gold_product_performance;

-- 4. Most searched keywords
SELECT search_keyword, SUM(searches) AS searches
FROM workspace.fashionpulse.gold_search_demand
GROUP BY search_keyword
ORDER BY searches DESC, search_keyword;

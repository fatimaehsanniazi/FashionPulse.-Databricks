-- FashionPulse: customer segment queries (profile data only)

-- 1. Customers per segment
SELECT customer_segment,
       COUNT(*) AS customers,
       ROUND(100 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS share_pct,
       MIN(tenure_months) AS min_tenure_months
FROM workspace.fashionpulse.gold_customer_segments
GROUP BY customer_segment
ORDER BY min_tenure_months;

-- 2. Segment by age band
SELECT customer_segment, age_band, COUNT(*) AS customers
FROM workspace.fashionpulse.gold_customer_segments
GROUP BY customer_segment, age_band
ORDER BY customer_segment, age_band;

-- 3. Top 10 regions
SELECT region, COUNT(*) AS customers
FROM workspace.fashionpulse.gold_customer_segments
GROUP BY region
ORDER BY customers DESC, region
LIMIT 10;

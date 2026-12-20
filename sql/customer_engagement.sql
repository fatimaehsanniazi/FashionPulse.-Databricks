-- FashionPulse: engagement queries (platform level, not per customer)

-- 1. Events per month by activity group
SELECT event_month, activity_group, SUM(events) AS events
FROM workspace.fashionpulse.gold_customer_engagement
GROUP BY event_month, activity_group
ORDER BY event_month, activity_group;

-- 2. Payment failure rate by platform
SELECT traffic_source,
       SUM(events) AS bookings,
       ROUND(100 * SUM(failed_bookings) / SUM(events), 2) AS failure_pct
FROM workspace.fashionpulse.gold_customer_engagement
WHERE event_name = 'BOOKING'
GROUP BY traffic_source
ORDER BY traffic_source;

-- 3. Average events per day by weekday
SELECT weekday(event_date) AS weekday_number,
       date_format(event_date, 'EEEE') AS weekday_name,
       ROUND(SUM(events) / COUNT(DISTINCT event_date), 1) AS events_per_day
FROM workspace.fashionpulse.gold_customer_engagement
GROUP BY weekday(event_date), date_format(event_date, 'EEEE')
ORDER BY weekday_number;

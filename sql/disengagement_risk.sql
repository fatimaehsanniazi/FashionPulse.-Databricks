-- FashionPulse: disengagement signals (activity drops, not churn prediction)

-- 1. Latest complete month, biggest drops first
SELECT event_month, traffic_source, event_name, events, change_pct, risk_level
FROM workspace.fashionpulse.gold_disengagement_risk
WHERE event_month = (SELECT MAX(event_month) FROM workspace.fashionpulse.gold_disengagement_risk)
ORDER BY change_pct ASC NULLS LAST, traffic_source, event_name;

-- 2. How often each event type dropped
SELECT event_name,
       COUNT_IF(risk_level = 'High') AS high_months,
       COUNT_IF(risk_level = 'Medium') AS medium_months
FROM workspace.fashionpulse.gold_disengagement_risk
GROUP BY event_name
ORDER BY high_months DESC, medium_months DESC, event_name;

-- 3. History of High signals
SELECT event_month, traffic_source, event_name, events_per_day, baseline_per_day, change_pct
FROM workspace.fashionpulse.gold_disengagement_risk
WHERE risk_level = 'High'
ORDER BY event_month DESC, change_pct;

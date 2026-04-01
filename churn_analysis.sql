SELECT 
    COUNT(*) FILTER (WHERE end_date IS NOT NULL) * 1.0 /
    COUNT(*) AS churn_rate
FROM subscriptions;

SELECT 
    SUM(monthly_charges) AS lost_revenue
FROM subscriptions
WHERE end_date IS NOT NULL;

SELECT COUNT(*) AS active_users
FROM subscriptions
WHERE end_date IS NULL;

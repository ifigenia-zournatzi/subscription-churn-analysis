SELECT 
    DATE_TRUNC('month', start_date) AS cohort,
    COUNT(*) AS users,
    COUNT(*) FILTER (WHERE end_date IS NOT NULL) AS churned
FROM subscriptions
GROUP BY cohort;

SELECT 
    CASE 
        WHEN s.end_date IS NOT NULL THEN 'Churned'
        ELSE 'Active'
    END AS status,
    AVG(u.watch_time) AS avg_watch_time
FROM subscriptions s
JOIN usage u ON s.user_id = u.user_id
GROUP BY status;

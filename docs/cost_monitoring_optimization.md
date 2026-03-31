# Cost Monitoring & Optimization for Snowflake

## 1. Warehouse Usage & Query Monitoring
- Enable Snowflake's ACCOUNT_USAGE views for monitoring warehouse and query activity.
- Use dbt's built-in logging and Elementary for query performance tracking.
- Example queries:

```sql
-- Warehouse usage by day
SELECT warehouse_name, SUM(credits_used) AS total_credits, DATE_TRUNC('day', start_time) AS usage_day
FROM SNOWFLAKE.ACCOUNT_USAGE.WAREHOUSE_METERING_HISTORY
GROUP BY warehouse_name, usage_day
ORDER BY usage_day DESC;

-- Top expensive queries
SELECT query_text, user_name, warehouse_name, execution_time, credits_used_cloud_services
FROM SNOWFLAKE.ACCOUNT_USAGE.QUERY_HISTORY
WHERE start_time > DATEADD('day', -30, CURRENT_TIMESTAMP())
ORDER BY credits_used_cloud_services DESC
LIMIT 10;
```

## 2. Warehouse Sizing, Auto-Suspend, and Clustering
- **Sizing**: Start with X-Small or Small for dev/test; scale up for production based on concurrency and query latency.
- **Auto-Suspend**: Set auto-suspend to 60 seconds or less to minimize idle costs.
- **Auto-Resume**: Enable auto-resume for seamless user experience.
- **Clustering**: Use clustering keys for large tables with frequent range queries (e.g., on date or customer_id).
- **Resource Monitors**: Set up resource monitors to alert or suspend on credit thresholds.

## 3. Cost Optimization Plan
- Regularly review warehouse usage and right-size as needed.
- Archive or drop unused tables and stages.
- Use transient tables for intermediate data to reduce storage costs.
- Leverage Snowflake's data retention and fail-safe policies appropriately.
- Document all cost-saving measures and review quarterly.

## References
- See official docs: https://docs.snowflake.com/en/user-guide/warehouses-overview
- dbt/Elementary docs for query monitoring
- Example queries above for monitoring setup

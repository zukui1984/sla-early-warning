-- Breach rate by month

SELECT
  FORMAT_DATETIME('%Y-%m', opened_at) AS month,
  COUNT(*) AS incidents,
  ROUND(100 * COUNTIF(NOT made_sla) / COUNT(*), 1) AS breach_rate_pct
FROM `sla-early-warning.dbt_analytics.fct_incidents`
GROUP BY month
ORDER BY month;
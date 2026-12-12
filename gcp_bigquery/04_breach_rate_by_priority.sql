-- Breach rate by priority

SELECT
  priority,
  COUNT(*) AS incidents,
  ROUND(100 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS share_of_incidents_pct,
  ROUND(100 * COUNTIF(NOT made_sla) / COUNT(*), 1) AS breach_rate_pct
FROM `sla-early-warning.dbt_analytics.fct_incidents`
GROUP BY priority
ORDER BY priority;

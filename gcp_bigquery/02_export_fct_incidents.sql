-- Export the dbt table

SELECT *
FROM `sla-early-warning.dbt_analytics.fct_incidents`
ORDER BY opened_at, number;

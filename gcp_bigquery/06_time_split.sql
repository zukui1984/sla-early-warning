-- Time split

WITH ordered AS (
  SELECT
    opened_at,
    made_sla,
    ROW_NUMBER() OVER (ORDER BY opened_at, number) AS position,
    COUNT(*) OVER () AS total
  FROM `sla-early-warning.dbt_analytics.fct_incidents`
),
cutoff AS (
  SELECT opened_at AS cutoff_time
  FROM ordered
  WHERE position = CAST(FLOOR(total * 0.8) AS INT64) + 1
)
SELECT
  IF(o.opened_at < c.cutoff_time, 'training', 'test') AS part,
  MIN(c.cutoff_time) AS cutoff_time,
  COUNT(*) AS tickets,
  ROUND(100 * COUNTIF(NOT o.made_sla) / COUNT(*), 1) AS breach_rate_pct
FROM ordered AS o
CROSS JOIN cutoff AS c
GROUP BY part
ORDER BY part DESC;

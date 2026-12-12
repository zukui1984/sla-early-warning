-- Leakage check

WITH first_record AS (
  SELECT *
  FROM `sla-early-warning.raw.incident_event_log`
  WHERE TRUE
  QUALIFY ROW_NUMBER() OVER (PARTITION BY number ORDER BY sys_mod_count) = 1
)
SELECT
  COUNT(*) AS incidents,
  ROUND(100 * COUNTIF(closed_at IS NOT NULL AND CAST(closed_at AS STRING) != '?') / COUNT(*), 1) AS closed_at_filled_pct,
  ROUND(100 * COUNTIF(closed_code IS NOT NULL AND CAST(closed_code AS STRING) != '?') / COUNT(*), 1) AS closed_code_filled_pct,
  ROUND(100 * COUNTIF(resolved_by IS NOT NULL AND CAST(resolved_by AS STRING) != '?') / COUNT(*), 1) AS resolved_by_filled_pct,
  ROUND(100 * COUNTIF(resolved_at IS NOT NULL AND CAST(resolved_at AS STRING) != '?') / COUNT(*), 1) AS resolved_at_filled_pct
FROM first_record;

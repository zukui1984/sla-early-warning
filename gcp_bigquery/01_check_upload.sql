-- Check the upload
SELECT
  COUNT(*) AS total_records,
  COUNT(DISTINCT number) AS unique_incidents
FROM `sla-early-warning.raw.incident_event_log`;

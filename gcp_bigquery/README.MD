## BigQuery: data loading and SQL checks

- Scripts 01 and 02 are part of the pipeline
- Scripts 03 to 06 are checks that show in SQL the numbers given in the report.

## Load the data

1. Unzip `incident_sla_dataset.zip` from this repository, or download the [Incident Management dataset](https://archive.ics.uci.edu/dataset/498/incident+management+process+enriched+event+log) from UCI, to get `incident_event_log.csv`.
2. **Create a dataset.** In the [BigQuery console](https://console.cloud.google.com/bigquery), click `⋮` next to your project, choose **Create dataset**, name it `raw` and set the location to **EU**.
3. **Create the table.** Click `⋮` next to `raw` and choose **Create table**:
   * **Source:** upload `incident_event_log.csv`, format **CSV**
   * **Table:** `incident_event_log`
   * **Schema:** tick **Auto detect**
4. Run script 01 to check the upload.

## SQL scripts

| Script | What it does | Report |
|---|---|---|
| [`01_check_upload.sql`](01_check_upload.sql) | Counts records and incidents after loading the CSV | 3.2 |
| [`02_export_fct_incidents.sql`](02_export_fct_incidents.sql) | Reads the final dbt table, one row per incident; saved as `data/fct_incidents.csv` (**Save results → CSV**) | 3.3 |
| [`03_leakage_check.sql`](03_leakage_check.sql) | Shows how often end-of-incident fields are already filled in the first record | 3.3 |
| [`04_breach_rate_by_priority.sql`](04_breach_rate_by_priority.sql) | Share of incidents and breach rate per priority | 4.1 |
| [`05_breach_rate_by_month.sql`](05_breach_rate_by_month.sql) | Tickets and breach rate per month | 3.4, 4.1 |
| [`06_time_split.sql`](06_time_split.sql) | Splits the tickets by time into the oldest 80% and the newest 20% | 3.4 |

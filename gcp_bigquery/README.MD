## BigQuery: data loading and SQL checks

- Scripts 01 and 02 are part of the pipeline
- Scripts 03 to 06 are checks that show in SQL the numbers given in the report.

## Load the data

1. Unzip `incident_sla_dataset.zip` from this repository, or download the [Incident Management dataset](https://archive.ics.uci.edu/dataset/498/incident+management+process+enriched+event+log) from UCI, to get `incident_event_log.csv`.
2. **Create a dataset.** In the [BigQuery console](https://console.cloud.google.com/bigquery)
3. **Create the table.** Click `⋮` next to `raw` and choose **Create table**:
   * **Source:** upload `incident_event_log.csv`, format **CSV**
   * **Table:** `incident_event_log`
   * **Schema:** tick **Auto detect**
4. Run script 01 to check the upload.

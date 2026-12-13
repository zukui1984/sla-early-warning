### dbt (data build tool)

| Model | What it does |
|---|---|
| `stg_incident_events` | Sets data types, turns "?" into missing values, keeps the needed columns |
| `int_first_event` | Keeps the first record of each incident (lowest sys_mod_count) |
| `int_last_event` | Keeps the last record of each incident |
| `fct_incidents` | Joins them into one row per incident (24,918 rows) |

Tests in `schema.yml` check that `number` is unique and not null, and that `opened_at` and `made_sla` are filled.

![dbt lineage](dbt%20lineage.jpg)

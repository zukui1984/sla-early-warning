# SLA Early-Warning

**Predicting SLA Breaches at Ticket Creation: An Early-Warning Prototype for IT Service Desks**
-   Practicum, Digital4Business Joint Master's in Advanced Digital Skills, 2026/2027

When a ticket is created, the team lead still has the full SLA time to reroute or escalate it. This project predicts at that moment whether an incident will breach its SLA. It uses only the data that is known at creation, and it turns each prediction into a risk score, a status with a clear action and the main reasons behind the score. The prototype is a Power BI dashboard and a daily n8n push alert.

![CRISP-DM phases applied in this project](data/CRISP%20DM%20Process.drawio.png)

## Results

Test set: the newest 20% of tickets (4,984 tickets, 1,147 breaches), threshold 0.50.

| Model | Recall | Precision | F1 |
|---|---|---|---|
| Baseline (priority 1 or 2) | 0.075 | 0.896 | 0.138 |
| **Logistic regression (chosen)** | **0.695** | **0.429** | **0.530** |
| Decision tree (depth 2) | 0.784 | 0.387 | 0.518 |

Tickets marked **High** were 37.3% of the test tickets but held 69.5% of all breaches.

## How it works

```mermaid
flowchart LR
    A[UCI incident event log<br/>141,712 records] --> B[BigQuery<br/>raw table]
    B --> C[dbt models<br/>first + last record<br/>per incident]
    C --> D[fct_incidents.csv<br/>24,918 incidents]
    D --> E[Python notebooks<br/>logistic regression]
    E --> F[predictions.csv<br/>risk score, status, reasons]
    F --> G[Power BI dashboard]
    F --> H[n8n workflow<br/>daily 8:00] --> I[ntfy push alert]
```


To avoid data leakage, only fields known at ticket creation are used. End-of-incident fields (closed_at, closed_code, resolved_by, resolved_at), fields that change after creation and the five fields that identify people are removed.

## The prototype

**Power BI dashboard** (`powerbi/sla_powerbi_dashboard.pbix`, needs Power BI Desktop on Windows). All three pages are also as [`PDF_format`](https://github.com/zukui1984/sla-early-warning/blob/master/powerbi/sla_early_warning_dashboard.pdf).

| Page | What it shows |
|---|---|
| Overview | Incidents and breach rates by priority, month and assignment group |
| Risk list | Every test ticket with its risk score, a traffic light (High, Watch, Normal) and up to three reasons; filter by status and assignment group |
| Model check | The strongest risk factors and each status compared with the real outcome |

![Overview page](https://github.com/zukui1984/sla-early-warning/blob/master/powerbi/Figure%203%20-%20Overview.jpg)
![Risk list page](https://github.com/zukui1984/sla-early-warning/blob/master/powerbi/Figure%205%20-%20Risk%20list.jpg)
![Model check page](https://github.com/zukui1984/sla-early-warning/blob/master/powerbi/Figure%204%20-%20Model%20check.jpg)

**Escalation rules**

| Risk score | Status | Action for the team lead |
|---|---|---|
| 0.50 or more | High | Check the routing now and escalate if needed |
| 0.40 to under 0.50 | Watch | Review within one hour |
| Below 0.40 | Normal | Normal handling |

**n8n workflow** (`n8n/SLA Early-Warning alert.json`): runs every morning at 8:00 or by hand, reads `data/predictions.csv` from this repository, keeps the High tickets and sends the five with the highest scores as one ntfy push notification.

![n8n workflow](n8n/n8n-1.jpg)

**ntfy alert**

![ntfy](https://github.com/zukui1984/sla-early-warning/blob/master/n8n/ntfy-alert.jpg) 

## Repository structure

| Folder | Content |
|---|---|
| `gcp_bigquery/` | How to load the data into BigQuery, and six SQL scripts: upload check, export of the dbt table, leakage check, breach rates by priority and month, time split |
| `data/` | Dataset setup in BigQuery (`gcp_bigquery/readme.md`), `fct_incidents.csv`, `predictions.csv`, `risk_factors.csv`, `tree_rules.txt`, CRISP-DM figure |
| `dbt/` | dbt project: `stg_incident_events` → `int_first_event` / `int_last_event` → `fct_incidents`, with tests in `schema.yml` |
| `python/` | `1_model.ipynb`: model comparison and threshold choice; `2_risk_scores.ipynb`: risk scores, reasons and output files |
| `powerbi/` | Dashboard file and a PDF of all three pages (incl. screenshots) |
| `n8n/` | Alert workflow (import into n8n) and screenshots |
| `incident_sla_dataset.zip` | The original dataset (`incident_event_log.csv`) or this link: https://archive.ics.uci.edu/dataset/498/incident+management+process+enriched+event+log |

## How to reproduce

1. **Data:** unzip `incident_sla_dataset.zip` and load `incident_event_log.csv` into BigQuery.
2. **dbt:** in `dbt/`, run `dbt run` and `dbt test` with your own BigQuery connection in `profiles.yml`. Never commit the service-account key.
3. **Python:** run the notebooks in `python/` in order. `2_risk_scores.ipynb` writes `predictions.csv`, `risk_factors.csv` and `tree_rules.txt`.
4. **Power BI:** open `powerbi/sla_powerbi_dashboard.pbix` and refresh the data.
5. **n8n:** import the workflow JSON, set your own ntfy topic and run it.

## Data, licence and ethics

Data: Amaral, C., Fantinato, M., & Peres, S. (2018). *Incident management process enriched event log* [Data set]. UCI Machine Learning Repository. https://doi.org/10.24432/C57S4H, licensed under CC BY 4.0.

The data is public and anonymised, and all fields that refer to people were removed. The tool scores tickets, not employees, and the team lead always makes the final decision. The ntfy topic used in this demo is public and carries only anonymised ticket fields; a real service desk would need a private alert channel.

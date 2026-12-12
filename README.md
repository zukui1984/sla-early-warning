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


## Data, licence and ethics

Data: Amaral, C., Fantinato, M., & Peres, S. (2018). *Incident management process enriched event log* [Data set]. UCI Machine Learning Repository. https://doi.org/10.24432/C57S4H, licensed under CC BY 4.0.

The data is public and anonymised, and all fields that refer to people were removed. The tool scores tickets, not employees, and the team lead always makes the final decision. The ntfy topic used in this demo is public and carries only anonymised ticket fields; a real service desk would need a private alert channel.

### Python notebooks

| Notebook | What it does | Report |
|---|---|---|
| `1_model.ipynb` | Builds one row per incident from the raw log, splits by time, chooses the tree depth and the alert threshold on the validation set, and tests the three models | 3.4, 3.5, Table 3 |
| `2_risk_scores.ipynb` | Reads `data/fct_incidents.csv`, scores every test ticket (risk score, status, up to three reasons) and saves `predictions.csv`, `risk_factors.csv` and `tree_rules.txt` | 4.3, 4.4, Table 4 |

Both notebooks give the same split (cut-off 2016-05-11 00:29) and the same test results.

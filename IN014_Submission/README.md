# IT Support Ticket Analytics — IN014 Final Project

**Team:** Miquel Raurich, Bruno Mazzoli, Pablo Bagan, Hugo [Last Name]  
**Course:** IN014 — Advanced Data Processing and Analysis  
**Repository:** https://github.com/miquelraurich/IN014_project

Analysis of 100k IT support tickets: star-schema ETL, dashboard, statistical analysis, and baseline models for CSAT, resolution time, and sentiment. Full report: **`report.md`**. Quick handoff: **`SUBMISSION.md`**.

## Key results

- **100,000** tickets; **60,113** resolved (~40% still open).
- **70,059** CSAT surveys (**70.1%**); model with `csat_response`, not `csat_score == 0` alone.
- **Priority** drives resolution time (ANOVA p &lt; 0.001); urgent ≈ **26.7 h** mean vs low ≈ **55.6 h**.
- **SLA plan** not significant for resolution time in this data (p = **0.44**).
- **CSAT model:** RMSE **1.14**, R² **0.089**.
- **Resolution model:** RMSE **50 h**, R² **−0.05** (baseline only).
- **Sentiment:** accuracy **23.8%**, macro F1 **0.21**.

## Known limitations

- Only ~**1,046** ticket `customer_id`s exist in `customer_info.csv` (~90% of ticket customers have no master row).
- **17,634** regions set to `Unknown` after country imputation.
- Simplified SLA hours in charts (not business-calendar aware).
- Synthetic sentiment/CSAT labels cap model realism.

## Project structure

```
IN014_project/
├── report.md              # Submission report
├── SUBMISSION.md          # Handoff for the team
├── CHECKLIST.md           # Pre-submit verification
├── FUTURE_WORK.md         # Extensions backlog
├── run_all.sh             # Full pipeline
├── scripts/01–08 + generate_report.py
├── data/raw/              # CSVs (gitignored)
├── data/cleaned/          # Star schema outputs
└── outputs/charts|metrics|models|samples/
```

## Setup

```bash
python -m venv venv
source venv/bin/activate   # Windows: venv\Scripts\activate
pip install -r requirements.txt
```

Place in `data/raw/`: `it_support_tickets.csv`, `customer_info.csv`

## Run pipeline

```bash
bash run_all.sh
```

## Export PDF (optional)

```bash
pandoc report.md -o report.pdf --toc
```

Or export `report.md` from Word / Google Docs for final formatting.

## Authors

| Name | Contribution |
|------|----------------|
| Miquel Raurich | Pipeline, star schema, data quality |
| Bruno Mazzoli | Resolution time analysis, ANOVA |
| Pablo Bagan | Modeling (CSAT, resolution, sentiment) |
| Hugo [Last Name] | Dashboard, report assembly, submission |

See **`FUTURE_WORK.md`** for tasks still open.

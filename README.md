# Healthcare Fraud Risk Analytics

*End-to-end fraud risk analysis across 10,000 healthcare claims — from raw data ingestion to risk-stratified SQL views and executive visualizations.*

**`$500K+ suspicious claims flagged`** &nbsp;|&nbsp; **`10x fraud rate differential by claim status`** &nbsp;|&nbsp; **`51% fraud rate on claims >$2K`**

---

## Business Problem

Healthcare fraud inflates claim costs, delays legitimate reimbursements, and creates downstream liability for payers and providers. Identifying fraud risk early in the claims lifecycle — before payment — requires reliable signals derived from claim characteristics, provider behavior, and historical patterns. This analysis examines 10,000 insurance claims to surface the strongest risk indicators and support proactive audit targeting.

## Key Findings

- **Claim status is the strongest fraud predictor:** Rejected and pending claims carry a 22%+ fraud rate versus 2.2% for approved claims — a 10x differential
- **High-dollar claims are disproportionately fraudulent:** Claims over $2,000 show a 51% fraud rate; claims under $250 fall below 2%
- **General Practice leads specialty fraud rates** at 9.7%, followed by Internal Medicine (8.7%) and Orthopedics (8.5%)
- **Overall fraud rate:** 8.29% across 10,000 claims (829 confirmed fraudulent)
- **$500K+ in suspicious claims** identified through combined status, amount, and specialty risk scoring

## Methodology

1. Loaded and validated 10,000 raw claims in PostgreSQL, resolving 350 missing values across Insurance Type, Provider Specialty, and Prior Visit fields
2. Engineered fraud-risk features: claim amount bands, submission delay, monthly provider volume, and approval ratios
3. Built SQL aggregation views segmented by claim status, specialty, payer, and dollar threshold
4. Performed exploratory analysis in Python to validate SQL findings and profile distribution overlap between fraud and non-fraud populations
5. Generated Tableau-ready extracts for dashboard development

## Tech Stack

| Layer | Tools |
|---|---|
| Database | PostgreSQL |
| Analysis | Python, pandas, matplotlib, seaborn |
| Notebook | Jupyter |
| Environment | Conda (environment.yml) |
| Visualization | Tableau Public |
| Version Control | Git, GitHub |

## Project Structure

```text
healthcare-fraud-risk-analytics/
├── data/
│   ├── raw/
│   │   └── healthcare_fraud_detection.csv
│   └── processed/
├── docs/
│   └── recruiter_project_report.md
├── notebooks/
│   └── healthcare_fraud_eda.ipynb
├── scripts/
│   └── build_tableau_extracts.py
├── sql/
│   ├── 01_schema_and_load.sql
│   ├── 02_cleaning_and_quality_checks.sql
│   └── 03_analysis_queries.sql
├── tableau/
│   └── dashboard_blueprint.md
├── visuals/
│   ├── fraud_rate_by_claim_status.png
│   ├── claim_amount_distribution.png
│   ├── fraud_rate_by_amount_band.png
│   └── fraud_rate_by_specialty.png
└── README.md
```

## Key Visualizations

### Fraud Rate by Claim Status
Rejected and pending claims carry fraud rates above 22%, compared to just 2.2% for approved claims — a 10x difference that establishes claim status as the strongest single risk signal in the dataset.

![Fraud Rate by Claim Status](visuals/fraud_rate_by_claim_status.png)

### Claim Amount Distribution: Fraud vs. Non-Fraud
Fraudulent claims skew toward higher dollar amounts. The $500–$1,000 overlap zone is where volume-based screening adds the most value.

![Claim Amount Distribution](visuals/claim_amount_distribution.png)

### Fraud Rate by Claim Amount Band
Fraud risk escalates sharply with claim size. The jump above $2,000 — reaching 51% — supports dollar-threshold triggers in audit triage workflows.

![Fraud Rate by Claim Amount Band](visuals/fraud_rate_by_amount_band.png)

### Fraud Rate by Provider Specialty
General Practice leads all specialties at 9.7%. The dashed reference line marks the dataset-wide average of 8.29%.

![Fraud Rate by Provider Specialty](visuals/fraud_rate_by_specialty.png)

## How to Run

**1. Create the Conda environment**
```bash
conda env create -f environment.yml
conda activate healthcare-fraud-analytics
```

**2. Create the PostgreSQL database**
```sql
CREATE DATABASE healthcare_fraud;
```

**3. Run SQL scripts in order**
```text
sql/01_schema_and_load.sql
sql/02_cleaning_and_quality_checks.sql
sql/03_analysis_queries.sql
```

**4. Run the Jupyter notebook**
```text
notebooks/healthcare_fraud_eda.ipynb
```
Place the source CSV in `data/raw/` before running.

---

## Connect

- **LinkedIn:** [meagan-parsons-37321a177](https://www.linkedin.com/in/meagan-parsons-37321a177)
- **GitHub:** [morningstar1898-eng](https://github.com/morningstar1898-eng)
- **Tableau Public:** [meagan.parsons/vizzes](https://public.tableau.com/app/profile/meagan.parsons/vizzes)

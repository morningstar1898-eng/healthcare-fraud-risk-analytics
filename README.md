# Project 01: Healthcare Fraud Risk Analytics

**Portfolio owner:** Meagan Parsons  
**Portfolio focus:** Healthcare analytics, fraud risk monitoring, SQL, Python, Tableau, and business intelligence  
**Status:** Built project with SQL scripts, Python EDA, processed Tableau-ready extracts, and dashboard planning

## Business Objective

Healthcare fraud increases claim costs, creates operational waste, and can delay legitimate patient reimbursement. This project analyzes 10,000 healthcare insurance claims to identify claim, provider, and patient patterns associated with potential fraud.

The goal is to demonstrate an end-to-end analyst workflow:

- Clean and validate raw claim data in PostgreSQL
- Engineer fraud-risk features using SQL
- Analyze provider, claim, diagnosis, procedure, payer, and geographic patterns
- Prepare Tableau-ready datasets
- Build a recruiter-facing dashboard and case study

## Portfolio Positioning

**Target role:** Data Analyst / Healthcare Data Analyst / BI Analyst  
**Primary tools:** PostgreSQL, SQL, Jupyter Notebook, Python, Tableau Cloud, GitHub  
**Core skills shown:** data cleaning, quality checks, SQL transformations, aggregation, KPI development, risk segmentation, dashboard planning, business communication

## Dataset Snapshot

- Records: 10,000 claims
- Columns: 20
- Claim date range: 2021-01-06 to 2025-01-26
- Fraud labels: 829 fraudulent claims and 9,171 non-fraudulent claims
- Fraud rate: 8.29%
- Primary data quality issues:
  - 350 missing `Insurance_Type` values
  - 350 missing `Provider_Specialty` values
  - 350 missing `Prior_Visits_12m` values
  - No duplicate `Claim_ID` values

## Project Structure

```text
.
├── data/
│   ├── raw/
│   │   └── healthcare_fraud_detection.csv
│   └── processed/
├── docs/
│   ├── recruiter_project_report.md
│   └── work_plan.md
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
│   ├── generate_charts.py
│   ├── fraud_rate_by_claim_status.png
│   ├── claim_amount_distribution.png
│   ├── fraud_rate_by_amount_band.png
│   └── fraud_rate_by_specialty.png
└── README.md
```

## A-to-Z Walkthrough

For the full beginner-friendly project walkthrough, start here:

[A-to-Z Project Guide](docs/a_to_z_project_guide.md)

## How To Run The Project

### 0. Create the Anaconda environment

```bash
conda env create -f environment.yml
conda activate healthcare-fraud-analytics
```

### 1. Create the PostgreSQL database

Open pgAdmin or the PostgreSQL terminal and create a database named:

```sql
CREATE DATABASE healthcare_fraud;
```

Then connect to that database.

### 2. Load and clean the data

Run the SQL scripts in order:

```text
sql/01_schema_and_load.sql
sql/02_cleaning_and_quality_checks.sql
sql/03_analysis_queries.sql
```

The scripts create:

- `raw.healthcare_claims_raw`: raw staging table
- `analytics.healthcare_claims_clean`: cleaned and typed claim table
- analysis views for Tableau and portfolio reporting

### 3. Run the Jupyter notebook

Open Anaconda Navigator or Jupyter Notebook, then run:

```text
notebooks/healthcare_fraud_eda.ipynb
```

The notebook documents the analysis process and exports Tableau-ready CSV files into `data/processed/`.

If you clone this project later, place the original Kaggle CSV in `data/raw/` before running the notebook or scripts.

### 4. Build the Tableau dashboard

Use the guide in:

```text
tableau/dashboard_blueprint.md
```

Recommended Tableau Cloud dashboard title:

```text
Healthcare Fraud Risk Monitoring Dashboard
```

## Key Analysis Questions

1. Which provider specialties have the highest fraud rates?
2. Which claim statuses are most associated with fraud?
3. Are unusually high claim amounts associated with higher fraud risk?
4. Which providers show the strongest concentration of suspicious claims?
5. How does fraud vary by state, payer type, diagnosis, and procedure?
6. What operational features, such as claim submission delay or monthly provider claim volume, may indicate risk?

## Initial Findings

- Overall fraud rate is **8.29%**.
- Rejected and pending claims show substantially higher fraud rates than approved claims.
- General Practice has the highest specialty-level fraud rate in the current dataset.
- Claim amount, approval ratio, provider monthly volume, and submission delay are useful features for fraud-risk segmentation.

## Key Visualizations

### Fraud Rate by Claim Status
Rejected and pending claims carry fraud rates above 22%, compared to just 2.2% for approved claims — a 10x difference that points to claim-status as a strong risk signal.

![Fraud Rate by Claim Status](visuals/fraud_rate_by_claim_status.png)

### Claim Amount Distribution: Fraud vs Non-Fraud
Fraudulent claims skew toward higher dollar amounts. The overlap zone between $500 and $1,000 is where volume-based screening becomes most valuable.

![Claim Amount Distribution](visuals/claim_amount_distribution.png)

### Fraud Rate by Claim Amount Band
Fraud risk escalates sharply with claim size: claims over $2,000 have a 51% fraud rate, while claims under $250 sit below 2%.

![Fraud Rate by Claim Amount Band](visuals/fraud_rate_by_amount_band.png)

### Fraud Rate by Provider Specialty
General Practice leads all specialties at 9.7%, followed by Internal Medicine (8.7%) and Orthopedics (8.5%). The dashed line marks the portfolio-wide average of 8.29%.

![Fraud Rate by Provider Specialty](visuals/fraud_rate_by_specialty.png)

## Recruiter Summary

This project demonstrates how I approach a real analytics problem: start with business context, profile the data, clean and validate it in SQL, engineer meaningful risk indicators, summarize patterns, and communicate insights through Tableau. The final output is designed to be auditable, reproducible, and understandable to both technical and non-technical stakeholders.

## Portfolio Links

- LinkedIn: [www.linkedin.com/in/meagan-parsons-37321a177](https://www.linkedin.com/in/meagan-parsons-37321a177)
- GitHub: [github.com/morningstar1898-eng](https://github.com/morningstar1898-eng)
- Tableau Public: [public.tableau.com/app/profile/meagan.parsons/vizzes](https://public.tableau.com/app/profile/meagan.parsons/vizzes)

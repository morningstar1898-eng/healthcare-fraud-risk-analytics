# A-to-Z Guide: Healthcare Fraud Detection SQL + Tableau Portfolio Project

This guide walks you through the full project from an empty folder to a recruiter-ready GitHub, Tableau, Kaggle, LinkedIn, and resume portfolio piece.

The goal is not only to finish the project. The goal is to understand the workflow well enough to explain it confidently in an interview.

## Final Project Outcome

By the end, you will have:

- A clean GitHub repository
- A PostgreSQL database with raw and cleaned healthcare claims tables
- SQL scripts showing data loading, cleaning, quality checks, feature engineering, and analysis
- A Jupyter Notebook documenting exploratory data analysis
- Tableau-ready CSV files
- A Tableau Cloud dashboard
- A recruiter-facing project report
- LinkedIn and resume language

## Tools You Will Use

- Anaconda
- Jupyter Notebook
- PostgreSQL
- pgAdmin or psql
- Tableau Cloud
- GitHub
- Kaggle
- LinkedIn

## Project Folder

Your project folder is:

```text
C:\Users\morni\OneDrive\Documents\New project
```

The dataset is stored in:

```text
C:\Users\morni\OneDrive\Documents\New project\data\raw\healthcare_fraud_detection.csv
```

## Part 1: Understand the Business Problem

Before touching SQL or Tableau, define the problem like a real analyst.

### Business Question

How can healthcare claims data be used to identify providers, claim categories, and operational patterns associated with potential fraud risk?

### Why This Matters

Healthcare fraud can increase costs, waste operational resources, and delay legitimate reimbursements. A fraud analytics dashboard helps stakeholders identify where risk is concentrated so they can prioritize review.

### Stakeholder Audience

Imagine your audience is:

- Fraud operations manager
- Healthcare analytics manager
- Claims review team
- Business intelligence team
- Recruiter or hiring manager

### What You Are Trying To Prove

You want recruiters to see that you can:

- Understand a business problem
- Inspect raw data
- Clean and validate data with SQL
- Create useful analytical features
- Summarize data into business insights
- Build a Tableau dashboard
- Communicate findings clearly

## Part 2: Review the Project Structure

Open this folder:

```text
C:\Users\morni\OneDrive\Documents\New project
```

You should see:

```text
data/
docs/
notebooks/
outputs/
scripts/
sql/
tableau/
README.md
environment.yml
```

### What Each Folder Means

`data/raw/`

Stores the original untouched dataset.

`data/processed/`

Stores cleaned and Tableau-ready CSV outputs.

`sql/`

Stores PostgreSQL scripts.

`notebooks/`

Stores the Jupyter Notebook used for exploratory analysis.

`docs/`

Stores project documentation, reports, publishing guide, and this A-to-Z guide.

`tableau/`

Stores the Tableau dashboard blueprint.

`scripts/`

Stores Python scripts that generate processed datasets.

## Part 3: Create the Anaconda Environment

Open Anaconda Prompt.

Navigate to the project folder:

```bash
cd "C:\Users\morni\OneDrive\Documents\New project"
```

Create the project environment:

```bash
conda env create -f environment.yml
```

Activate it:

```bash
conda activate healthcare-fraud-analytics
```

If the environment already exists and you need to update it:

```bash
conda env update -f environment.yml --prune
```

### Why This Step Matters

A recruiter or technical interviewer may ask how your project can be reproduced. An environment file shows that you know how to manage dependencies.

## Part 4: Open Jupyter Notebook

From Anaconda Prompt, while inside the project folder, run:

```bash
jupyter notebook
```

Open:

```text
notebooks/healthcare_fraud_eda.ipynb
```

Run the notebook from top to bottom.

### What To Pay Attention To

As you run the notebook, understand these sections:

1. Loading the dataset
2. Checking row and column counts
3. Reviewing missing values
4. Checking duplicate claim IDs
5. Reviewing fraud distribution
6. Creating cleaned fields
7. Creating fraud-risk features
8. Summarizing fraud by category
9. Exporting Tableau-ready CSVs

### Important Findings To Remember

The dataset contains:

- 10,000 claims
- 20 original columns
- 829 fraudulent claims
- 9,171 non-fraudulent claims
- 8.29% fraud rate
- 0 duplicate claim IDs

Missing values:

- 350 missing insurance type values
- 350 missing provider specialty values
- 350 missing prior visits values

## Part 5: Understand the Cleaning Logic

A strong analyst does not overwrite raw data. The project uses a common professional pattern:

1. Load raw data into a staging table
2. Create a cleaned analytics table
3. Run quality checks
4. Create analysis views

### Raw Layer

The raw layer keeps the original data as close to the source as possible.

In this project:

```text
raw.healthcare_claims_raw
```

### Analytics Layer

The analytics layer contains cleaned, typed, analysis-ready data.

In this project:

```text
analytics.healthcare_claims_clean
```

### Why This Matters

If someone asks, “How do you know your cleaning did not damage the data?” you can explain that the original data is preserved in the raw table and the cleaned table is created separately.

## Part 6: Set Up PostgreSQL

Open pgAdmin.

Create a new database:

```sql
CREATE DATABASE healthcare_fraud;
```

Connect to the new database.

### Option A: Run SQL in pgAdmin

Open Query Tool and run the scripts in this order:

```text
sql/01_schema_and_load.sql
sql/02_cleaning_and_quality_checks.sql
sql/03_analysis_queries.sql
```

### Option B: Run SQL Using psql

If psql is available from your terminal:

```bash
psql -U postgres -d healthcare_fraud -f sql/01_schema_and_load.sql
psql -U postgres -d healthcare_fraud -f sql/02_cleaning_and_quality_checks.sql
psql -U postgres -d healthcare_fraud -f sql/03_analysis_queries.sql
```

You may need to replace `postgres` with your PostgreSQL username.

## Part 7: Load the CSV into PostgreSQL

The first SQL script creates the raw table but does not automatically load the CSV unless you run the `\copy` command in psql.

### If Using psql

After running `01_schema_and_load.sql`, run:

```sql
\copy raw.healthcare_claims_raw FROM 'data/raw/healthcare_fraud_detection.csv' WITH (FORMAT csv, HEADER true);
```

### If Using pgAdmin

1. In pgAdmin, find the table:

```text
raw.healthcare_claims_raw
```

2. Right-click the table.
3. Choose Import/Export Data.
4. Select Import.
5. Choose the file:

```text
C:\Users\morni\OneDrive\Documents\New project\data\raw\healthcare_fraud_detection.csv
```

6. Format: CSV
7. Header: Yes
8. Delimiter: comma
9. Click OK.

### Confirm the Raw Load

Run:

```sql
SELECT COUNT(*) FROM raw.healthcare_claims_raw;
```

Expected result:

```text
10000
```

## Part 8: Run the Cleaning Script

Run:

```text
sql/02_cleaning_and_quality_checks.sql
```

This creates:

```text
analytics.healthcare_claims_clean
```

### What the Cleaning Script Does

It:

- Trims text fields
- Converts dates into date format
- Converts numbers into numeric fields
- Converts fraud fields into boolean values
- Replaces missing insurance type with `Unknown`
- Replaces missing provider specialty with `Unknown`
- Keeps prior visits as null but creates an imputed version
- Creates claim year, month, and quarter
- Creates claim amount bands
- Creates approval ratio
- Creates high-claim and delayed-submission flags

### Confirm the Clean Table

Run:

```sql
SELECT COUNT(*) FROM analytics.healthcare_claims_clean;
```

Expected result:

```text
10000
```

## Part 9: Run SQL Quality Checks

Quality checks are already included at the bottom of:

```text
sql/02_cleaning_and_quality_checks.sql
```

You should understand what each check proves.

### Row Count Check

Purpose:

Confirm that the raw and clean tables have the same number of rows.

Expected result:

```text
raw_rows     10000
clean_rows   10000
```

### Duplicate Claim ID Check

Purpose:

Confirm that each claim appears once.

Expected result:

```text
No rows returned
```

### Missing Required Fields Check

Purpose:

Confirm that critical fields such as claim ID, provider ID, date, and claim amount are not missing.

### Numeric Validity Check

Purpose:

Check for impossible values, such as negative claim amounts or invalid ages.

### Missingness Review

Purpose:

Show how missing source values were handled.

## Part 10: Run SQL Analysis Queries

Run:

```text
sql/03_analysis_queries.sql
```

This creates these views:

```text
analytics.vw_executive_kpis
analytics.vw_segment_summary
analytics.vw_monthly_trends
analytics.vw_provider_risk
analytics.vw_code_risk
```

### View 1: Executive KPIs

Run:

```sql
SELECT * FROM analytics.vw_executive_kpis;
```

This gives the high-level dashboard numbers:

- Total claims
- Fraudulent claims
- Fraud rate
- Total claim amount
- Total approved amount
- Fraud-labeled claim amount
- Average claim amount
- Average approval ratio

### View 2: Fraud by Claim Status

Run:

```sql
SELECT *
FROM analytics.vw_segment_summary
WHERE segment_type = 'Claim Status'
ORDER BY fraud_rate DESC;
```

Business interpretation:

Claim status can help identify where suspicious claims are concentrated.

### View 3: Fraud by Provider Specialty

Run:

```sql
SELECT *
FROM analytics.vw_segment_summary
WHERE segment_type = 'Provider Specialty'
ORDER BY fraud_rate DESC;
```

Business interpretation:

Provider specialty helps show which clinical groups may need more review.

### View 4: Provider Risk Ranking

Run:

```sql
SELECT *
FROM analytics.vw_provider_risk
WHERE total_claims >= 10
ORDER BY fraud_rate DESC, fraud_claim_amount DESC NULLS LAST
LIMIT 25;
```

Business interpretation:

This helps fraud teams prioritize providers for investigation.

### View 5: Monthly Fraud Trend

Run:

```sql
SELECT *
FROM analytics.vw_monthly_trends
ORDER BY claim_month;
```

Business interpretation:

Fraud monitoring should track whether fraud risk changes over time.

## Part 11: Create Tableau-Ready CSV Extracts

The project already includes a Python script:

```text
scripts/build_tableau_extracts.py
```

From Anaconda Prompt:

```bash
cd "C:\Users\morni\OneDrive\Documents\New project"
conda activate healthcare-fraud-analytics
python scripts/build_tableau_extracts.py
```

This creates:

```text
data/processed/tableau_claims_clean.csv
data/processed/tableau_monthly_trends.csv
data/processed/tableau_provider_risk.csv
data/processed/tableau_segment_summary.csv
```

### Which File Should You Use In Tableau?

For the easiest first dashboard, use:

```text
data/processed/tableau_claims_clean.csv
```

For cleaner dashboard building, also use:

```text
data/processed/tableau_provider_risk.csv
data/processed/tableau_monthly_trends.csv
data/processed/tableau_segment_summary.csv
```

## Part 12: Build the Tableau Dashboard

Open Tableau Cloud.

Create a new workbook.

Upload:

```text
data/processed/tableau_claims_clean.csv
```

### Dashboard Title

Use:

```text
Healthcare Fraud Risk Monitoring Dashboard
```

## Part 13: Create Tableau Calculated Fields

Create these calculated fields if they are not already available.

### Fraud Rate

```text
SUM([fraud_flag_int]) / COUNT([claim_id])
```

Format as percentage.

### Fraud Claim Amount

```text
SUM(IF [is_fraud_bool] THEN [claim_amount] ELSE 0 END)
```

Format as currency.

### Approval Ratio

```text
SUM([approved_amount]) / SUM([claim_amount])
```

Format as percentage.

## Part 14: Build KPI Tiles

Create one worksheet for each KPI:

### KPI 1: Total Claims

Measure:

```text
COUNT([claim_id])
```

### KPI 2: Fraudulent Claims

Measure:

```text
SUM([fraud_flag_int])
```

### KPI 3: Fraud Rate

Measure:

```text
SUM([fraud_flag_int]) / COUNT([claim_id])
```

### KPI 4: Total Claim Amount

Measure:

```text
SUM([claim_amount])
```

### KPI 5: Approved Amount

Measure:

```text
SUM([approved_amount])
```

### KPI 6: Fraud-Labeled Claim Amount

Measure:

```text
SUM(IF [is_fraud_bool] THEN [claim_amount] ELSE 0 END)
```

## Part 15: Build Dashboard Charts

### Chart 1: Fraud Trend Over Time

Use:

- Columns: `claim_month`
- Rows: `Fraud Rate`
- Mark type: Line

Purpose:

Show whether fraud risk changes over time.

### Chart 2: Fraud by Claim Status

Use:

- Rows: `claim_status`
- Columns: `Fraud Rate`
- Mark type: Bar
- Sort descending

Purpose:

Show which claim statuses are highest risk.

### Chart 3: Fraud by Provider Specialty

Use:

- Rows: `provider_specialty`
- Columns: `Fraud Rate`
- Mark type: Bar
- Sort descending

Purpose:

Show which specialties have the highest fraud concentration.

### Chart 4: State-Level Fraud Map

Use:

- Location: `patient_state`
- Color: `Fraud Rate`
- Size: `COUNT([claim_id])` or `Fraud Claim Amount`

Purpose:

Show geographic fraud concentration.

### Chart 5: High-Risk Provider Table

Use:

- `provider_id`
- `provider_specialty`
- `COUNT([claim_id])`
- `SUM([fraud_flag_int])`
- `Fraud Rate`
- `SUM([claim_amount])`
- `Fraud Claim Amount`

Purpose:

Show which providers should be reviewed first.

### Chart 6: Claim Amount Band Risk

Use:

- Columns: `claim_amount_band`
- Rows: `Fraud Rate`
- Mark type: Bar

Purpose:

Show whether higher claim amount ranges are associated with fraud exposure.

## Part 16: Add Tableau Filters

Add these dashboard filters:

- Claim submission date
- Patient state
- Provider specialty
- Insurance type
- Claim status
- Visit type
- Fraud flag

### Filter Tip

Do not overload the dashboard. Use filters that help users investigate fraud risk, not every field in the dataset.

## Part 17: Format the Tableau Dashboard

Use a professional style:

- White or very light background
- Dark gray text
- Red or orange only for fraud-risk emphasis
- Consistent number formatting
- Currency for dollar amounts
- Percentages for rates
- Clear chart titles
- Tooltips with business meaning

### Avoid

- Too many colors
- 3D effects
- Cluttered charts
- Tiny unreadable labels
- Unexplained abbreviations

## Part 18: Write Tableau Tooltips

Good tooltips make your dashboard feel professional.

Example tooltip for provider risk:

```text
Provider: <provider_id>
Specialty: <provider_specialty>
Total Claims: <total claims>
Fraud Claims: <fraud claims>
Fraud Rate: <fraud rate>
Total Claim Amount: <total claim amount>
Fraud-Labeled Claim Amount: <fraud claim amount>
```

## Part 19: Publish to Tableau Cloud

Once the dashboard looks good:

1. Rename worksheets clearly.
2. Hide unused fields.
3. Confirm filters work.
4. Confirm dashboard fits the screen.
5. Publish to Tableau Cloud.
6. Copy the share link.
7. Add the link to `README.md`.

Recommended README section:

```markdown
## Tableau Dashboard

[View the Tableau Cloud dashboard](your-link-here)
```

## Part 20: Prepare GitHub

Open Git Bash, PowerShell, or VS Code terminal.

Navigate to the project:

```bash
cd "C:\Users\morni\OneDrive\Documents\New project"
```

Check status:

```bash
git status
```

Add files:

```bash
git add .
```

Commit:

```bash
git commit -m "Build healthcare fraud analytics portfolio project"
```

Create a GitHub repository named:

```text
healthcare-fraud-detection-sql-tableau
```

Connect your local repo to GitHub:

```bash
git remote add origin https://github.com/YOUR-USERNAME/healthcare-fraud-detection-sql-tableau.git
git branch -M main
git push -u origin main
```

## Part 21: Polish the GitHub README

Before sharing the GitHub link, confirm the README includes:

- Clear title
- Business objective
- Tools used
- Dataset snapshot
- Project structure
- SQL process
- Tableau dashboard link
- Key findings
- Recommendations
- Limitations

### What Recruiters Should See Immediately

They should understand:

1. What problem you solved
2. What tools you used
3. What your workflow was
4. What insights you found
5. Where to view the dashboard

## Part 22: Add the Project to Kaggle

Create a Kaggle notebook using the dataset.

Recommended title:

```text
Healthcare Fraud Detection: SQL + Tableau Portfolio Analysis
```

Recommended sections:

1. Business problem
2. Dataset overview
3. Data quality checks
4. Cleaning decisions
5. Fraud segmentation
6. Provider risk ranking
7. Tableau dashboard plan
8. Recommendations and limitations

### Important Kaggle Note

Kaggle may not show your PostgreSQL work directly. Use Kaggle to showcase the notebook and GitHub to showcase the SQL scripts.

## Part 23: Post on LinkedIn

Use the draft in:

```text
docs/publishing_guide.md
```

Before posting, add:

- GitHub link
- Tableau dashboard link
- 1 dashboard screenshot

### LinkedIn Post Strategy

Keep the post focused on the project outcome, not on being a beginner.

Say:

```text
I completed a healthcare fraud analytics portfolio project using PostgreSQL, Jupyter Notebook, and Tableau Cloud.
```

Avoid:

```text
This is my first project and I am still learning.
```

You can be honest in interviews, but the public portfolio should lead with capability.

## Part 24: Add the Project to Your Resume

Use one of these bullets:

```text
Built an end-to-end healthcare fraud analytics project using PostgreSQL, SQL, Jupyter Notebook, and Tableau Cloud to analyze 10,000 insurance claims and identify fraud-risk patterns by provider, claim status, specialty, geography, and claim amount.
```

```text
Designed SQL data cleaning and validation workflow with staging tables, typed analytics tables, missing-value handling, feature engineering, quality checks, and Tableau-ready fraud risk summaries.
```

```text
Created an interactive Tableau fraud monitoring dashboard with executive KPIs, monthly fraud trends, provider risk ranking, state-level risk analysis, and claim segment drilldowns.
```

## Part 25: How To Explain This Project in an Interview

Use this structure:

### 1. Problem

I wanted to analyze healthcare claims to identify patterns associated with potential fraud risk.

### 2. Data

The dataset contained 10,000 claims with provider, patient, claim amount, status, diagnosis, procedure, and fraud label fields.

### 3. Cleaning

I loaded the raw data into PostgreSQL, preserved it in a staging table, then created a cleaned analytics table with typed fields, missing-value handling, and derived fraud-risk features.

### 4. Analysis

I analyzed fraud rate by claim status, provider specialty, state, payer type, visit type, claim amount band, and provider.

### 5. Dashboard

I built a Tableau dashboard with executive KPIs, monthly trends, fraud segmentation, state-level risk, and provider risk ranking.

### 6. Recommendation

The dashboard helps stakeholders prioritize review by focusing on high-risk statuses, specialties, providers, and high-dollar claim groups.

## Part 26: Questions You Should Be Ready To Answer

### Why did you use a raw table and a clean table?

Because preserving raw data makes the workflow auditable. The clean table can be rebuilt without changing the source.

### How did you handle missing values?

I replaced missing categorical fields like insurance type and provider specialty with `Unknown`, while preserving missing prior visit values and creating an imputed version for analysis.

### Why did you create an approval ratio?

Approval ratio compares approved amount to submitted claim amount. It helps evaluate reimbursement behavior and can be useful when reviewing financial exposure.

### Why look at both fraud rate and fraud dollars?

Fraud rate shows concentration of risk, while fraud dollars show financial impact. A provider with a lower fraud rate but high claim volume can still represent major exposure.

### What would you improve with more data?

I would add provider location, claim line-item detail, procedure descriptions, patient history, historical investigation outcomes, and confirmed fraud case details.

## Part 27: Final Quality Checklist

Before sharing the project, confirm:

- SQL scripts run in order
- Raw row count equals clean row count
- No duplicate claim IDs
- README has Tableau link
- Tableau dashboard filters work
- Tableau numbers match SQL or notebook outputs
- GitHub repo is public
- LinkedIn post includes GitHub and Tableau links
- Resume bullet is added

## Part 28: Recommended Order To Complete Everything

Follow this order:

1. Read the README.
2. Read this A-to-Z guide.
3. Create the Anaconda environment.
4. Run the Jupyter Notebook.
5. Create the PostgreSQL database.
6. Load the raw CSV.
7. Run SQL script 01.
8. Import the CSV if needed.
9. Run SQL script 02.
10. Review quality check results.
11. Run SQL script 03.
12. Review analysis views.
13. Generate Tableau CSV extracts.
14. Build Tableau dashboard.
15. Publish Tableau dashboard.
16. Add Tableau link to README.
17. Push project to GitHub.
18. Add project to resume.
19. Post on LinkedIn.
20. Practice explaining the project.

## Final Project Story

This is the simple story you want the whole project to tell:

I analyzed healthcare claims data to identify fraud-risk patterns. I used PostgreSQL to create a professional data workflow with raw staging, cleaning, quality checks, feature engineering, and analysis views. I used Jupyter Notebook to document the exploratory process and create Tableau-ready datasets. I then designed a Tableau Cloud dashboard to help stakeholders monitor fraud risk by claim status, provider specialty, geography, claim amount, and provider behavior.


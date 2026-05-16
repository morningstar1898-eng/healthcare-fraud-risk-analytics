# Detailed Work Plan

## Project Goal

Build a polished healthcare fraud analytics portfolio project that proves SQL, data cleaning, exploratory analysis, Tableau visualization, and business storytelling skills.

## Phase 1: Business Framing

**Question:** How can claim-level, provider-level, and patient-level patterns help identify potential healthcare fraud risk?

**Audience:** Recruiters, hiring managers, healthcare analytics teams, BI teams, and fraud operations stakeholders.

**Expected business value:**

- Identify high-risk claim segments
- Prioritize providers or claim categories for review
- Reduce manual review waste by focusing attention on higher-risk patterns
- Translate raw claims into executive-ready fraud monitoring KPIs

## Phase 2: Data Understanding

Tasks:

- Inspect row count and column count
- Review data types
- Identify missing values
- Check duplicate claim IDs
- Review fraud label distribution
- Review date range
- Identify key categorical dimensions
- Review numeric distributions for outliers

Important fields:

- `Claim_ID`: unique claim identifier
- `Provider_ID`: provider identifier
- `Claim_Amount`: submitted claim amount
- `Approved_Amount`: approved reimbursement amount
- `Is_Fraud`: fraud label
- `Provider_Specialty`: provider category
- `Claim_Status`: approved, pending, rejected
- `Patient_State`: geography
- `Diagnosis_Code` and `Procedure_Code`: clinical/service categories

## Phase 3: SQL Data Cleaning

Cleaning decisions:

- Load raw CSV into a staging table as text
- Trim whitespace from text fields
- Cast numeric and date fields into correct PostgreSQL types
- Convert `Is_Fraud` and `Chronic_Condition_Flag` into boolean values
- Replace missing `Insurance_Type` with `Unknown`
- Replace missing `Provider_Specialty` with `Unknown`
- Preserve missing `Prior_Visits_12m` as null while creating a clean imputed feature
- Add date parts for claim year, month, and quarter
- Add risk features such as approval ratio and claim amount band

Why this matters:

Recruiters should see that the workflow preserves raw data, creates a clean analytics layer, documents assumptions, and separates data preparation from analysis.

## Phase 4: SQL Quality Checks

Quality checks:

- Count raw rows versus clean rows
- Confirm unique `Claim_ID`
- Confirm required fields are populated
- Check for negative claim and approved amounts
- Check approved amount greater than claim amount
- Validate fraud flag values
- Check date parsing
- Review missing values after cleaning

## Phase 5: SQL Analysis

Analysis areas:

- Executive KPI summary
- Fraud by claim status
- Fraud by provider specialty
- Fraud by state
- Fraud by insurance type
- Fraud by visit type
- High-risk provider ranking
- Claim amount outlier analysis
- Monthly fraud trends
- Diagnosis and procedure risk patterns

## Phase 6: Tableau Dashboard

Dashboard views:

- Executive fraud overview
- Fraud trend over time
- Fraud by provider specialty
- Fraud by claim status
- State-level fraud map
- High-risk provider table
- Claim amount and approval ratio analysis

Core KPIs:

- Total claims
- Fraudulent claims
- Fraud rate
- Total submitted claim amount
- Total approved amount
- Potential fraudulent claim dollars
- Average claim amount
- Average approval ratio

## Phase 7: Recruiter Storytelling

Portfolio narrative:

1. State the business problem.
2. Explain the dataset.
3. Show the cleaning and validation process.
4. Present the SQL analysis.
5. Share Tableau dashboard screenshots/link.
6. Summarize insights and recommendations.
7. Explain what could be improved with more real-world data.

## Final Deliverables

- GitHub repository
- SQL scripts
- Jupyter notebook
- Tableau Cloud dashboard
- Tableau-ready CSV extracts
- Recruiter project report
- LinkedIn project post draft


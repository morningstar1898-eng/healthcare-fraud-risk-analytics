# Tableau Dashboard Blueprint

## Dashboard Title

Healthcare Fraud Risk Monitoring Dashboard

## Dashboard Purpose

Give fraud operations and healthcare analytics stakeholders a fast way to understand where fraud risk is concentrated and which providers, claim categories, and operational patterns deserve deeper review.

## Recommended Dashboard Size

Use Tableau Desktop or Tableau Cloud authoring:

- Size: Automatic or 1200 x 900
- Layout: Desktop-first
- Style: clean, professional, healthcare analytics

## Data Sources

Use the CSV extracts created from the notebook or SQL exports:

- `data/processed/tableau_claims_clean.csv`
- `data/processed/tableau_provider_risk.csv`
- `data/processed/tableau_monthly_trends.csv`
- `data/processed/tableau_segment_summary.csv`

## Dashboard Sections

### 1. KPI Header

Create KPI tiles:

- Total Claims
- Fraudulent Claims
- Fraud Rate
- Total Claim Amount
- Approved Amount
- Fraud-Labeled Claim Amount

Recommended formatting:

- Fraud rate as percentage with one decimal place
- Claim dollars as currency
- Use neutral colors for totals and a clear risk color for fraud-related KPIs

### 2. Fraud Trend Over Time

Chart type:

- Line chart

Fields:

- Columns: claim month
- Rows: fraud rate
- Optional second axis: claim count

Business question:

Are fraud patterns stable, seasonal, or changing over time?

### 3. Fraud by Claim Status

Chart type:

- Horizontal bar chart

Fields:

- Rows: claim status
- Columns: fraud rate
- Label: claim count and fraud count

Business question:

Which claim statuses are most associated with fraud?

### 4. Fraud by Provider Specialty

Chart type:

- Horizontal bar chart sorted by fraud rate

Fields:

- Rows: provider specialty
- Columns: fraud rate
- Tooltip: claim count, fraud claims, total claim amount

Business question:

Which specialties have the highest fraud concentration?

### 5. State-Level Fraud View

Chart type:

- Filled map or symbol map

Fields:

- Geography: patient state
- Color: fraud rate
- Size: fraud claim amount or claim count

Business question:

Where is fraud risk geographically concentrated?

### 6. High-Risk Provider Table

Chart type:

- Text table with conditional formatting

Fields:

- Provider ID
- Claim count
- Fraud claims
- Fraud rate
- Total claim amount
- Fraud-labeled claim amount
- Average claim amount
- Average approval ratio
- Risk tier

Business question:

Which providers should be prioritized for investigation?

### 7. Claim Amount Risk

Chart type:

- Box plot or bar chart by claim amount band

Fields:

- Claim amount band
- Fraud rate
- Average claim amount
- Fraud-labeled claim dollars

Business question:

Are higher-value claims associated with higher fraud exposure?

## Recommended Filters

- Claim submission date
- Patient state
- Provider specialty
- Insurance type
- Claim status
- Visit type
- Fraud flag

## Calculated Fields

Create these in Tableau if not already included:

```text
Fraud Rate = SUM([fraud_flag_int]) / COUNT([claim_id])
Approval Ratio = SUM([approved_amount]) / SUM([claim_amount])
Fraud Claim Amount = SUM(IF [is_fraud] THEN [claim_amount] ELSE 0 END)
```

## Suggested Color Rules

- Fraud rate: light gray to red
- Non-risk totals: dark gray or muted blue
- High-risk providers: red highlight
- Medium-risk providers: amber highlight
- Low-risk providers: green or neutral

## Dashboard Story

The dashboard should guide the recruiter through this logic:

1. How big is the fraud problem?
2. Where is risk highest?
3. Which categories explain the risk?
4. Which providers should be reviewed first?
5. What financial exposure is attached to those claims?

## Publishing Checklist

Before publishing to Tableau Cloud:

- Rename all worksheets clearly
- Hide unused fields
- Format percentages and currency
- Add tooltips with plain-language explanations
- Test filters
- Confirm dashboard fits on screen
- Publish to Tableau Cloud
- Copy the public/shareable dashboard link into the GitHub README


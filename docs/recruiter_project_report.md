# Healthcare Fraud Detection Case Study

## Executive Summary

This project analyzes 10,000 healthcare insurance claims to identify patterns associated with potential fraud. I used PostgreSQL to clean, validate, and transform the raw dataset, then prepared Tableau-ready outputs for an interactive fraud monitoring dashboard.

The analysis focuses on provider behavior, claim status, submitted versus approved amounts, patient geography, payer type, diagnosis/procedure categories, and operational indicators such as submission delay and provider monthly claim volume.

## Business Problem

Healthcare organizations need to identify suspicious claims efficiently without overwhelming fraud review teams. A useful fraud analytics workflow should help stakeholders answer:

- Where is fraud risk concentrated?
- Which claim types or statuses deserve closer review?
- Which providers show unusual claim patterns?
- Which operational metrics may help prioritize investigations?

## Tools Used

- PostgreSQL for data staging, cleaning, feature engineering, and analysis
- Jupyter Notebook for exploratory analysis and documentation
- Tableau Cloud for dashboard publishing
- GitHub for version control and portfolio presentation

## Data Preparation Summary

The raw dataset was loaded into a PostgreSQL staging table before transformation. This preserves the original file and creates a clean, auditable analytics layer.

Key cleaning steps:

- Standardized text fields with trimming and null handling
- Cast date and numeric fields into proper data types
- Converted fraud and chronic condition fields into boolean flags
- Replaced missing categorical values with `Unknown`
- Created derived date fields for trend analysis
- Created claim amount bands and approval-ratio fields
- Created high-claim and delayed-submission indicators

## Data Quality Findings

- 10,000 total claims
- 20 source columns
- 0 duplicate claim IDs
- 829 fraud-labeled claims
- 9,171 non-fraud claims
- 8.29% overall fraud rate
- Missing values were concentrated in insurance type, provider specialty, and prior visit count

## Analysis Performed

The SQL analysis answers questions across four major areas:

1. **Executive KPIs**
   - Total claims
   - Fraud rate
   - Submitted claim dollars
   - Approved claim dollars
   - Fraud-labeled claim dollars

2. **Fraud Segmentation**
   - Claim status
   - Provider specialty
   - Insurance type
   - Visit type
   - State

3. **Provider Risk**
   - Providers ranked by fraud rate
   - Providers ranked by fraud-labeled claim dollars
   - Providers with high monthly claim volume

4. **Operational Risk Indicators**
   - Claim amount bands
   - Approval ratio
   - Claim submission delay
   - Prior visits
   - Length of stay

## Initial Insights

Rejected and pending claims have much higher fraud rates than approved claims. This suggests claim status is an important fraud-risk segmentation variable.

General Practice has the highest fraud rate by specialty in the current dataset, followed by Internal Medicine and Orthopedics.

Claim amount and approval ratio are useful for prioritization because they connect fraud risk to financial exposure, not just claim counts.

Provider-level analysis is especially important because even a moderate fraud rate can represent high financial impact when provider volume is high.

## Tableau Dashboard Design

The dashboard is designed as a fraud monitoring tool with:

- KPI tiles across the top
- Fraud trend over time
- Fraud rate by claim status and provider specialty
- Geographic state map
- High-risk provider ranking table
- Filters for date, state, insurance type, specialty, visit type, and claim status

The dashboard is intended to help a stakeholder quickly move from summary risk to drill-down investigation.

## Recommendations

- Prioritize manual review for high-dollar claims with high-risk statuses.
- Monitor provider-level fraud rate and fraud-labeled dollars together.
- Use monthly trend monitoring to detect changes in risk patterns.
- Segment fraud review queues by claim status, specialty, and submitted claim amount band.
- Add external provider, patient, and historical investigation data in a real production setting.

## Limitations

This dataset is suitable for portfolio analysis, but a production fraud model would require more context, including provider location, patient history, claim line-item details, procedure descriptions, diagnosis groupings, historical investigations, and confirmed fraud outcomes.

## What This Project Demonstrates

This project demonstrates that I can take a raw dataset, define a business problem, clean and validate the data, write SQL analysis queries, prepare dashboard-ready outputs, and communicate insights clearly to business stakeholders.


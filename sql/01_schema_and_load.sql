/*
Healthcare Fraud Detection Project
Script 01: Create schemas, staging table, and load raw CSV

Run this script from the project root after creating and connecting to:
DATABASE healthcare_fraud
*/

CREATE SCHEMA IF NOT EXISTS raw;
CREATE SCHEMA IF NOT EXISTS analytics;

DROP TABLE IF EXISTS raw.healthcare_claims_raw;

CREATE TABLE raw.healthcare_claims_raw (
    provider_id TEXT,
    claim_id TEXT,
    patient_age TEXT,
    patient_gender TEXT,
    diagnosis_code TEXT,
    procedure_code TEXT,
    claim_amount TEXT,
    approved_amount TEXT,
    insurance_type TEXT,
    claim_submission_date TEXT,
    days_between_service_and_claim TEXT,
    number_of_claims_per_provider_monthly TEXT,
    provider_specialty TEXT,
    patient_state TEXT,
    claim_status TEXT,
    is_fraud TEXT,
    length_of_stay TEXT,
    visit_type TEXT,
    chronic_condition_flag TEXT,
    prior_visits_12m TEXT
);

/*
psql option:
\copy raw.healthcare_claims_raw FROM 'data/raw/healthcare_fraud_detection.csv' WITH (FORMAT csv, HEADER true);

pgAdmin option:
Right-click raw.healthcare_claims_raw > Import/Export Data > Import
File: data/raw/healthcare_fraud_detection.csv
Format: CSV
Header: Yes
*/


/*
Healthcare Fraud Detection Project
Script 02: Clean, type, validate, and feature engineer the raw claims data
*/

DROP TABLE IF EXISTS analytics.healthcare_claims_clean;

CREATE TABLE analytics.healthcare_claims_clean AS
WITH cleaned AS (
    SELECT
        NULLIF(TRIM(provider_id), '') AS provider_id,
        NULLIF(TRIM(claim_id), '') AS claim_id,
        CAST(NULLIF(TRIM(patient_age), '') AS INTEGER) AS patient_age,
        NULLIF(TRIM(patient_gender), '') AS patient_gender,
        NULLIF(TRIM(diagnosis_code), '') AS diagnosis_code,
        NULLIF(TRIM(procedure_code), '') AS procedure_code,
        CAST(NULLIF(TRIM(claim_amount), '') AS NUMERIC(12,2)) AS claim_amount,
        CAST(NULLIF(TRIM(approved_amount), '') AS NUMERIC(12,2)) AS approved_amount,
        COALESCE(NULLIF(TRIM(insurance_type), ''), 'Unknown') AS insurance_type,
        CAST(NULLIF(TRIM(claim_submission_date), '') AS DATE) AS claim_submission_date,
        CAST(NULLIF(TRIM(days_between_service_and_claim), '') AS INTEGER) AS days_between_service_and_claim,
        CAST(NULLIF(TRIM(number_of_claims_per_provider_monthly), '') AS INTEGER) AS number_of_claims_per_provider_monthly,
        COALESCE(NULLIF(TRIM(provider_specialty), ''), 'Unknown') AS provider_specialty,
        NULLIF(TRIM(patient_state), '') AS patient_state,
        NULLIF(TRIM(claim_status), '') AS claim_status,
        CASE WHEN TRIM(is_fraud) = '1' THEN TRUE ELSE FALSE END AS is_fraud,
        CAST(NULLIF(TRIM(length_of_stay), '') AS INTEGER) AS length_of_stay,
        NULLIF(TRIM(visit_type), '') AS visit_type,
        CASE WHEN TRIM(chronic_condition_flag) = '1' THEN TRUE ELSE FALSE END AS chronic_condition_flag,
        CAST(NULLIF(TRIM(prior_visits_12m), '') AS NUMERIC(6,2)) AS prior_visits_12m
    FROM raw.healthcare_claims_raw
)
SELECT
    *,
    EXTRACT(YEAR FROM claim_submission_date)::INTEGER AS claim_year,
    DATE_TRUNC('month', claim_submission_date)::DATE AS claim_month,
    CONCAT(EXTRACT(YEAR FROM claim_submission_date)::INTEGER, '-Q', EXTRACT(QUARTER FROM claim_submission_date)::INTEGER) AS claim_quarter,
    CASE
        WHEN claim_amount < 250 THEN '01. <$250'
        WHEN claim_amount < 500 THEN '02. $250-$499'
        WHEN claim_amount < 1000 THEN '03. $500-$999'
        WHEN claim_amount < 2000 THEN '04. $1,000-$1,999'
        ELSE '05. $2,000+'
    END AS claim_amount_band,
    CASE
        WHEN claim_amount > 0 THEN ROUND(approved_amount / claim_amount, 4)
        ELSE NULL
    END AS approval_ratio,
    CASE WHEN claim_amount >= 1000 THEN TRUE ELSE FALSE END AS high_claim_amount_flag,
    CASE WHEN days_between_service_and_claim >= 21 THEN TRUE ELSE FALSE END AS delayed_submission_flag,
    COALESCE(prior_visits_12m, 0) AS prior_visits_12m_imputed,
    CASE
        WHEN is_fraud THEN 1
        ELSE 0
    END AS fraud_flag_int
FROM cleaned;

ALTER TABLE analytics.healthcare_claims_clean
ADD CONSTRAINT healthcare_claims_clean_pk PRIMARY KEY (claim_id);

CREATE INDEX IF NOT EXISTS idx_claims_clean_provider ON analytics.healthcare_claims_clean (provider_id);
CREATE INDEX IF NOT EXISTS idx_claims_clean_month ON analytics.healthcare_claims_clean (claim_month);
CREATE INDEX IF NOT EXISTS idx_claims_clean_state ON analytics.healthcare_claims_clean (patient_state);
CREATE INDEX IF NOT EXISTS idx_claims_clean_fraud ON analytics.healthcare_claims_clean (is_fraud);

/*
Quality checks
These queries are intentionally included to show the validation process.
*/

-- Raw rows versus clean rows
SELECT 'raw_rows' AS check_name, COUNT(*) AS check_value FROM raw.healthcare_claims_raw
UNION ALL
SELECT 'clean_rows' AS check_name, COUNT(*) AS check_value FROM analytics.healthcare_claims_clean;

-- Duplicate claim ID check
SELECT
    claim_id,
    COUNT(*) AS record_count
FROM analytics.healthcare_claims_clean
GROUP BY claim_id
HAVING COUNT(*) > 1;

-- Missing required fields after cleaning
SELECT
    COUNT(*) FILTER (WHERE claim_id IS NULL) AS missing_claim_id,
    COUNT(*) FILTER (WHERE provider_id IS NULL) AS missing_provider_id,
    COUNT(*) FILTER (WHERE claim_submission_date IS NULL) AS missing_claim_date,
    COUNT(*) FILTER (WHERE claim_amount IS NULL) AS missing_claim_amount,
    COUNT(*) FILTER (WHERE approved_amount IS NULL) AS missing_approved_amount
FROM analytics.healthcare_claims_clean;

-- Numeric validity checks
SELECT
    COUNT(*) FILTER (WHERE claim_amount < 0) AS negative_claim_amounts,
    COUNT(*) FILTER (WHERE approved_amount < 0) AS negative_approved_amounts,
    COUNT(*) FILTER (WHERE approved_amount > claim_amount) AS approved_greater_than_claim,
    COUNT(*) FILTER (WHERE patient_age < 0 OR patient_age > 120) AS invalid_patient_ages
FROM analytics.healthcare_claims_clean;

-- Missingness review for fields with known source gaps
SELECT
    COUNT(*) FILTER (WHERE insurance_type = 'Unknown') AS unknown_insurance_type,
    COUNT(*) FILTER (WHERE provider_specialty = 'Unknown') AS unknown_provider_specialty,
    COUNT(*) FILTER (WHERE prior_visits_12m IS NULL) AS missing_prior_visits_12m
FROM analytics.healthcare_claims_clean;


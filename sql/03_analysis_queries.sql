/*
Healthcare Fraud Detection Project
Script 03: Analysis queries and Tableau-ready views
*/

-- Executive KPI summary
CREATE OR REPLACE VIEW analytics.vw_executive_kpis AS
SELECT
    COUNT(*) AS total_claims,
    SUM(fraud_flag_int) AS fraudulent_claims,
    ROUND(AVG(fraud_flag_int)::NUMERIC, 4) AS fraud_rate,
    SUM(claim_amount) AS total_claim_amount,
    SUM(approved_amount) AS total_approved_amount,
    SUM(claim_amount) FILTER (WHERE is_fraud) AS fraud_labeled_claim_amount,
    ROUND(AVG(claim_amount), 2) AS avg_claim_amount,
    ROUND(AVG(approval_ratio), 4) AS avg_approval_ratio
FROM analytics.healthcare_claims_clean;

-- Segment summary for Tableau bars and heatmaps
CREATE OR REPLACE VIEW analytics.vw_segment_summary AS
SELECT 'Claim Status' AS segment_type, claim_status AS segment_value,
       COUNT(*) AS total_claims, SUM(fraud_flag_int) AS fraud_claims,
       ROUND(AVG(fraud_flag_int)::NUMERIC, 4) AS fraud_rate,
       SUM(claim_amount) AS total_claim_amount,
       SUM(claim_amount) FILTER (WHERE is_fraud) AS fraud_claim_amount
FROM analytics.healthcare_claims_clean
GROUP BY claim_status
UNION ALL
SELECT 'Provider Specialty', provider_specialty,
       COUNT(*), SUM(fraud_flag_int), ROUND(AVG(fraud_flag_int)::NUMERIC, 4),
       SUM(claim_amount), SUM(claim_amount) FILTER (WHERE is_fraud)
FROM analytics.healthcare_claims_clean
GROUP BY provider_specialty
UNION ALL
SELECT 'Insurance Type', insurance_type,
       COUNT(*), SUM(fraud_flag_int), ROUND(AVG(fraud_flag_int)::NUMERIC, 4),
       SUM(claim_amount), SUM(claim_amount) FILTER (WHERE is_fraud)
FROM analytics.healthcare_claims_clean
GROUP BY insurance_type
UNION ALL
SELECT 'Visit Type', visit_type,
       COUNT(*), SUM(fraud_flag_int), ROUND(AVG(fraud_flag_int)::NUMERIC, 4),
       SUM(claim_amount), SUM(claim_amount) FILTER (WHERE is_fraud)
FROM analytics.healthcare_claims_clean
GROUP BY visit_type
UNION ALL
SELECT 'Patient State', patient_state,
       COUNT(*), SUM(fraud_flag_int), ROUND(AVG(fraud_flag_int)::NUMERIC, 4),
       SUM(claim_amount), SUM(claim_amount) FILTER (WHERE is_fraud)
FROM analytics.healthcare_claims_clean
GROUP BY patient_state
UNION ALL
SELECT 'Claim Amount Band', claim_amount_band,
       COUNT(*), SUM(fraud_flag_int), ROUND(AVG(fraud_flag_int)::NUMERIC, 4),
       SUM(claim_amount), SUM(claim_amount) FILTER (WHERE is_fraud)
FROM analytics.healthcare_claims_clean
GROUP BY claim_amount_band;

-- Monthly fraud trend
CREATE OR REPLACE VIEW analytics.vw_monthly_trends AS
SELECT
    claim_month,
    COUNT(*) AS total_claims,
    SUM(fraud_flag_int) AS fraud_claims,
    ROUND(AVG(fraud_flag_int)::NUMERIC, 4) AS fraud_rate,
    SUM(claim_amount) AS total_claim_amount,
    SUM(approved_amount) AS total_approved_amount,
    SUM(claim_amount) FILTER (WHERE is_fraud) AS fraud_claim_amount
FROM analytics.healthcare_claims_clean
GROUP BY claim_month
ORDER BY claim_month;

-- Provider risk ranking
CREATE OR REPLACE VIEW analytics.vw_provider_risk AS
SELECT
    provider_id,
    provider_specialty,
    COUNT(*) AS total_claims,
    SUM(fraud_flag_int) AS fraud_claims,
    ROUND(AVG(fraud_flag_int)::NUMERIC, 4) AS fraud_rate,
    SUM(claim_amount) AS total_claim_amount,
    SUM(approved_amount) AS total_approved_amount,
    SUM(claim_amount) FILTER (WHERE is_fraud) AS fraud_claim_amount,
    ROUND(AVG(claim_amount), 2) AS avg_claim_amount,
    ROUND(AVG(approval_ratio), 4) AS avg_approval_ratio,
    ROUND(AVG(days_between_service_and_claim), 2) AS avg_submission_delay_days,
    MAX(number_of_claims_per_provider_monthly) AS max_monthly_provider_claims,
    CASE
        WHEN COUNT(*) >= 20 AND AVG(fraud_flag_int) >= 0.20 THEN 'High'
        WHEN COUNT(*) >= 10 AND AVG(fraud_flag_int) >= 0.10 THEN 'Medium'
        ELSE 'Low'
    END AS risk_tier
FROM analytics.healthcare_claims_clean
GROUP BY provider_id, provider_specialty;

-- Diagnosis and procedure risk summary
CREATE OR REPLACE VIEW analytics.vw_code_risk AS
SELECT
    'Diagnosis' AS code_type,
    diagnosis_code AS code_value,
    COUNT(*) AS total_claims,
    SUM(fraud_flag_int) AS fraud_claims,
    ROUND(AVG(fraud_flag_int)::NUMERIC, 4) AS fraud_rate,
    SUM(claim_amount) AS total_claim_amount
FROM analytics.healthcare_claims_clean
GROUP BY diagnosis_code
UNION ALL
SELECT
    'Procedure' AS code_type,
    procedure_code AS code_value,
    COUNT(*) AS total_claims,
    SUM(fraud_flag_int) AS fraud_claims,
    ROUND(AVG(fraud_flag_int)::NUMERIC, 4) AS fraud_rate,
    SUM(claim_amount) AS total_claim_amount
FROM analytics.healthcare_claims_clean
GROUP BY procedure_code;

-- Example insight queries for README/reporting

SELECT * FROM analytics.vw_executive_kpis;

SELECT *
FROM analytics.vw_segment_summary
WHERE segment_type = 'Claim Status'
ORDER BY fraud_rate DESC;

SELECT *
FROM analytics.vw_segment_summary
WHERE segment_type = 'Provider Specialty'
ORDER BY fraud_rate DESC;

SELECT *
FROM analytics.vw_provider_risk
WHERE total_claims >= 10
ORDER BY risk_tier DESC, fraud_rate DESC, fraud_claim_amount DESC NULLS LAST
LIMIT 25;

SELECT *
FROM analytics.vw_monthly_trends
ORDER BY claim_month;


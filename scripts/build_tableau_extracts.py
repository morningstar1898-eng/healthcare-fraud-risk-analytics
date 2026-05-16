"""
Build Tableau-ready CSV extracts from the raw healthcare fraud dataset.

This script mirrors the SQL cleaning decisions so the project can be reviewed
even before connecting PostgreSQL to Tableau.
"""

from pathlib import Path

import pandas as pd


PROJECT_ROOT = Path(__file__).resolve().parents[1]
RAW_FILE = PROJECT_ROOT / "data" / "raw" / "healthcare_fraud_detection.csv"
OUTPUT_DIR = PROJECT_ROOT / "data" / "processed"


def clean_claims(df: pd.DataFrame) -> pd.DataFrame:
    df = df.copy()
    df.columns = [c.strip().lower() for c in df.columns]

    text_cols = [
        "provider_id",
        "claim_id",
        "patient_gender",
        "diagnosis_code",
        "procedure_code",
        "insurance_type",
        "provider_specialty",
        "patient_state",
        "claim_status",
        "visit_type",
    ]
    for col in text_cols:
        df[col] = df[col].astype("string").str.strip()

    df["insurance_type"] = df["insurance_type"].fillna("Unknown")
    df["provider_specialty"] = df["provider_specialty"].fillna("Unknown")
    df["claim_submission_date"] = pd.to_datetime(df["claim_submission_date"])
    df["claim_month"] = df["claim_submission_date"].dt.to_period("M").dt.to_timestamp()
    df["claim_year"] = df["claim_submission_date"].dt.year
    df["claim_quarter"] = (
        df["claim_submission_date"].dt.year.astype(str)
        + "-Q"
        + df["claim_submission_date"].dt.quarter.astype(str)
    )

    df["is_fraud_bool"] = df["is_fraud"].astype(bool)
    df["fraud_flag_int"] = df["is_fraud"].astype(int)
    df["chronic_condition_bool"] = df["chronic_condition_flag"].astype(bool)
    df["approval_ratio"] = (df["approved_amount"] / df["claim_amount"]).round(4)
    df["prior_visits_12m_imputed"] = df["prior_visits_12m"].fillna(0)
    df["high_claim_amount_flag"] = df["claim_amount"] >= 1000
    df["delayed_submission_flag"] = df["days_between_service_and_claim"] >= 21

    df["claim_amount_band"] = pd.cut(
        df["claim_amount"],
        bins=[0, 250, 500, 1000, 2000, float("inf")],
        labels=["01. <$250", "02. $250-$499", "03. $500-$999", "04. $1,000-$1,999", "05. $2,000+"],
        right=False,
    ).astype("string")

    return df


def segment_summary(df: pd.DataFrame, column: str, label: str) -> pd.DataFrame:
    out = (
        df.groupby(column, dropna=False)
        .agg(
            total_claims=("claim_id", "count"),
            fraud_claims=("fraud_flag_int", "sum"),
            fraud_rate=("fraud_flag_int", "mean"),
            total_claim_amount=("claim_amount", "sum"),
            fraud_claim_amount=("claim_amount", lambda s: s[df.loc[s.index, "is_fraud_bool"]].sum()),
        )
        .reset_index()
        .rename(columns={column: "segment_value"})
    )
    out.insert(0, "segment_type", label)
    out["fraud_rate"] = out["fraud_rate"].round(4)
    return out


def main() -> None:
    OUTPUT_DIR.mkdir(parents=True, exist_ok=True)

    claims = clean_claims(pd.read_csv(RAW_FILE))
    claims.to_csv(OUTPUT_DIR / "tableau_claims_clean.csv", index=False)

    monthly = (
        claims.groupby("claim_month")
        .agg(
            total_claims=("claim_id", "count"),
            fraud_claims=("fraud_flag_int", "sum"),
            fraud_rate=("fraud_flag_int", "mean"),
            total_claim_amount=("claim_amount", "sum"),
            total_approved_amount=("approved_amount", "sum"),
        )
        .reset_index()
    )
    monthly["fraud_rate"] = monthly["fraud_rate"].round(4)
    monthly.to_csv(OUTPUT_DIR / "tableau_monthly_trends.csv", index=False)

    provider_risk = (
        claims.groupby(["provider_id", "provider_specialty"])
        .agg(
            total_claims=("claim_id", "count"),
            fraud_claims=("fraud_flag_int", "sum"),
            fraud_rate=("fraud_flag_int", "mean"),
            total_claim_amount=("claim_amount", "sum"),
            total_approved_amount=("approved_amount", "sum"),
            fraud_claim_amount=("claim_amount", lambda s: s[claims.loc[s.index, "is_fraud_bool"]].sum()),
            avg_claim_amount=("claim_amount", "mean"),
            avg_approval_ratio=("approval_ratio", "mean"),
            avg_submission_delay_days=("days_between_service_and_claim", "mean"),
            max_monthly_provider_claims=("number_of_claims_per_provider_monthly", "max"),
        )
        .reset_index()
    )
    provider_risk["fraud_rate"] = provider_risk["fraud_rate"].round(4)
    provider_risk["risk_tier"] = "Low"
    provider_risk.loc[
        (provider_risk["total_claims"] >= 10) & (provider_risk["fraud_rate"] >= 0.10), "risk_tier"
    ] = "Medium"
    provider_risk.loc[
        (provider_risk["total_claims"] >= 20) & (provider_risk["fraud_rate"] >= 0.20), "risk_tier"
    ] = "High"
    provider_risk.to_csv(OUTPUT_DIR / "tableau_provider_risk.csv", index=False)

    segments = pd.concat(
        [
            segment_summary(claims, "claim_status", "Claim Status"),
            segment_summary(claims, "provider_specialty", "Provider Specialty"),
            segment_summary(claims, "insurance_type", "Insurance Type"),
            segment_summary(claims, "visit_type", "Visit Type"),
            segment_summary(claims, "patient_state", "Patient State"),
            segment_summary(claims, "claim_amount_band", "Claim Amount Band"),
        ],
        ignore_index=True,
    )
    segments.to_csv(OUTPUT_DIR / "tableau_segment_summary.csv", index=False)

    print("Created Tableau extracts:")
    for file in sorted(OUTPUT_DIR.glob("tableau_*.csv")):
        print(f"- {file}")


if __name__ == "__main__":
    main()


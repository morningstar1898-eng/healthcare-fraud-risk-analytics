"""
Generate professional healthcare fraud analytics charts.
Reads processed Tableau extracts and produces PNG visualizations.
"""

import pandas as pd
import matplotlib.pyplot as plt
import matplotlib.ticker as mticker
import numpy as np

# ── Style ────────────────────────────────────────────────────────────────
BG      = "#1a1a2e"
PANEL   = "#16213e"
ACCENT  = ["#0f9b8e", "#e94560", "#f0c929", "#1aa7ec", "#ff6f3c", "#845ec2"]
TEXT    = "#e0e0e0"
GRID    = "#2a2a4a"

plt.rcParams.update({
    "figure.facecolor": BG,
    "axes.facecolor": PANEL,
    "axes.edgecolor": GRID,
    "axes.labelcolor": TEXT,
    "xtick.color": TEXT,
    "ytick.color": TEXT,
    "text.color": TEXT,
    "grid.color": GRID,
    "grid.alpha": 0.4,
    "font.family": "sans-serif",
    "font.size": 11,
})

BASE = r"C:\Users\morni\OneDrive\Documents\New project\Healthcare Fraud Risk Analytics Project"
OUT  = f"{BASE}\\visuals"

seg = pd.read_csv(f"{BASE}\\data\\processed\\tableau_segment_summary.csv")
claims = pd.read_csv(f"{BASE}\\data\\processed\\tableau_claims_clean.csv")
trends = pd.read_csv(f"{BASE}\\data\\processed\\tableau_monthly_trends.csv")

# ── Chart 1: Fraud Rate by Claim Status ──────────────────────────────────
fig, ax = plt.subplots(figsize=(8, 5))
status = seg[seg["segment_type"] == "Claim Status"].sort_values("fraud_rate", ascending=True)
colors = [ACCENT[0] if r < 0.10 else ACCENT[1] for r in status["fraud_rate"]]
bars = ax.barh(status["segment_value"], status["fraud_rate"] * 100, color=colors, height=0.55)
for bar, rate in zip(bars, status["fraud_rate"]):
    ax.text(bar.get_width() + 0.4, bar.get_y() + bar.get_height()/2,
            f"{rate:.1%}", va="center", fontsize=12, fontweight="bold")
ax.set_xlabel("Fraud Rate (%)")
ax.set_title("Fraud Rate by Claim Status", fontsize=15, fontweight="bold", pad=12)
ax.set_xlim(0, 28)
ax.xaxis.set_major_formatter(mticker.FormatStrFormatter("%.0f%%"))
ax.grid(axis="x", linestyle="--")
fig.tight_layout()
fig.savefig(f"{OUT}\\fraud_rate_by_claim_status.png", dpi=180)
plt.close(fig)

# ── Chart 2: Claim Amount Distribution — Fraud vs Non-Fraud ─────────────
fig, ax = plt.subplots(figsize=(8, 5))
fraud = claims[claims["fraud_flag_int"] == 1]["claim_amount"]
legit = claims[claims["fraud_flag_int"] == 0]["claim_amount"]
bins = np.linspace(0, 3000, 40)
ax.hist(legit, bins=bins, alpha=0.7, color=ACCENT[0], label="Non-Fraud", edgecolor="none")
ax.hist(fraud, bins=bins, alpha=0.85, color=ACCENT[1], label="Fraud", edgecolor="none")
ax.set_xlabel("Claim Amount ($)")
ax.set_ylabel("Number of Claims")
ax.set_title("Claim Amount Distribution: Fraud vs Non-Fraud", fontsize=14, fontweight="bold", pad=12)
ax.legend(frameon=False, fontsize=11)
ax.xaxis.set_major_formatter(mticker.StrMethodFormatter("${x:,.0f}"))
ax.grid(axis="y", linestyle="--")
fig.tight_layout()
fig.savefig(f"{OUT}\\claim_amount_distribution.png", dpi=180)
plt.close(fig)

# ── Chart 3: Fraud Rate by Claim Amount Band ─────────────────────────────
fig, ax = plt.subplots(figsize=(8, 5))
bands = seg[seg["segment_type"] == "Claim Amount Band"].copy()
bands["label"] = bands["segment_value"].str.replace(r"^\d+\.\s*", "", regex=True)
bands = bands.sort_values("fraud_rate")
colors3 = [ACCENT[1] if r >= 0.20 else (ACCENT[2] if r >= 0.08 else ACCENT[0]) for r in bands["fraud_rate"]]
bars = ax.barh(bands["label"], bands["fraud_rate"] * 100, color=colors3, height=0.55)
for bar, rate in zip(bars, bands["fraud_rate"]):
    ax.text(bar.get_width() + 0.5, bar.get_y() + bar.get_height()/2,
            f"{rate:.1%}", va="center", fontsize=12, fontweight="bold")
ax.set_xlabel("Fraud Rate (%)")
ax.set_title("Fraud Rate Escalates with Claim Amount", fontsize=14, fontweight="bold", pad=12)
ax.set_xlim(0, 60)
ax.xaxis.set_major_formatter(mticker.FormatStrFormatter("%.0f%%"))
ax.grid(axis="x", linestyle="--")
fig.tight_layout()
fig.savefig(f"{OUT}\\fraud_rate_by_amount_band.png", dpi=180)
plt.close(fig)

# ── Chart 4: Fraud Rate by Provider Specialty ────────────────────────────
fig, ax = plt.subplots(figsize=(8, 5))
spec = seg[(seg["segment_type"] == "Provider Specialty") & (seg["segment_value"] != "Unknown")]
spec = spec.sort_values("fraud_rate", ascending=True)
colors4 = [ACCENT[1] if r == spec["fraud_rate"].max() else ACCENT[3] for r in spec["fraud_rate"]]
bars = ax.barh(spec["segment_value"], spec["fraud_rate"] * 100, color=colors4, height=0.55)
for bar, rate in zip(bars, spec["fraud_rate"]):
    ax.text(bar.get_width() + 0.1, bar.get_y() + bar.get_height()/2,
            f"{rate:.1%}", va="center", fontsize=12, fontweight="bold")
ax.set_xlabel("Fraud Rate (%)")
ax.set_title("Fraud Rate by Provider Specialty", fontsize=14, fontweight="bold", pad=12)
ax.set_xlim(0, 12)
ax.xaxis.set_major_formatter(mticker.FormatStrFormatter("%.1f%%"))
ax.axvline(x=8.29, color=ACCENT[2], linestyle="--", linewidth=1.2, label="Overall Avg (8.29%)")
ax.legend(frameon=False, fontsize=10, loc="lower right")
ax.grid(axis="x", linestyle="--")
fig.tight_layout()
fig.savefig(f"{OUT}\\fraud_rate_by_specialty.png", dpi=180)
plt.close(fig)

print("All charts saved to visuals/")

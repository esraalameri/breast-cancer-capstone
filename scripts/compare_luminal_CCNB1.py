
import pandas as pd
from scipy.stats import mannwhitneyu
import yaml

with open("config/config.yaml") as f:
    config = yaml.safe_load(f)


# Load processed TCGA-BRCA data
df = pd.read_csv(
    "data/processed/breast_cancer_expression.csv"
)

# Extract CCNB1 expression for Luminal A and Luminal B
lumA = df.loc[
    df["PAM50Call_RNAseq"] == "LumA", "CCNB1"
].dropna()

lumB = df.loc[
    df["PAM50Call_RNAseq"] == "LumB", "CCNB1"
].dropna()

# Perform Mann-Whitney U test
statistic, p_value = mannwhitneyu(
    lumA,
    lumB,
    alternative=config["statistics"]["alternative"]
)

print("CCNB1: Luminal A vs Luminal B")
print(f"Luminal A median: {lumA.median():.4f}")
print(f"Luminal B median: {lumB.median():.4f}")
print(f"U statistic: {statistic:.4f}")
print(f"P-value: {p_value:.4e}")


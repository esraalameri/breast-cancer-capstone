
import yaml
import pandas as pd
import seaborn as sns
import matplotlib.pyplot as plt
from pathlib import Path

# Load analysis settings
with open("config/config.yaml") as f:
    config = yaml.safe_load(f)

genes = config["luminal_comparison"]["genes"]
subtypes = config["luminal_comparison"]["subtypes"]

# Load processed breast cancer data
df = pd.read_csv(
    "data/processed/breast_cancer_expression.csv"
)

# Keep only Luminal A and Luminal B
luminal = df[
    df["PAM50Call_RNAseq"].isin(subtypes)
].copy()

# Genes to compare


# Create three side-by-side boxplots
fig, axes = plt.subplots(1, len(genes), figsize=(5 * len(genes), 5), squeeze=False)

for ax, gene in zip(axes.ravel(), genes):
    sns.boxplot(
        data=luminal,
        x="PAM50Call_RNAseq",
        y=gene,
        order=subtypes,
        ax=ax
    )

    ax.set_title(gene)
    ax.set_xlabel("Molecular subtype")
    ax.set_ylabel("Expression (log2 normalised count + 1)")

fig.suptitle(
    "Gene Expression Differences Between Luminal A and Luminal B",
    fontsize=14
)

plt.tight_layout()

# Save figure
Path("results/figures").mkdir(parents=True, exist_ok=True)

plt.savefig(
    "results/figures/luminal_gene_comparison.png",
    dpi=300,
    bbox_inches="tight"
)

plt.show()

print("Combined luminal comparison figure saved successfully!")

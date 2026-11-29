# Exploring Gene Expression Differences Across Molecular Subtypes of Breast Cancer

## Project Overview

This project investigates differences in gene expression across molecular subtypes of breast cancer using publicly available transcriptomic data from The Cancer Genome Atlas (TCGA).

The project was developed as part of CBIO7501 – The Art of Reproducible Research at Mohamed bin Zayed University of Artificial Intelligence (MBZUAI).

## Research Question

How do the expression patterns of selected breast cancer-associated genes differ across PAM50 molecular subtypes?

The analysis focuses on eight genes associated with hormone receptor signalling, cell proliferation, DNA repair and tumour suppression:

- ESR1 and PGR
- ERBB2
- MKI67 and CCNB1
- BRCA1 and BRCA2
- TP53

## Dataset

Gene expression and clinical data were obtained from [UCSC Xena](https://xenabrowser.net/) using the TCGA Breast Cancer (BRCA) cohort.

The final analysis includes 956 samples with available PAM50 subtype classifications.

| Molecular subtype | Samples |
|---|---:|
| Luminal A | 434 |
| Luminal B | 194 |
| Basal-like | 142 |
| Normal-like | 119 |
| HER2-enriched | 67 |
| **Total** | **956** |

Raw data are downloaded automatically and verified using SHA-256 checksums.

## Repository Structure

```text
breast-cancer-capstone/
├── config/
│   └── checksums.sha256
├── data/
│   ├── raw/
│   └── processed/
├── scripts/
├── results/
│   ├── figures/
│   └── workflow_dag.png
├── Snakefile
├── pixi.toml
├── pixi.lock
├── report.qmd
├── report.html
├── .gitignore
└── README.md
```

## Reproducing the Analysis

### Requirements

- Git
- [Pixi](https://pixi.sh/)
- Internet connection for downloading dependencies and datasets

The current environment is configured for Apple Silicon macOS (osx-arm64).

### 1. Clone the repository

```bash
git clone https://github.com/esraalameri/breast-cancer-capstone.git
cd breast-cancer-capstone
```

### 2. Install the computational environment

```bash
pixi install --locked
```

### 3. Preview the workflow

```bash
pixi run dry-run
```

### 4. Reproduce the analysis

```bash
pixi run reproduce
```

To force all workflow steps to run again:

```bash
pixi run reproduce-all
```

### 5. Generate the workflow DAG

```bash
pixi run dag
```

## Computational Workflow

The analysis is automated using Snakemake and consists of:

1. Data acquisition and checksum verification.
2. Data preprocessing and PAM50 subtype assignment from clinical annotations.
3. Gene expression visualisation.
4. Statistical comparisons between molecular subtypes.
5. Automated rendering of the scientific report using Quarto.

![Snakemake workflow DAG](results/workflow_dag.png)

## Statistical Analysis

- Kruskal–Wallis test for ESR1 expression across molecular subtypes.
- Pairwise Mann–Whitney U tests with Holm multiple-testing correction.
- Mann–Whitney U tests comparing MKI67 and CCNB1 expression between Luminal A and Luminal B.
- Gene-wise standardisation of subtype median expression for heatmap visualisation.

## Key Findings

- ESR1 expression differed significantly across molecular subtypes.
- ERBB2 expression was highest in the HER2-enriched subtype.
- MKI67 and CCNB1 expression were significantly higher in Luminal B than Luminal A.
- PGR expression was highest in the Luminal A subtype.

![Luminal subtype comparison](results/figures/luminal_gene_comparison.png)

![Gene expression heatmap](results/figures/eight_gene_heatmap.png)

These findings are consistent with established biological differences between breast cancer molecular subtypes. However, they should be interpreted in the context of the expression-based PAM50 classification.

## Scientific Report

The complete scientific report, including methodology, statistical results, figures, discussion and limitations, is available in [report.html](report.html).

The report source is provided in [report.qmd](report.qmd) and is rendered automatically as part of the Snakemake workflow.

## Reproducibility

This project incorporates the following reproducible research practices:

- Git version control.
- Dependency management using Pixi.
- Locked software dependencies through pixi.lock.
- Automated workflow execution using Snakemake.
- Automated data acquisition and SHA-256 verification.
- Dynamic scientific reporting using Quarto.
- Separation of raw data, processed data, analysis scripts and results.

Raw and processed datasets are excluded from version control and can be regenerated through the workflow.

## Data Source

- The Cancer Genome Atlas (TCGA) Breast Cancer cohort.
- UCSC Xena: https://xenabrowser.net/

## Author

Esraa Alameri
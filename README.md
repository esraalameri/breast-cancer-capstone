# Exploring Gene Expression Differences Across Molecular Subtypes of Breast Cancer

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24917957.svg)](https://doi.org/10.5281/zenodo.24917957)



[![Reproduce](https://github.com/esraalameri/breast-cancer-capstone/actions/workflows/reproduce.yml/badge.svg?branch=main)](https://github.com/esraalameri/breast-cancer-capstone/actions/workflows/reproduce.yml)
[![Docker Reproduce](https://github.com/esraalameri/breast-cancer-capstone/actions/workflows/docker.yml/badge.svg?branch=main)](https://github.com/esraalameri/breast-cancer-capstone/actions/workflows/docker.yml)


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
├── .github/
│   └── workflows/
│       └── reproduce.yml
├── config/
│   └── config.yaml
├── metadata/
│   └── checksums.sha256
├── data/                     # Generated locally
│   ├── raw/
│   └── processed/
├── scripts/
├── results/                  # Generated locally
│   ├── figures/
│   ├── workflow_dag.png
│   └── statistical outputs
├── Snakefile
├── pixi.toml
├── pixi.lock
├── reports/
│   └── report.qmd
├── _quarto.yml
├── report.html               # Generated locally
├── CITATION.cff
├── LICENSE
├── .gitignore
└── README.md
```

The data directory, results directory and rendered HTML report
are generated during reproduction and are not tracked by Git.

## Reproducing the Analysis

### Requirements

- Git
- [Pixi](https://pixi.sh/) (tested with version 0.83.0)
- Internet connection for downloading dependencies and datasets

The locked environment supports Apple Silicon macOS (`osx-arm64`) and Linux x86-64 (`linux-64`). Both platforms have been tested through local execution and GitHub Actions, respectively. Other platforms have not been tested.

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

To force all workflow steps to run again, including data acquisition if required (requires additional time, storage and internet access):

```bash
pixi run reproduce-all
```

### 5. Generate the workflow DAG

```bash
pixi run dag
```


## Expected Outputs

A successful execution of `pixi run reproduce` generates:

| Output | Description |
|---|---|
| `data/processed/breast_cancer_expression.csv` | Processed gene expression and subtype data |
| `results/figures/` | Six gene expression figures |
| `results/esr1_pairwise_tests.csv` | Pairwise statistical comparisons |
| `results/mki67_luminal_test.txt` | MKI67 statistical comparison |
| `results/ccnb1_luminal_test.txt` | CCNB1 statistical comparison |
| `results/workflow_dag.png` | Workflow dependency graph |
| `report.html` | Self-contained scientific report |

The workflow should complete without errors. Running it again
without changing inputs should report that the requested outputs
are up to date.

## Computational Workflow

The analysis is automated using Snakemake and consists of:

1. Data acquisition and checksum verification.
2. Data preprocessing and integration of existing PAM50 subtype annotations.
3. Gene expression visualisation.
4. Statistical comparisons between molecular subtypes.
5. Automated rendering of the scientific report using Quarto.

The workflow DAG is generated automatically during reproduction and saved to `results/workflow_dag.png`.


## Analysis Configuration

Shared analysis parameters are stored in `config/config.yaml`.

The configuration includes:

- Selected breast cancer-associated genes.
- PAM50 molecular subtype order.
- Statistical significance threshold.
- Multiple-testing correction method.
- Statistical test alternative.

Relevant Snakemake rules declare the configuration file as an input, allowing downstream results to be regenerated when parameters change.

Changes to the research design may also require updating the biological interpretations in the report.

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

The luminal subtype comparison is generated at `results/figures/luminal_gene_comparison.png`.

The gene expression heatmap is generated at `results/figures/eight_gene_heatmap.png`.

These findings are consistent with established biological differences between breast cancer molecular subtypes. However, they should be interpreted in the context of the expression-based PAM50 classification.

### Expected Numerical Results

The following reference values can be used to verify
successful reproduction of the analysis.

| Result | Expected value |
|---|---:|
| Analysed samples | 956 |
| Selected genes | 8 |
| PAM50 subtypes | 5 |
| ESR1 Kruskal-Wallis statistic | 566.7259 |
| ESR1 Kruskal-Wallis p-value | 2.46e-121 |
| ESR1 LumA vs LumB adjusted p-value | 0.117 |
| MKI67 LumA vs LumB p-value | 8.23e-44 |
| CCNB1 LumA vs LumB p-value | 1.77e-49 |
| Median ERBB2 expression in HER2-enriched | 16.3704 |

Values are rounded for readability. Full numerical
results are generated by the analysis workflow.

## Scientific Report

The complete scientific report, including methodology, statistical results, figures, discussion and limitations, is generated as `report.html` when the workflow is executed. Open this file in a web browser after reproduction.

The report source is provided in [reports/report.qmd](reports/report.qmd) and is rendered automatically as part of the Snakemake workflow.

## Reproducibility

This project incorporates the following reproducible research practices:

- Git version control.
- Dependency management using Pixi.
- Locked software dependencies through pixi.lock.
- Automated workflow execution using Snakemake.
- Automated data acquisition and SHA-256 verification.
- Dynamic scientific reporting using Quarto.
- Separation of raw data, processed data, analysis scripts and results.

Raw data, processed data, generated figures, statistical outputs and the rendered HTML report are excluded from version control. They are downloaded or regenerated automatically through the workflow. Raw datasets are retained without modification.


## Continuous Integration

GitHub Actions automatically tests reproducibility in a clean Linux environment using the locked Pixi environment.

The workflow installs dependencies and executes the complete Snakemake analysis, including data acquisition, statistical analysis, figure generation and report rendering.

Workflow status and generated artifacts are available from the repository's Actions page:

https://github.com/esraalameri/breast-cancer-capstone/actions

Generated artifacts are retained for a limited period.


## Data Source and Availability

The project uses publicly available TCGA-BRCA datasets obtained through UCSC Xena.

- Expression dataset: TCGA-BRCA HiSeqV2 gene expression.
- Clinical dataset: TCGA-BRCA clinical phenotype matrix containing PAM50 annotations.

Original download URLs:

- https://tcga.xenahubs.net/download/TCGA.BRCA.sampleMap/HiSeqV2.gz
- https://tcga.xenahubs.net/download/TCGA.BRCA.sampleMap/BRCA_clinicalMatrix

Data portal: https://xenabrowser.net/

The datasets are downloaded automatically by `scripts/download_data.py`.

Expected SHA-256 checksums are recorded in `metadata/checksums.sha256`. Downloaded files are verified before downstream analysis.

No privately collected patient data are included in this repository.

### Data Provenance and Access Terms

- Initial data preparation recorded: 18 November 2026.
- Automated data acquisition and checksum verification
  implemented: 29 November 2026.
- Exact original download date was not recorded.
- Dataset version integrity is established using SHA-256
  checksums rather than download dates alone.
- Access category: publicly available, open-access
  TCGA data distributed through UCSC Xena.
- Reuse requires appropriate acknowledgement of the
  original data providers.

Official data access and usage guidance:

- NCI GDC: https://gdc.cancer.gov/about-gdc/gdc-faqs
- UCSC Xena: https://ucsc-xena.gitbook.io/project/public-data-we-host/tcga

## Licensing

- Source code: MIT License. See `LICENSE`.
- Original report text and author-generated figures: Creative Commons Attribution 4.0 International (CC BY 4.0).
- Original TCGA datasets: subject to the applicable original data access and use terms. This project does not relicense third-party datasets.

CC BY 4.0: https://creativecommons.org/licenses/by/4.0/

TCGA information: https://www.cancer.gov/ccg/research/genome-sequencing/tcga

## Citation

Citation metadata is provided in `CITATION.cff`.

Please cite this project and acknowledge the original TCGA and UCSC Xena data sources when reusing the analysis.

## Author

Esraa Alameri

## Hardware Requirements

- Standard laptop or desktop computer.
- CPU-based analysis; no GPU required.
- Supported platforms: osx-arm64 and linux-64.
- Tested on an Apple M1 MacBook Pro and Linux
  through GitHub Actions.
- Sufficient disk space for dependencies, datasets
  and generated results.
- Internet access for installation and data acquisition.

Minimum RAM and storage requirements have not
been formally benchmarked.


## Contact and Issue Reporting

For questions, reproducibility problems or suggestions,
please open an issue on GitHub:

https://github.com/esraalameri/breast-cancer-capstone/issues

When reporting an error, include your operating system,
Pixi version, the command executed and the error message.

## Docker Reproduction

The Dockerfile installs the exact dependencies specified
in `pixi.lock`.

Build the container:

```bash
docker build --platform linux/amd64 -t breast-cancer-capstone:local .
```

Run the complete workflow:

```bash
docker run --platform linux/amd64 --name capstone-test breast-cancer-capstone:local
```

Extract the generated outputs:

```bash
docker cp capstone-test:/app/report.html report.html
docker cp capstone-test:/app/results results
```

Full containerised reproduction was successfully validated
on native AMD64 Linux through GitHub Actions.

Local Docker testing on Apple Silicon reproduced the
scientific analysis but encountered a Jupyter kernel
startup timeout during Quarto rendering. AMD64 emulation
is a suspected cause but has not been confirmed.

Native Pixi reproduction remains supported on Apple Silicon.

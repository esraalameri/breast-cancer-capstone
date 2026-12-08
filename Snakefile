
rule all:
    input:
        "results/figures/esr1_boxplot.png",
        "results/figures/mki67_boxplot.png",
        "results/figures/ERBB2_boxplot.png",
        "results/figures/PGR_boxplot.png",
        "results/figures/luminal_gene_comparison.png",
        "results/figures/eight_gene_heatmap.png",
        "results/esr1_pairwise_tests.csv",
        "results/mki67_luminal_test.txt",
        "results/ccnb1_luminal_test.txt",
        "report.html"
        

rule download_data:
    input:
        code="scripts/download_data.py",
        checksums="metadata/checksums.sha256"
    output:
        expression="data/raw/TCGA.BRCA.sampleMap_HiSeqV2.gz",
        clinical="data/raw/TCGA.BRCA.sampleMap_BRCA_clinicalMatrix"
    shell:
        "python {input.code}"

rule prepare_data:
    input:
        config="config/config.yaml",
        expression="data/raw/TCGA.BRCA.sampleMap_HiSeqV2.gz",
        clinical="data/raw/TCGA.BRCA.sampleMap_BRCA_clinicalMatrix",
        code="scripts/prepare_data.py"
    output:
        "data/processed/breast_cancer_expression.csv"
    shell:
        "python {input.code}"


rule plot_esr1:
    input:
        data="data/processed/breast_cancer_expression.csv",
        code="scripts/plot_esr1.py",
        config="config/config.yaml"
    output:
        "results/figures/esr1_boxplot.png"
    shell:
        "MPLBACKEND=Agg python {input.code}"


rule plot_mki67:
    input:
        data="data/processed/breast_cancer_expression.csv",
        code="scripts/plot_mki67.py",
        config="config/config.yaml"
    output:
        "results/figures/mki67_boxplot.png"
    shell:
        "MPLBACKEND=Agg python {input.code}"


rule plot_erbb2:
    input:
        data="data/processed/breast_cancer_expression.csv",
        code="scripts/plot_erbb2.py",
        config="config/config.yaml"
    output:
        "results/figures/ERBB2_boxplot.png"
    shell:
        "MPLBACKEND=Agg python {input.code}"


rule plot_pgr:
    input:
        data="data/processed/breast_cancer_expression.csv",
        code="scripts/plot_pgr.py",
        config="config/config.yaml"
    output:
        "results/figures/PGR_boxplot.png"
    shell:
        "MPLBACKEND=Agg python {input.code}"


rule statistical_analysis:
    input:
        data="data/processed/breast_cancer_expression.csv",
        code="scripts/statistical_analysis.py",
        config="config/config.yaml"
    output:
        "results/esr1_pairwise_tests.csv"
    shell:
        "python {input.code}"


rule compare_luminal_mki67:
    input:
        data="data/processed/breast_cancer_expression.csv",
        code="scripts/compare_luminal.py",
        config="config/config.yaml"
    output:
        "results/mki67_luminal_test.txt"
    shell:
        "python {input.code} > {output}"


rule compare_luminal_ccnb1:
    input:
        data="data/processed/breast_cancer_expression.csv",
        code="scripts/compare_luminal_CCNB1.py",
        config="config/config.yaml"
    output:
        "results/ccnb1_luminal_test.txt"
    shell:
        "python {input.code} > {output}"


rule plot_luminal_comparison:
    input:
        data="data/processed/breast_cancer_expression.csv",
        code="scripts/plot_luminal_comparison.py",
        config="config/config.yaml"
    output:
        "results/figures/luminal_gene_comparison.png"
    shell:
        "MPLBACKEND=Agg python {input.code}"


rule plot_heatmap:
    input:
        data="data/processed/breast_cancer_expression.csv",
        code="scripts/plot_heatmap.py",
        config="config/config.yaml"
    output:
        "results/figures/eight_gene_heatmap.png"
    shell:
        "MPLBACKEND=Agg python {input.code}"
rule generate_dag:
    input:
        "Snakefile"
    output:
        "results/workflow_dag.png"
    shell:
        "mkdir -p results && dot -c && snakemake --dag | dot -Tpng -o {output}"
rule render_report:
    input:
        report="reports/report.qmd",
        quarto_config="_quarto.yml",
        environment="pixi.lock",
        raw_expression="data/raw/TCGA.BRCA.sampleMap_HiSeqV2.gz",
        config="config/config.yaml",
        data="data/processed/breast_cancer_expression.csv",
        esr1="results/figures/esr1_boxplot.png",
        mki67="results/figures/mki67_boxplot.png",
        erbb2="results/figures/ERBB2_boxplot.png",
        pgr="results/figures/PGR_boxplot.png",
        luminal="results/figures/luminal_gene_comparison.png",
        heatmap="results/figures/eight_gene_heatmap.png",
        esr1_stats="results/esr1_pairwise_tests.csv",
        mki67_stats="results/mki67_luminal_test.txt",
        ccnb1_stats="results/ccnb1_luminal_test.txt",
        dag="results/workflow_dag.png"
    output:
        "report.html"
    shell:
        "quarto render {input.report} && mv reports/report.html {output}"

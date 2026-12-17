# Differential Gene Expression Analysis of Wild-Type and Δsnf2 Knockout Yeast Using RNA-seq

## 1. Introduction

The overarching objective of this project is to investigate differences in gene expression between wild-type (WT) and Δsnf2 knockout *Saccharomyces cerevisiae* using the Schurch/Gierliński yeast RNA-seq dataset (ENA accession: `PRJEB5348`).

The main aim is to understand the transcriptional consequences of deleting the *SNF2* gene and identify other genes whose expression changes as a result of this knockout.

The dataset contains 12 samples, consisting of six wild-type samples and six Δsnf2 knockout samples. The Ensembl yeast reference transcriptome (`R64-1-1`) was used for transcript quantification.

An RNA-seq analysis pipeline was implemented using Snakemake to process the sequencing reads, quantify transcript abundance, summarise gene expression and identify differentially expressed genes.

In particular, the analysis investigates whether deleting *SNF2* results in significant changes in gene expression and how different pipeline parameters influence the final results.

## 2. Methodology

### 2.1 Snakemake workflow

The RNA-seq analysis was performed using a Snakemake workflow consisting of the following tools and stages:

* **Fastp:** Used to clean and filter raw FASTQ sequencing reads. It removes low-quality bases, trims reads and discards reads that do not meet the specified minimum length requirement.
* **Salmon:** Used for transcript-level quantification. A Salmon index was created using the reference transcriptome and a k-mer length of 31. Salmon then estimated the abundance of transcripts in each sample.
* **Gene mapping (tx2gene):** A transcript-to-gene mapping file was used to associate transcript-level quantification with their corresponding genes. This allowed gene-level differential expression analysis.
* **DESeq2:** Used to compare gene expression between WT and Δsnf2 samples. It estimates differential expression, calculates log2 fold changes and performs statistical testing with multiple-testing correction.
* **MultiQC:** Used to collect and summarise quality-control reports from the different tools. It provides an overview of sequencing quality, filtering, alignment and quantification results across all samples.

### 2.2 Default parameters

The initial analysis was performed using the default parameters defined in the `config.yaml` file.

* The Fastp parameters determine the minimum acceptable Phred quality score and the minimum read length after trimming.
* The Salmon k-mer length was set to 31. A `k <= 31` should be chosen possibly due to the size of reads. This is because in the mapping, if there is a mismatch in the middle of the read it wouldn't be able to map to the transciptome even if all the other bases are a perfect match at the location.
* The deseq2 parameters of `padj: 0.05` and `lfc_threshold: 0`.

### 2.3 Default Snakemake dry run

Before executing the workflow, a Snakemake dry run was performed to identify the jobs required.

| Rule | Number of jobs |
| :--- | :--- |
| `fastp` | 12 |
| `salmon_index` | 1 |
| `tx2gene` | 1 |
| `salmon_quant` | 12 |
| `deseq2` | 1 |
| `multiqc` | 1 |
| `all` | 1 |
| **Total** | **29** |

The dry run identified 29 jobs in total. This confirmed that the workflow contained the expected processing steps for all 12 samples.

## 3. Results and analysis: Default parameters

### 3.1 Principal Component Analysis (PCA)

<img width="620" height="359" alt="image" src="https://github.com/user-attachments/assets/5ae5cdb9-13bf-402c-9c8c-e1ef2786cbba" />

The PCA plot was used to visualise similarities and differences between the gene expression profiles of the WT and Δsnf2 samples.
The 72% variance between sample groups indicates that the WT and Δsnf2 samples have different overall gene expression profiles.
And there is a much smaller variation in between the respective sample groups.

### 3.2 Volcano plot

<img width="620" height="359" alt="image" src="https://github.com/user-attachments/assets/2f15b7d7-bcf3-4f48-a375-19631a8e3666" />

The volcano plot was used to visualise differential gene expression between WT and Δsnf2 samples.
The x-axis represents the log2 fold change, while the y-axis represents the negative logarithm of the p-value.
Genes further away from zero on the x-axis exhibit larger expression differences. Genes positioned higher on the y-axis have stronger statistical evidence for differential expression.
The direction of expression change is interpreted as follows:

* **Positive log2 fold change:** Higher expression in the Δsnf2 condition.
* **Negative log2 fold change:** Lower expression in the Δsnf2 condition.

The volcano plot, together with the PCA, provides evidence that the knockout condition is associated with differences in gene expression compared with wild type.

### 3.3 DESeq2 analysis

One particularly important result was the differential expression of `YOR290C`, which corresponds to *SNF2*.

The following results were obtained:

| DESeq2 parameter | YOR290C |
| :--- | :--- |
| `baseMean` | 126.71 |
| `log2FoldChange` | -10.1438 |
| `lfcSE` | 0.8399 |
| Wald statistic | -12.0767 |
| p-value | 1.40 × 10⁻³³ |
| Adjusted p-value | 1.53 × 10⁻³¹ |

The log2 fold change of -10.1438 indicates a substantial reduction in *SNF2* expression in the knockout samples compared with WT.
This is consistent with the expected effect of deleting *SNF2*.

*SNF2* encodes a catalytic component of the SWI/SNF chromatin-remodelling complex. This complex regulates gene expression by modifying chromatin structure and influencing DNA accessibility.

Consequently, deleting *SNF2* may influence the expression of numerous other genes involved in cellular processes and transcriptional regulation.

The identification of *SNF2* as strongly downregulated provides an important confirmation of the expected knockout-associated expression pattern. However, additional differentially expressed genes must be examined to establish the broader biological consequences of the deletion.

### 3.4 Sequencing quality assessment

The Fastp and MultiQC reports indicated that most sequencing reads passed the filtering process.
The number of reads classified as low quality was relatively small compared with the number of reads passing filtering. Very few reads were removed due to excessive ambiguous bases (N).
This suggests that the sequencing data were generally of acceptable quality and that extensive read loss did not occur during preprocessing.
Overall, the default workflow produced usable sequencing data for downstream differential expression analysis.

## 4. Results and analysis: Modified parameters

Two parameters were modified to investigate their effects on sequencing quality and differential expression analysis:

1. Minimum read length was increased from 30 bp to 40 bp.
2. The DESeq2 log2 fold-change threshold was increased from 0 to 0.5.

These parameters affect different stages of the Snakemake workflow.

### 4.1 Effect of increasing the minimum read length to 40 bp

* **Parameter changed:** Fastp `length_required`
* **Original value:** 30 bp
* **New value:** 40 bp
* **Snakemake rule affected:** `fastp`

The minimum read length was increased from 30 bp to 40 bp to investigate whether removing shorter reads would improve sequencing quality and downstream differential expression results.

The MultiQC report showed the following results:

<img width="940" height="307" alt="image" src="https://github.com/user-attachments/assets/1f8e9e2a-4da2-48e2-bfb2-812e6400f056" />

| Quality metric | Observed range |
| :--- | :--- |
| Percentage aligned | 78.5–85.8% |
| Duplication | 30.0–37.1% |
| GC content | 42.5–44.0% |
| Passing-filter reads | 99.5–99.6% |

The alignment percentages remained relatively consistent across the samples, indicating that the stricter minimum read length did not substantially affect mapping efficiency.

The DESeq2 analysis continued to identify *SNF2* (`YOR290C`) as strongly downregulated, with a log2 fold change of approximately -10.14 and an adjusted p-value of 1.53 × 10⁻³¹.
The PCA and volcano plots also remained visually unchanged compared with the original analysis.

Overall, increasing the minimum read length from 30 bp to 40 bp did not produce a noticeable improvement in sequencing quality, mapping efficiency or differential expression results.
Therefore, the original minimum read length of 30 bp was considered sufficient for this dataset.

### 4.2 Effect of increasing the lfc_threshold to 0.5

* **Parameter changed:** `lfc_threshold`
* **Original value:** 0
* **New value:** 0.5
* **Snakemake rule affected:** `deseq2`

The log2 fold-change threshold was increased to 0.5 to investigate how requiring a minimum expression difference affects the identification of differentially expressed genes.

A threshold of 0.5 corresponds to an approximately 1.41-fold expression change.

The threshold is applied symmetrically:

* `log2FC` greater than +0.5 indicates an increase exceeding the specified threshold.
* `log2FC` below -0.5 indicates a decrease exceeding the specified threshold.

Importantly, when `lfc_threshold` is passed to the DESeq2 `results()` function as `lfcThreshold`, it changes the statistical hypothesis being tested.

With the default threshold of zero, the analysis tests whether gene expression differs from zero log2 fold change.
With a threshold of 0.5, the analysis tests whether the absolute log2 fold change exceeds 0.5.


<img width="620" height="359" alt="image" src="https://github.com/user-attachments/assets/7e2003d9-5668-467c-82bb-b44aa8821d25" />

This means that genes must demonstrate evidence of an expression difference greater than the specified threshold to be considered statistically significant.
The volcano plot changed slightly following this modification. This is expected because the statistical testing criteria changed, potentially altering the p-values and adjusted p-values of some genes.

The change does not mean that the underlying gene expression measurements changed. Instead, the statistical criteria for identifying differentially expressed genes became more stringent.

The modified threshold therefore places greater emphasis on genes showing expression differences that exceed the specified minimum effect size.
The updated DESeq2 results should be used to determine how many genes remained significant, how many were upregulated or downregulated, and whether *SNF2* remained statistically significant.

## 5. Comparison of parameter changes

| Parameter | Default value | Modified value | Main observed effect |
| :--- | :--- | :--- | :--- |
| Minimum read length | 30 bp | 40 bp | No substantial change in sequencing quality or downstream results. |
| `lfc_threshold` | 0 | 0.5 | Slight change in volcano plot due to a different statistical hypothesis. |

### 5.1 Snakemake rules affected

| Snakemake rule | Parameter change |
| :--- | :--- |
| `fastp` | Minimum read length increased from 30 bp to 40 bp. |
| `salmon_index` | No change. |
| `salmon_quant` | No direct parameter change, but may need to rerun if Fastp outputs change. |
| `tx2gene` | No change. |
| `deseq2` | `lfc_threshold` increased from 0 to 0.5. |
| `multiqc` | May rerun to update the combined reports. |
| `all` | Remains the final aggregation rule. |

The precise number of jobs in the modified dry run depends on the input/output dependencies and the existing files in the Snakemake working directory.

## 6. Main biological findings

The main biological finding from the default analysis is the strong downregulation of *SNF2* (`YOR290C`) in the Δsnf2 knockout condition.
The observed log2 fold change of -10.1438 and adjusted p-value of 1.53 × 10⁻³¹ provide strong statistical evidence for this difference.

Since *SNF2* is involved in chromatin remodelling and transcriptional regulation, its deletion may affect the expression of other genes throughout the yeast genome.

The PCA and volcano plots suggest that the knockout is associated with broader transcriptional changes.

Several other genes, including `YHR215C`, `YML123C`, `YHR136C` and `YGR234W`, also show statistically significant decreases in expression in the dese2 results.

However, `YCL058W-A` and `YHL049C` have adjusted p-values greater than 0.05. Despite their large negative fold changes, they should not be classified as statistically significant.

## 7. Conclusions that remained consistent across runs

Several conclusions remained consistent despite changing the analysis parameters.

First, the sequencing data demonstrated generally consistent quality across the 12 samples. The alignment percentages, GC content and passing-filter percentages indicated that the data were suitable for downstream analysis.

Second, *SNF2* (`YOR290C`) was strongly downregulated in the knockout condition in the default analysis, consistent with the expected experimental design.

Third, increasing the minimum read length from 30 bp to 40 bp did not substantially alter the differential expression results. This suggests that the original filtering parameter was adequate for the dataset.

However, changing the `lfc_threshold` to 0.5 produced a slight change in the volcano plot because the statistical hypothesis used to identify differentially expressed genes was modified.

Therefore, the main biological interpretation remained consistent, while the classification and statistical significance of some individual genes could depend on the selected differential expression threshold.

## 8. Overall conclusion

This project successfully implemented an RNA-seq analysis workflow using Snakemake to investigate transcriptional differences between wild-type and Δsnf2 knockout *Saccharomyces cerevisiae*.

The default analysis identified *SNF2* (`YOR290C`) as strongly downregulated in the knockout condition, with a log2 fold change of -10.1438 and an adjusted p-value of 1.53 × 10⁻³¹.

Parameter testing demonstrated that increasing the minimum read length from 30 bp to 40 bp did not substantially influence sequencing quality, mapping efficiency or the downstream differential expression results.

In contrast, increasing the `lfc_threshold` from 0 to 0.5 resulted in a slight alteration of the volcano plot because the statistical hypothesis used by DESeq2 became more stringent.

Overall, the findings demonstrate that the principal result of *SNF2* downregulation was supported by the default analysis, while the choice of differential expression threshold influenced the statistical identification of other genes.

The analysis provides a foundation for investigating the broader transcriptional consequences of *SNF2* deletion, particularly the effects of chromatin remodelling on gene regulation in yeast.

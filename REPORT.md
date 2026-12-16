# Introduction
The overarching objective of this project is to differentiate the genetic expressions of two genetic conditions Wild type vs. ∆snf2 knockout for the Schurch/Gierli ́nski yeast experiment (ENA PRJEB5348). And see what happens when snf2 is knocked out (∆snf2)
The data set contains 6 Wild Type (WT) and 6 snf2 samples. And uses Ensembl yeast transcriptome (R64-1-1) as the reference transcriptome.
The snakemake pipeline runs an RNAseq 

# Method

## Using SnakeMake, 
The Workflow consists of :
-	Fastp - fastp is an used to clean, filter, and check the quality of raw reads(FASTQ).It drops the low quality reads and reads that become too short.
-	Salmon was used to see how much of each transcript was present in each sample. This is done by creating a salmon index of the transcriptome using a k, then the kmers can be matched to all reads quickly. 
-	Gene Mapping using tx2gene
-	MultiQC - MultiQC is a reporting tool that parses results and statistics from the other bioinformatics tool outputs, such as log files and console outputs. It helps to summarise experiments containing multiple samples and multiple analysis steps. It doesn't do the actual analysis it just creates reports which aids analysis.

# Snakemake Run (For Default Parameters)

## Parameters
The config.yaml has parmaters for fastp parameters determine the minimum "good" Phred quality score, reads with many "bad" quality bases are then dropped.
The length_required is the length required after reads are trimmed.
For salmon the kmer = 31.


### The Dry run :
| Rule | Number of jobs |
| --- | --- |
| fastp | 12 |
| salmon_index | 1 |
| tx2gene | 1 |
| salmon_quant | 12 |
| deseq2 | 1 |
| multiqc | 1 |
| all | 1 |
| *Total* | *29* |

The dry run identified 29 jobs in total.

## Analysis And Explanation
*PCA*
<img width="620" height="359" alt="image" src="https://github.com/user-attachments/assets/734755e7-8dec-43db-81c8-4e87cc0cfed4" />

*Volcano Plot*
<img width="620" height="359" alt="image" src="https://github.com/user-attachments/assets/94481c61-efd3-45e9-a1b6-7e710bf8b29d" />

*Deseq*
| Parameter | YOR290C |
| --- | --- |
| baseMean | 126.71 |
| log2FoldChange | -10.1438 |
| lfcSE | 0.8399 |
| stat | -12.0767 |
| pvalue | 1.40 × 10⁻³³ |
| padj | 1.53 × 10⁻³¹ |

The FASTP results indicate that most reads passed the filtering process. The number of reads classified as low quality is relatively small compared with the number of reads passing the filter. Furthermore, very few reads were removed due to excessive ambiguous bases (N). Hence, not too many reads were discarded 






# Snakemake Run (For New Parameters)
Changes to sequencing quality parameters, such as minimum read length.
Changes to differential expression analysis parameters, such as `lfc_threshold`.

These parameters affect different stages of the Snakemake workflow. Importantly, changing `lfc_threshold` does not change the sequencing data or gene expression measurements. It changes the statistical criteria used by DESeq2 to identify differentially expressed genes.


## Parameters


## The Dry run :



## Analysis And Explanation

### Effect of increasing the minimum read length to 40 bp

In the MulitQC file it can be seen that the minimum read length parameter in fastp was increased from 30 bp to 40 bp to investigate its effect on RNA-seq data quality and downstream differential gene expression analysis.

The filtering results showed that approximately 99.5–99.6% of reads were retained across all 12 samples, with no reads discarded due to insufficient length. The mapping percentages remained consistent, ranging from 78.5% to 85.8%, indicating that the stricter minimum read length did not substantially influence alignment efficiency.

The DESeq2 analysis continued to identify SNF2 (YOR290C) as strongly downregulated, with a log2FoldChange of -10.14 and an adjusted p-value of 1.53 × 10⁻³¹. Several additional genes showed significant upregulation and downregulation. The volcano and PCA plots also remained unchanged compared with the original analysis.

Overall, increasing the minimum read length from 30 bp to 40 bp did not produce a noticeable improvement in read quality, mapping efficiency or differential expression results. Therefore, the original minimum read length of 30 bp was considered sufficient for this dataset.

### Effect of increasing the ifc_threshold
The lfc_threshold test whether |log2 fold change| > this (0.5 = any change)
It basically gives the statistical validation



# Result

## The Main Biological Result (Default Parameters)
The main objective of this analysis was to investigate the transcriptional consequences of deleting the SNF2 gene in Saccharomyces cerevisiae. 
One particularly strong result was the differential expression of YOR290C (SNF2).

| DESeq2 parameter | Value |
| --- | --- |
| baseMean | 126.71 |
| log2FoldChange | -10.1438 |
| lfcSE | 0.8399 |
| Wald statistic | -12.0767 |
| p-value | 1.40 × 10⁻³³ |
| Adjusted p-value | 1.53 × 10⁻³¹ |

The log2 fold change of -10.1438 indicates a substantial reduction in SNF2 expression in the knockout samples compared with WT.
This is consistent with the expected effect of deleting SNF2 and provides an important confirmation that the two experimental conditions show the expected difference in SNF2 expression.

Also, YOR290C – SNF2 is a gene changed when SNF is knocked out.


## The affect of change in parameters
For each parameter you changed: what value, what changed in the output (give num-
bers), and why?

## The conclusion which stayed the same across the run
Which conclusions stayed the same across your runs, and which depended on the pa-
rameters?

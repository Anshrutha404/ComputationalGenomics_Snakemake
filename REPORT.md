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

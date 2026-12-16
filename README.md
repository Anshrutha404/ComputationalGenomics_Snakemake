# ComputationalGenomics_Snakemake

A snakemake pipeline for RNA-seq differential expression for biological differences between WT and snf2 yeast

## Project Overview

This project implements a reproducible genomics data analysis workflow using Snakemake and SLURM.
The objective is to process and analyze sequencing data from two experimental conditions:

* **WT (Wild Type):** Control samples.
* **snf2:** Samples with the snf2 experimental condition.

The pipeline automates the analysis of FASTQ sequencing files using Snakemake. It organizes the analysis into individual rules, manages dependencies between steps, and generates the required output files.
The workflow is designed to run on a High-Performance Computing (HPC) cluster using the SLURM job scheduler.

## Dataset Description

The dataset consists of 12 FASTQ files representing two experimental conditions.

| Condition | Number of samples |
| :--- | :--- |
| WT | 6 |
| snf2 | 6 |
| **Total** | **12** |

### Sample metadata
The sample metadata contains three columns:

* `sample`: Unique sample identifier.
* `condition`: Experimental group (WT or snf2).
* `fastq`: Corresponding compressed FASTQ file.

### Sample information

| Sample | Condition | FASTQ file |
| :--- | :--- | :--- |
| WT_1 | WT | `WT_1.fastq.gz` |
| WT_2 | WT | `WT_2.fastq.gz` |
| WT_3 | WT | `WT_3.fastq.gz` |
| WT_4 | WT | `WT_4.fastq.gz` |
| WT_5 | WT | `WT_5.fastq.gz` |
| WT_6 | WT | `WT_6.fastq.gz` |
| snf2_1 | snf2 | `snf2_1.fastq.gz` |
| snf2_2 | snf2 | `snf2_2.fastq.gz` |
| snf2_3 | snf2 | `snf2_3.fastq.gz` |
| snf2_4 | snf2 | `snf2_4.fastq.gz` |
| snf2_5 | snf2 | `snf2_5.fastq.gz` |
| snf2_7 | snf2 | `snf2_7.fastq.gz` |

## Workflow Description

The analysis is organized into a series of Snakemake rules.

The workflow follows this general structure:

1. Read sample metadata and configuration parameters.
2. Identify the FASTQ files associated with each sample.
3. Process sequencing data using the analysis scripts.
4. Generate intermediate and final analysis outputs.
5. Manage file dependencies automatically through Snakemake.

Snakemake automatically determines which rules need to run based on the requested output files and their dependencies.

### File descriptions

* `Snakefile`: Defines the Snakemake workflow and its rules.
* `config.yaml`: Contains shared configuration settings and file paths.
* `my_params.yaml`: Contains user-defined analysis parameters.
* `run_snakemake.sbatch`: SLURM submission script used to execute the pipeline.
* `envs/`: Contains software environment definitions.
* `scripts/`: Contains R scripts used for data processing and analysis.
* `data/`: Contains input sequencing files.
* `results/`: Stores generated analysis outputs.
* `logs/`: Stores execution logs and error messages.

## Software Requirements

The following software is required to run the pipeline:

* Conda or Miniconda
* Snakemake (version 8 or later)
* R and required R packages
* SLURM workload manager
* Graphviz (for workflow visualization)

## Run Instructions

1. **Installing And Setting Up Snakemake**
   ```bash
   conda create -y -n cgsb -c conda-forge -c bioconda "snakemake>=8"
   conda install -y -c conda-forge graphviz pyyaml
   ```

2. **Activate the environment:**
   ```bash
   conda activate cgsb
   ```

3. **Perform a dry run :**
   ```bash
   snakemake -n      #to check if the workflow executes, also the rules, dependencies, and expected input files.
   ```

4. **Submit the pipeline to SLURM :**
   Execute the pipeline using:
   ```bash
   sbatch run_snakemake.sbatch      # SLURM will submit the workflow as a batch job.
   ```

5. **Monitoring the job execution :**
   Check the job status:
   ```bash
   squeue -u $USER
   ```
   View the SLURM output:
   ```bash
   tail -f slurm-<JOBID>.out
   ```

6. **Run with custom parameters**
   To execute the pipeline using a custom parameter configuration:
   ```bash
   sbatch run_snakemake.sbatch my_params.yaml
   ```

7. **Workflow Visualization**
   Snakemake can generate graphical representations of the workflow.

   * **Directed Acyclic Graph (DAG)**
     ```bash
     snakemake --dag | dot -Tpdf > dag.pdf   # Represents individual jobs and their dependencies
     ```

   * **Rule Dependency Graph**
     ```bash
     snakemake --rulegraph | dot -Tpdf > rulegraph.pdf   #The rule graph illustrates the relationships between Snakemake rules.
     ```

8. **Output Description**
   The pipeline generates intermediate and final outputs according to the rules defined in the Snakefile.
   The output directory contains the *results* of the analysis.

## Reproducibility

The pipeline is largely reproducible since the separate YAML parameter files in the env are to preserve the original settings.
However, selected inputs such as the `samples.tsv` and large intermediate files are excluded from GitHub.

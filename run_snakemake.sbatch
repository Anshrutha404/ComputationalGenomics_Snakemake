#!/bin/bash
#SBATCH --job-name=yeast
#SBATCH --partition=cpu_student
#SBATCH --cpus-per-task=8

cd dgxa_home/se24ucab012/cgsb_project
conda activate cgsb

snakemake --cores 8 --use-conda

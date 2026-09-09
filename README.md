# STAR_preprocessing

## Purpose 
This pipeline can be used to align fastq files to a reference genome and count the reads for each gene using STAR. 
In the current version reads are aligned to mm10. Generalization to follow in the near future via parameter definition in the config file. 

**NOTE:** The pipeline assumes that no trimming of reads is necessary and raw read files can be directly used for alignment. 

Basic alignment level QC parameters can be explored in the Log.final.out file created by STAR. If more detailed QC is required consider using an additional tool. 

This pipeline is designed to be run on a SLURM managed cluster. 

## Requirements
To use this pipeline the installation of snakemake in a conda environment is required ideally created via mamba. **Note**: Newer snakemake versions rely on pixi instead of conda, which I can highly recommend!

```
conda install -n base -c conda-forge mamba
```
```
mamba create -c conda-forge -c bioconda -n snakemake snakemake
conda activate snakemake
```
Clone repo
```
git clone git@github.com:saezlab/STAR_preprocessing.git
```
## Workflow

<img width="721" alt="Screenshot 2022-10-07 at 13 56 40" src="https://user-images.githubusercontent.com/77678482/194547641-c23577bd-33a5-4bfc-84b1-48e431ab05a7.png">




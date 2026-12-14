# STAR_preprocessing

## Purpose 
This pipeline can be used to align fastq files to a reference genome and count the reads for each gene using STAR. 
In the current version reads are aligned to mm10. Generalization to follow in the near future via parameter definition in the config file. 

**NOTE:** The pipeline assumes that no trimming of reads is necessary and raw read files can be directly used for alignment. 

Basic alignment level QC parameters can be explored in the Log.final.out file created by STAR. If more detailed QC is required consider using an additional tool. 

This pipeline runs locally on a single workstation (no cluster scheduler required). 

## Requirements
The software environment (Snakemake 7, STAR 2.7.10a, GNU parallel, samtools, StringTie) is managed with [pixi](https://pixi.sh) and defined in `pixi.toml` / `pixi.lock`. The environments are installed into `.pixi/envs/` inside this folder.

Clone repo and install the environment
```
git clone git@github.com:saezlab/STAR_preprocessing.git
cd STAR_preprocessing
pixi install --all
```
Run (from this folder; set `workdir`, `path_data` and `species` in `config/config.yaml` first)
```
pixi run star -n                                             # dry run
pixi run star                                                # STAR alignment (paired-end)
pixi run circ                                                # Snakefile_circ
pixi run -e stringtie snakemake -s workflow/Snakefile_stringtie --cores 20
```
## Workflow

<img width="721" alt="Screenshot 2022-10-07 at 13 56 40" src="https://user-images.githubusercontent.com/77678482/194547641-c23577bd-33a5-4bfc-84b1-48e431ab05a7.png">




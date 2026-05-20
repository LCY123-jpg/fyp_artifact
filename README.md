# FYP Artifact: Comparative Genomics of Two Deinococcus Strains

This repository contains the computational artifact for the final year project.

## Contents
- `environment.yml`: Conda environment specification (micromamba)
- `cog_plot.R`: R script to generate COG classification figures
- `Figure*.png`: All figures used in the report (Figure 1A, 1B, 2A, 2B, 3A, 3B)
- (Other scripts can be added if available)

## Reproducibility
To reproduce the environment:
```bash
micromamba env create -f environment.yml
micromamba activate fyp_env
```

## Data
The input genome FASTA files are not included due to size; they can be obtained from the project supervisor.
 
**Note:** The exported environment.yml is minimal. Please refer to the Materials and Methods section in the report for the full list of software versions (Prokka, OrthoFinder, eggNOG‑mapper, R packages, etc.).

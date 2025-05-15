
# Integrating Feature Selection with Unsupervised Deep Embedding for Clustering Single-cell RNA-seq Data

This repository provides the official implementation of our NeurIPS 2025 submission. It implements a deep learning framework for simultaneous feature selection and clustering on single-cell RNA-seq data.

![Model Structure](./model.jpg)

## 📂 Files

- `data_sim.R` – R script to simulate synthetic scRNA-seq data.
- `run_fssc.py` – Main Python script to run FSSC clustering.
- `run.sh` – Shell script to execute the clustering demo.


## 🛠️ Dependencies

The code has been tested with:

- Python 3.8  
- PyTorch 1.12  
- R 4.2  
- Python packages: `numpy`, `pandas`, `scikit-learn`, `torch`  
- R packages: `MASS`, `mclust` 

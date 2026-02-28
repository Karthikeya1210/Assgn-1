#!/bin/bash
# setup_environment.sh — E-Commerce Churn ML Pipeline Setup
set -e

echo "======================================="
echo " 7006SCN — E-Commerce Churn ML Setup"
echo "======================================="

# Java check
command -v java &>/dev/null || { echo "Installing Java..."; sudo apt-get install -y default-jdk; }
java -version

# Python packages
pip install --upgrade pip
pip install pyspark==3.5.0 scikit-learn==1.4.0 pandas==2.2.0 \
    numpy==1.26.3 matplotlib==3.8.2 seaborn==0.13.2 scipy==1.12.0 \
    mlflow==2.10.0 jupyterlab==4.1.0 pyarrow==14.0.2

echo ""
echo "Creating directories..."
mkdir -p data/{processed,models,checkpoints,samples,schemas,tableau_exports}
mkdir -p report/figures

echo ""
echo "Downloading UCI Online Retail II dataset..."
# UCI Online Retail II — available via UCI ML Repository
wget -q -O data/samples/online_retail_II.zip \
    "https://archive.ics.uci.edu/ml/machine-learning-databases/00502/online_retail_II.xlsx" || \
    echo "  Download manually from: https://archive.ics.uci.edu/ml/datasets/Online+Retail+II"

echo ""
echo "Setup complete. Run: python scripts/run_pipeline.py"
echo "  or open: jupyter lab"

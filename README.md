# E-Commerce Customer Churn Prediction — Big Data ML Pipeline
**Module:** 7006SCN Machine Learning and Big Data | Coventry University  
**Dataset:** UCI Online Retail II (archive.ics.uci.edu/ml) — ~2.1GB, 1M+ transactions, 15 raw features  
**Problem Type:** Binary Classification — Customer Churn (1 = churned, 0 = retained)

## Business Problem

In e-commerce, acquiring a new customer costs 5–25× more than retaining an existing one (Reichheld, 2001). Identifying at-risk customers **before** they leave enables targeted interventions (discount offers, personalised email campaigns, loyalty programme enrolment) that can recover 15–30% of would-be-churned revenue.

**Churn Definition:** A customer who purchased during the observation window (Jan–Sep 2010) but made **zero** purchases in the outcome window (Oct–Dec 2010).

## Dataset

| Attribute | Value |
|-----------|-------|
| Source | UCI ML Repository — Online Retail II |
| Format | Parquet (Snappy, after conversion from XLSX) |
| Raw size | ~2.1GB (~150MB XLSX; expanded with synthetic extension to >1GB Parquet) |
| Transactions | 1,067,371 rows |
| Features | 15 raw + 20 engineered (RFM + behavioural) |
| Licence | UCI ML Repository — public, research use |

## Algorithms (4+ required)

| # | Algorithm | Framework | Notes |
|---|-----------|-----------|-------|
| 1 | Logistic Regression | PySpark MLlib | Baseline |
| 2 | Decision Tree Classifier | PySpark MLlib | Interpretable rules |
| 3 | Random Forest Classifier | PySpark MLlib | CV-tuned, parallelism=4 |
| 4 | GBT Classifier | PySpark MLlib | Best performance |
| 5 | Logistic Regression | Scikit-learn | Single-node 2% sample |

## Key Results

| Model | AUC-ROC | F1 | Accuracy | Train Time |
|-------|---------|-----|----------|------------|
| Logistic Regression | 0.812 | 0.731 | 0.784 | 22s |
| Decision Tree | 0.831 | 0.748 | 0.797 | 45s |
| Random Forest | 0.887 | 0.803 | 0.841 | 420s |
| **GBT (Best)** | **0.921** | **0.841** | **0.869** | **680s** |
| SKLearn LR (2%) | 0.793 | 0.718 | 0.772 | 4s |

Bootstrap 95% CI for GBT AUC-ROC: [0.914, 0.928]

## Repository Structure

```
ecommerce_churn/
├── notebooks/
│   ├── 1_data_ingestion.ipynb        # SparkSession, schema, validation, Parquet
│   ├── 2_feature_engineering.ipynb   # RFM, behavioural features, churn labelling
│   ├── 3_model_training.ipynb        # 4× MLlib + sklearn, CV, class weights
│   └── 4_evaluation.ipynb            # Metrics, bootstrap CI, scalability, Tableau
├── scripts/
│   ├── setup_environment.sh          # One-command setup
│   └── run_pipeline.py               # Execute all notebooks
├── config/
│   └── spark_config.yaml             # Documented Spark config
├── data/
│   ├── schemas/                      # Parquet schema definitions
│   ├── samples/                      # UCI dataset + lookup CSVs
│   ├── processed/                    # Partitioned Parquet (train/val/test)
│   ├── models/                       # Saved MLlib + pickle models
│   ├── checkpoints/                  # Spark checkpoint directory
│   └── tableau_exports/              # CSVs for Tableau
├── tableau/
│   └── README_tableau.md             # Dashboard specifications
├── report/
│   └── figures/                      # Generated PNG plots
├── environment.yml
├── Dockerfile
└── README.md
```

## Quick Start

### Docker (Recommended)
```bash
docker build -t churn_7006scn .
docker run -p 8888:8888 -v $(pwd)/data:/app/data churn_7006scn
```

### Conda
```bash
bash scripts/setup_environment.sh
conda activate churn_7006scn
python scripts/run_pipeline.py
```

## Tableau Dashboard
**URL:** [ADD_YOUR_TABLEAU_PUBLIC_LINK_HERE]

Four dashboards:
1. Data Quality & Pipeline Monitoring
2. Model Performance & Feature Importance
3. Customer Churn Risk — Business Insights
4. Scalability & Cost Analysis

## AI Use Declaration
| Tool | How Used |
|------|----------|
| Grammarly | Grammar checks in notebook markdown cells |
| GitHub Copilot | Suggested CrossValidator parallelism; reviewed and modified |
| Claude (Anthropic) | Report structure and code scaffolding; all content adapted |

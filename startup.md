# Startup Guide — E-Commerce Churn Prediction Pipeline

Commands to run this project from scratch.

---

## Prerequisites

- **Python 3.10** (3.9+ may work)
- **Java 11 or 17** (required for PySpark)
- **Conda** (Miniconda/Anaconda) or **pip** + **venv**

---

## 1. Install Java

**macOS (Homebrew):**
```bash
brew install openjdk@11
export JAVA_HOME=$(/usr/libexec/java_home 2>/dev/null || echo "/opt/homebrew/opt/openjdk@11")
export PATH="$JAVA_HOME/bin:$PATH"
```

**Linux (Debian/Ubuntu):**
```bash
sudo apt-get update
sudo apt-get install -y openjdk-11-jdk
export JAVA_HOME=/usr/lib/jvm/java-11-openjdk-amd64
```

**Verify:**
```bash
java -version
```

---

## 2. Go to Project Directory

```bash
cd /path/to/ecommerce_churn
```

---

## 3. Create Environment

**Option A — Conda (recommended):**
```bash
conda env create -f environment.yml
conda activate churn_7006scn
```

**Option B — pip + venv:**
```bash
python3.10 -m venv venv_churn
source venv_churn/bin/activate
pip install -r requirements.txt
```

---

## 4. Prepare Data

**4a. Create directories:**
```bash
mkdir -p data/processed data/models data/checkpoints data/samples data/schemas data/tableau_exports report/figures
```

**4b. Download dataset (if not present):**
```bash
curl -L -o data/samples/online_retail_II.zip \
  "https://archive.ics.uci.edu/ml/machine-learning-databases/00502/online_retail_II.xlsx"
```

**4c. Convert to CSV (the .zip file is actually an XLSX):**
```bash
python -c "
import pandas as pd
df = pd.read_excel('data/samples/online_retail_II.zip', sheet_name=0)
df.to_csv('data/samples/online_retail_II.csv', index=False)
print('Saved data/samples/online_retail_II.csv')
"
```

**4d. Create product_categories.csv:**
```bash
python -c "
seen = set()
with open('data/samples/online_retail_II.csv') as f:
    next(f)
    for line in f:
        parts = line.split(',')
        if len(parts) >= 2:
            seen.add(parts[1].strip())
with open('data/samples/product_categories.csv', 'w') as f:
    f.write('StockCode,Category,Margin\n')
    for code in sorted(seen):
        f.write(f'{code},General,0.0\n')
print(f'Created product_categories.csv with {len(seen):,} rows')
"
```

---

## 5. Run the Pipeline

**Execute all 4 notebooks in order:**
```bash
python scripts/run_pipeline.py
```

**Or run interactively in Jupyter:**
```bash
jupyter lab
```
Then open and run: `1_data_ingestion.ipynb` → `2_feature_engineering.ipynb` → `3_model_training.ipynb` → `4_evaluation.ipynb`.

---

## 6. View Dashboards (HTML)

After the pipeline completes:

```bash
open tableau_public/index.html
```

Or open in a browser:
- `tableau_public/dashboard1_data_quality.html`
- `tableau_public/dashboard2_model_performance.html`
- `tableau_public/dashboard3_churn_risk.html`
- `tableau_public/dashboard4_scalability.html`

---

## 7. Quick Reference (Copy-Paste)

```bash
# 1. Environment
conda env create -f environment.yml
conda activate churn_7006scn

# 2. Data (if starting fresh)
mkdir -p data/{processed,models,checkpoints,samples,schemas,tableau_exports} report/figures
curl -L -o data/samples/online_retail_II.zip "https://archive.ics.uci.edu/ml/machine-learning-databases/00502/online_retail_II.xlsx"
python -c "import pandas as pd; pd.read_excel('data/samples/online_retail_II.zip', sheet_name=0).to_csv('data/samples/online_retail_II.csv', index=False)"
python -c "
seen=set()
with open('data/samples/online_retail_II.csv') as f:
    next(f)
    for line in f:
        p=line.split(',')
        if len(p)>=2: seen.add(p[1].strip())
with open('data/samples/product_categories.csv','w') as f:
    f.write('StockCode,Category,Margin\n')
    for c in sorted(seen): f.write(f'{c},General,0.0\n')
"

# 3. Run pipeline
python scripts/run_pipeline.py
```

---

## 8. Docker Alternative

```bash
docker build -t churn_7006scn .
docker run -p 8888:8888 -v $(pwd)/data:/app/data churn_7006scn
```

Then open Jupyter at the URL shown in the terminal (port 8888).

---

## Troubleshooting

| Issue | Fix |
|-------|-----|
| `java not found` | Install Java (step 1) and set `JAVA_HOME` |
| `product_categories.csv` not found | Run step 4d |
| `online_retail_II.csv` not found | Run steps 4b–4c |
| Spark partitioned write fails | Notebook 1 uses non-partitioned write; restart kernel and re-run |
| Bootstrap CI empty | Run notebook 4 from the top; stratified bootstrap is used |

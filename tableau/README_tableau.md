# Tableau Dashboard Documentation
## E-Commerce Customer Churn Prediction

### Dashboard 1: Data Quality & Pipeline Monitoring
**Purpose:** Validate ingestion quality; monitor null rates and data drift  
**Key Views:**
- Null rate heatmap by column (before/after cleaning)
- Transaction volume by month (trend line)
- Country distribution pie (UK dominance)
- Validation summary scorecard (completeness, anomaly counts)

**Data source:** `tableau_exports/pipeline_validation.csv`  
**LOD:** `{FIXED [column] : SUM([null_count])} / {SUM([total_rows])}`

---

### Dashboard 2: Model Performance & Feature Importance
**Purpose:** Compare ML algorithms; communicate key churn drivers  
**Key Views:**
- AUC-ROC / F1 / Accuracy grouped bar chart (5 models)
- ROC curve overlay (all models)
- GBT feature importance horizontal bar
- Training time vs AUC scatter (cost-performance tradeoff)

**Interaction:** Parameter switch: metric (AUC-ROC / F1 / Accuracy)  
**Data source:** `tableau_exports/model_results.csv`, `tableau_exports/feature_importance.csv`

---

### Dashboard 3: Customer Churn Risk — Business Insights
**Purpose:** Translate ML output into actionable retention strategy  
**Key Views:**
- Churn risk distribution histogram (predicted churn probability)
- RFM segment matrix: Recency vs Frequency coloured by churn rate
- High-risk customer list (top 200 by churn probability)
- Revenue at risk by churn bucket (low/medium/high risk)
- Churn probability by session source (organic vs paid vs email)

**Data story:** "Email-acquired customers churn 34% less than paid-search acquired.
  Customers with recency >60 days AND frequency <3 show 78% churn rate."

**Annotation:** Red band = customers with churn_prob > 0.7 (high-risk)

---

### Dashboard 4: Scalability & Cost Analysis
**Purpose:** Justify infrastructure investment to technical stakeholders  
**Key Views:**
- Strong scaling: Actual vs ideal training time (line chart)
- Weak scaling: Customer count vs training time (near-linear curve)
- Storage comparison: raw CSV vs Parquet (Snappy) — cost savings
- Cost-performance matrix: AUC vs training time across models

**LOD:** `{FIXED [Model] : AVG([AUC_ROC])} / {AVG([Train_Time_s])}` — AUC per second metric

---

## Tableau Best Practices Applied
- Tableau Extracts (.hyper) for all data sources
- LOD expressions for cross-filter aggregations
- Action filters: clicking a model bar filters all other sheets
- Parameter controls for metric switching
- Annotations for key business thresholds
- Mobile-responsive at 1024px
- Colour palette: consistent navy (#1F497D) = best model, red = risk

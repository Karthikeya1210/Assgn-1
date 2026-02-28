# Tableau Public — Data Export & HTML Dashboards

This folder contains CSV files, an HTML download page, and **4 interactive HTML dashboards**.

## HTML Dashboards (Open in Browser)

| Dashboard | File | Description |
|-----------|------|-------------|
| 1. Data Quality | `dashboard1_data_quality.html` | Validation scorecard, country distribution, transaction volume, null rates |
| 2. Model Performance | `dashboard2_model_performance.html` | AUC/F1/Accuracy comparison, feature importance, cost-performance scatter |
| 3. Churn Risk | `dashboard3_churn_risk.html` | Churn by recency, risk distribution, high-risk customer list |
| 4. Scalability | `dashboard4_scalability.html` | Strong/weak scaling charts, storage comparison, AUC per second |

## CSV Data Files

| File | Description |
|------|-------------|
| `index.html` | Hub page with dashboard links + CSV download links |
| `model_results.csv` | Model comparison (AUC, F1, Accuracy, training time) |
| `feature_importance.csv` | GBT feature importance |
| `churn_by_recency.csv` | Churn probability by recency bucket |
| `customer_predictions.csv` | Customer-level predictions with RFM |
| `scaling_results.csv` | Strong/weak scaling data |

## Quick Start

1. **Open locally:** Double-click `index.html` to open in a browser.
2. **Download CSVs:** Click each download link.
3. **Upload to Tableau Public:** Go to [public.tableau.com](https://public.tableau.com) → Create → Connect → Text file → select CSV.

## Hosting Publicly

To make this page publicly accessible:

- **GitHub Pages:** Push this folder to a repo, enable Pages, set source to this folder.
- **Netlify:** Drag and drop the `tableau_public` folder to [app.netlify.com/drop](https://app.netlify.com/drop).
- **Any static host:** Upload the entire folder; files must stay in the same directory for links to work.

## Regenerating Data

After re-running the pipeline, copy fresh CSVs from `data/tableau_exports/`:

```bash
cp ../data/tableau_exports/*.csv .
```

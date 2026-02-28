# 📊 Marketplace Profitability Analytics

**End-to-End Cloud Data Analytics Project**  
`Python` · `Google BigQuery` · `SQL` · `Power BI` · `Azure VM`

---

## 🔍 Business Question

> *"Is the company growing profitably, or simply increasing revenue while losing margin?"*

This project analyzes 5,000 marketplace orders to measure true profitability after customer acquisition costs, evaluating channel efficiency, delivery operations, discount strategy, and product category performance.

---

## 📈 Key Results

| Metric | Value |
|---|---|
| Total Revenue | $520,430 |
| Contribution Margin | $121,600 |
| Total CAC | $37,570 |
| **True Profit** | **$84,030** |
| Avg True Profit / Order | $47.05 |
| Refund Rate | 11.04% |
| Delivery Delayed Rate | 39.92% |

---

## 🏗️ Analytics Architecture

```
Raw Dataset (752 KB CSV)
  → Python EDA & Feature Engineering (Jupyter Notebook)
  → Google BigQuery (Cloud Data Warehouse)
  → SQL Analytics (6 queries + 1 dashboard view)
  → Power BI Executive Dashboard (Azure Windows VM)
```

---

## 🛠️ Technology Stack

| Layer | Tool |
|---|---|
| Data Analysis | Python, Pandas, Jupyter Notebook |
| Cloud Warehouse | Google BigQuery |
| Analytics | SQL |
| Visualisation | Power BI Desktop |
| Infrastructure | Azure Windows VM |

---

## 📁 Repository Structure

```
marketplace-profitability-analytics/
├── 01_project_overview/
├── 02_data/
│   ├── raw/
│   │   └── marketplace_customer_orders_dataset.csv   # 752 KB raw data
│   └── processed/
│       └── orders_clean.csv                          # 967 KB cleaned + engineered
├── 03_notebooks/
│   ├── 01_eda.ipynb                                  # Exploratory data analysis
│   └── 02_feature_engineering.ipynb                  # Feature creation & export
├── 04_BigQuery/
│   ├── queries/
│   │   ├── 01_company_profitability.sql
│   │   ├── 02_channel_profitability.sql
│   │   ├── 03_repeat_vs_new_customer.sql
│   │   ├── 04_discount_analysis.sql
│   │   ├── 05_delivery_delay_analysis.sql
│   │   └── 06_category_profitability.sql
│   └── views/
│       └── 07_dashboard_view.sql                     # Power BI source view
├── 05_dashboards/
│   ├── marketplace-profitability-analytics.pbix       # Power BI file
│   └── marketplace-profitability-analytics.pdf        # Exported dashboard
├── 06_reports/
│   ├── eda_summary.md
│   ├── feature_engineering_summary.md
│   ├── fig_revenue_distribution.png
│   ├── fig_true_profit_by_channel.png
│   └── fig_true_profit_delay_vs_ontime.png
├── 07_pipeline_docs/
└── README_marketplace_profitability.md
```

---

## 🔑 Key Findings

**Acquisition Channels**  
Google Ads leads with ~$55K true profit, followed by Organic (~$44K) and Meta Ads (~$43K). Email is the weakest channel at ~$22K, indicating potential budget reallocation opportunity.

**Repeat vs New Customers**  
Repeat customers generate $213K in true profit vs only $22K from new customers — a 9.7x difference. Retention is a critical growth lever.

**Delivery Delays**  
39.92% of orders are delayed, creating significant operational risk despite a marginal per-order profit difference (~$46.6 delayed vs $48 on-time).

**Product Categories**  
Fashion ($63K) and Electronics ($60K) are the top-performing categories. Beauty ($21K) and Accessories ($24K) are the weakest.

**Refunds**  
11.04% refund rate accounts for $25K in profit loss vs $210K from non-refund orders.

---

## 📊 Feature Engineering

New columns added to enrich the dataset:

| Feature | Formula |
|---|---|
| `true_profit` | `contribution_margin - customer_acquisition_cost` |
| `order_month` / `order_year` | Extracted from `order_date` |
| `delivery_days_delta` | `actual_delivery_days - promised_delivery_days` |
| `revenue_per_unit` | Revenue normalised per unit |
| `cac_per_order` | CAC per individual order |

---

## 📉 Dashboard Overview

Built in Power BI Desktop on an Azure Windows VM, connected to BigQuery via `v_orders_dashboard` view.

**Page 1 — Executive Financial Summary**  
KPI cards, profit trend over time, channel comparison with year/tier filters.

**Page 2 — Business Insights**  
Repeat vs new customer profitability, delivery delay impact, refund profit loss, category breakdown.

---

## ▶️ How to Reproduce

1. Load `marketplace_customer_orders_dataset.csv` and run `01_eda.ipynb`
2. Run `02_feature_engineering.ipynb` to generate `orders_clean.csv`
3. Upload `orders_clean.csv` to BigQuery as `marketplace_analytics.orders_clean`
4. Run SQL files from `04_BigQuery/queries/` in order
5. Execute `07_dashboard_view.sql` to create the Power BI source view
6. Open `marketplace-profitability-analytics.pbix` in Power BI Desktop and connect to BigQuery

---

## 👤 Author

**Khushbu Ramoliya**  
Master of Engineering — Electrical & Computer Engineering  
Data Analytics & Cloud Platforms

---

## 📄 License

Educational and portfolio use only.

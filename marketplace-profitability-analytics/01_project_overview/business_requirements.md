# Business Requirements

## Project Title
**Marketplace Profitability Analytics**  
End-to-End Cloud Data Analytics Case Study

---

## Objective

Design and implement a complete analytics solution that measures the true profitability of an online marketplace, identifies key profit drivers and drains, and delivers actionable insights through an executive-facing Power BI dashboard.

---

## Functional Requirements

### Data Ingestion & Storage
- [ ] Load raw marketplace order data (CSV) into a cloud data warehouse
- [ ] Store raw data separately from processed/cleaned data
- [ ] Maintain data lineage from raw → processed → analytics layer

### Data Cleaning & Quality
- [ ] Validate dataset for missing values, duplicates, and malformed records
- [ ] Identify and flag data quality issues (e.g. negative margins, invalid discounts)
- [ ] Document all data quality findings in a summary report

### Feature Engineering
- [ ] Derive `true_profit` as the primary profitability metric
- [ ] Create time-based features (`order_month`, `order_year`) for trend analysis
- [ ] Compute `delivery_days_delta` to quantify delivery performance
- [ ] Add `revenue_per_unit` and `cac_per_order` for normalised comparisons
- [ ] Export cleaned and enriched dataset for downstream use

### SQL Analytics Layer
- [ ] Build analytical queries for each business question
- [ ] Create a consolidated BigQuery view to serve as the Power BI data source
- [ ] Queries must be modular, documented, and reusable

### Dashboard Requirements
- [ ] Executive KPI summary (revenue, margin, CAC, true profit)
- [ ] Profitability trend over time (monthly)
- [ ] Acquisition channel comparison
- [ ] Repeat vs new customer profitability breakdown
- [ ] Delivery delay and refund impact analysis
- [ ] Product category profitability ranking
- [ ] Filters by year, city tier, and device type

### Documentation
- [ ] README with project overview, architecture, and reproduction steps
- [ ] Business problem statement
- [ ] EDA summary report
- [ ] Feature engineering summary report
- [ ] SQL queries with inline comments

---

## Technical Requirements

| Requirement | Specification |
|---|---|
| Programming Language | Python 3.x |
| Data Manipulation | Pandas |
| Notebook Environment | Jupyter Notebook |
| Cloud Data Warehouse | Google BigQuery |
| Query Language | Standard SQL |
| BI Tool | Power BI Desktop |
| VM Environment | Azure Windows VM |
| File Formats | CSV (data), .ipynb (notebooks), .sql (queries), .pbix (dashboard) |

---

## Dataset Specification

| Attribute | Value |
|---|---|
| Source | Synthetic marketplace orders dataset |
| Format | CSV |
| Raw File Size | 752 KB |
| Rows | 5,000 orders |
| Columns | 28 features |
| Date Range | 2024–2025 |

### Key Columns

| Column | Description |
|---|---|
| `order_id` | Unique order identifier |
| `order_date` | Date of order placement |
| `acquisition_channel` | Marketing channel that acquired the customer |
| `product_category` | Category of the ordered product |
| `city_tier` | City classification (Tier 1 / 2 / 3) |
| `device_type` | Device used (Desktop / Mobile / Tablet) |
| `is_repeat_customer` | Whether the customer has ordered before |
| `total_revenue` | Gross revenue for the order |
| `contribution_margin` | Revenue minus direct costs |
| `customer_acquisition_cost` | Cost to acquire this customer |
| `refund_flag` | Whether a refund was issued |
| `delivery_delayed` | Whether delivery exceeded promised date |
| `discount_percent` | Discount applied to the order |

---

## Analytical Questions to Answer

1. What is the company's total true profit after customer acquisition costs?
2. Which acquisition channel generates the most true profit in total and per order?
3. How does profitability differ between repeat and new customers?
4. How does discount depth affect average true profit?
5. Does delivery delay correlate with lower profitability or higher refund rates?
6. Which product categories are the most and least profitable?

---

## Deliverables

| Deliverable | Location |
|---|---|
| EDA Notebook | `03_notebooks/01_eda.ipynb` |
| Feature Engineering Notebook | `03_notebooks/02_feature_engineering.ipynb` |
| Cleaned Dataset | `02_data/processed/orders_clean.csv` |
| SQL Analysis Queries (6) | `04_BigQuery/queries/` |
| BigQuery Dashboard View | `04_BigQuery/views/07_dashboard_view.sql` |
| Power BI Dashboard (.pbix) | `05_dashboards/` |
| Exported Dashboard PDF | `05_dashboards/` |
| EDA Summary Report | `06_reports/eda_summary.md` |
| Feature Engineering Summary | `06_reports/feature_engineering_summary.md` |
| Architecture Diagram | `01_project_overview/architecture_diagram.png` |
| Business Problem Statement | `01_project_overview/business_problem.md` |
| Case Study Requirements | `01_project_overview/case_study_requirements.md` |
| README | `README_marketplace_profitability.md` |

---

## Constraints

- All data transformations must be reproducible via the provided notebooks
- No personally identifiable information (PII) in the dataset
- Dashboard must be accessible from the Power BI file without live BigQuery connection (PDF export provided as fallback)
- Project must follow a clean folder structure suitable for a public portfolio

---

## Author

**Khushbu Ramoliya**  
Senior Data Analyst

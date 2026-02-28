# Feature Engineering Summary
- Output: `/Users/khushbu/Documents/portfolio-projects/marketplace-profitability-analytics/02_data/processed/orders_clean.csv`
- Rows exported: **5000**

## Engineered columns
- `true_profit = contribution_margin - customer_acquisition_cost`
- `order_month`, `order_year`
- `delivery_days_delta = actual_delivery_days - promised_delivery_days`
- `revenue_per_unit`, `cac_per_order`

## Quick KPIs
- Total true profit: **235245.23**
- Avg true profit/order: **47.05**
- Refund rate: **11.04%**
- Delivery delayed rate: **39.92%**

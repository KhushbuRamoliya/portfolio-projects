# EDA Summary
- Rows: **5000**
- Columns: **28**
- Duplicate rows: **0**
- Bad/missing order_date: **0**

## Missing values (Top 10)
|                        |   missing_count |   missing_pct |
|:-----------------------|----------------:|--------------:|
| order_id               |               0 |             0 |
| total_cost             |               0 |             0 |
| refund_reason          |               0 |             0 |
| refund_flag            |               0 |             0 |
| nps_score              |               0 |             0 |
| delivery_delayed       |               0 |             0 |
| actual_delivery_days   |               0 |             0 |
| promised_delivery_days |               0 |             0 |
| payment_method         |               0 |             0 |
| is_repeat_customer     |               0 |             0 |

## Data quality flags
- negative_total_revenue_rows: **0**
- negative_contribution_margin_rows: **413**
- discount_gt_100_rows: **0**
- discount_lt_0_rows: **0**

## Generated figures
- `fig_revenue_distribution.png`
- `fig_true_profit_by_channel.png`
- `fig_true_profit_delay_vs_ontime.png`

SELECT
  SUM(total_revenue) AS revenue,
  SUM(contribution_margin) AS contribution_margin,
  SUM(customer_acquisition_cost) AS total_cac,
  SUM(true_profit) AS true_profit
FROM `marketplace_analytics.orders_clean`;
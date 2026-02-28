SELECT
  is_repeat_customer,
  COUNT(*) AS orders,
  AVG(true_profit) AS avg_true_profit,
  SUM(true_profit) AS total_true_profit
FROM `marketplace_analytics.orders_clean`
GROUP BY is_repeat_customer;
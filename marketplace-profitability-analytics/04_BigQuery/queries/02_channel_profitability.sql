SELECT
  acquisition_channel,
  COUNT(*) AS orders,
  SUM(true_profit) AS total_true_profit,
  AVG(true_profit) AS avg_true_profit_per_order
FROM `marketplace_analytics.orders_clean`
GROUP BY acquisition_channel
ORDER BY total_true_profit DESC;
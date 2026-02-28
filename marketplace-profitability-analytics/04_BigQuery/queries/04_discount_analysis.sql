SELECT
  discount_percent,
  COUNT(*) AS orders,
  AVG(true_profit) AS avg_true_profit
FROM `marketplace_analytics.orders_clean`
GROUP BY discount_percent
ORDER BY discount_percent;
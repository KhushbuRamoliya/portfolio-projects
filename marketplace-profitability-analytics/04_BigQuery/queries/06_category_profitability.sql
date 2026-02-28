SELECT
  product_category,
  SUM(true_profit) AS total_true_profit,
  AVG(true_profit) AS avg_true_profit
FROM `marketplace_analytics.orders_clean`
GROUP BY product_category
ORDER BY total_true_profit DESC;
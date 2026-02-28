SELECT
  delivery_delayed,
  AVG(true_profit) AS avg_true_profit,
  AVG(CAST(refund_flag AS INT64)) AS refund_rate
FROM `marketplace_analytics.orders_clean`
GROUP BY delivery_delayed;
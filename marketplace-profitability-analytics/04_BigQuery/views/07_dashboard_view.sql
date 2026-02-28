CREATE OR REPLACE VIEW
`project-713e972a-ed1b-4c41-89c.marketplace_analytics.v_orders_dashboard`
AS
SELECT
order_date,
order_month,
order_year,
acquisition_channel,
product_category,
city_tier,
device_type,
is_repeat_customer,
refund_flag,
delivery_delayed,
discount_percent,
total_revenue,
contribution_margin,
customer_acquisition_cost,
true_profit
FROM `project-713e972a-ed1b-4c41-89c.marketplace_analytics.orders_clean`;
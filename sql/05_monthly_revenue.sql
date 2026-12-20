WITH monthly AS (
  SELECT
    DATE_TRUNC('month', o.order_purchase_timestamp)::date AS month,
    COUNT(DISTINCT o.order_id) AS orders,
    SUM(oi.price) AS revenue
  FROM delivered_orders o
  JOIN order_items oi ON oi.order_id = o.order_id
  GROUP BY 1
)
SELECT
  month,
  orders,
  ROUND(revenue, 2) AS revenue,
  ROUND(revenue / orders, 2) AS avg_order_value,
  ROUND(100.0 * (revenue - LAG(revenue) OVER (ORDER BY month))
        / LAG(revenue) OVER (ORDER BY month), 1) AS mom_growth_pct
FROM monthly
ORDER BY month;

WITH customer_orders AS (
  SELECT c.customer_unique_id, COUNT(DISTINCT o.order_id) AS orders
  FROM delivered_orders o
  JOIN customers c ON c.customer_id = o.customer_id
  GROUP BY 1
)
SELECT
  CASE WHEN orders = 1 THEN 'One-time' ELSE 'Repeat' END AS customer_type,
  COUNT(*) AS customers,
  ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS pct
FROM customer_orders
GROUP BY 1;

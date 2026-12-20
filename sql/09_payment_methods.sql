SELECT
  p.payment_type,
  COUNT(DISTINCT p.order_id) AS orders,
  ROUND(SUM(p.payment_value), 2) AS total_value,
  ROUND(100.0 * SUM(p.payment_value) / SUM(SUM(p.payment_value)) OVER (), 1) AS pct_of_value,
  ROUND(AVG(p.payment_installments), 1) AS avg_installments
FROM order_payments p
JOIN delivered_orders o ON o.order_id = p.order_id
GROUP BY 1
ORDER BY total_value DESC;

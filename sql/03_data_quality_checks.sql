SELECT order_status, COUNT(*) AS total
FROM orders
GROUP BY order_status
ORDER BY total DESC;
SELECT
  COUNT(*) AS total_orders,
  COUNT(*) FILTER (WHERE order_approved_at IS NULL) AS missing_approved,
  COUNT(*) FILTER (WHERE order_delivered_customer_date IS NULL) AS missing_delivered
FROM orders;
SELECT COUNT(*) AS bad_dates
FROM orders
WHERE order_delivered_customer_date < order_purchase_timestamp;
SELECT COUNT(*) - COUNT(DISTINCT review_id) AS duplicate_reviews
FROM order_reviews;

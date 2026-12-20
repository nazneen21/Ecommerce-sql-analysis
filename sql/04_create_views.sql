-- 04_create_views.sql
-- Clean views used by all later analyses.

-- Decision: revenue analysis uses delivered orders only.
CREATE VIEW delivered_orders AS
SELECT *
FROM orders
WHERE order_status = 'delivered';

-- Decision: keep one review per order (the latest one),
-- because the raw table contains duplicate review IDs.
CREATE VIEW clean_reviews AS
SELECT DISTINCT ON (order_id) *
FROM order_reviews
ORDER BY order_id, review_answer_timestamp DESC;

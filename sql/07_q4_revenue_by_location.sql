-- Question 4: which states and cities bring in the most revenue?
-- Same revenue definition and same period as question 1.
-- The location is the customer's, not the seller's.

USE olist;

-- 4a. Revenue by state.
-- avg_order_value = revenue divided by the number of orders.
SELECT
  c.customer_state,
  COUNT(DISTINCT o.order_id) AS orders_count,
  SUM(p.payment_value) AS revenue,
  ROUND(100 * SUM(p.payment_value) / SUM(SUM(p.payment_value)) OVER (), 1) AS revenue_pct,
  ROUND(SUM(p.payment_value) / COUNT(DISTINCT o.order_id), 2) AS avg_order_value
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
JOIN order_payments p ON p.order_id = o.order_id
WHERE o.order_status NOT IN ('canceled', 'unavailable')
  AND o.order_purchase_timestamp >= '2017-01-01'
  AND o.order_purchase_timestamp <  '2018-09-01'
GROUP BY c.customer_state
ORDER BY revenue DESC
LIMIT 100;

-- 4b. Top 10 cities.
-- Grouped by city and state, because two states can have a city with the same name.
SELECT
  c.customer_city,
  c.customer_state,
  COUNT(DISTINCT o.order_id) AS orders_count,
  SUM(p.payment_value) AS revenue
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
JOIN order_payments p ON p.order_id = o.order_id
WHERE o.order_status NOT IN ('canceled', 'unavailable')
  AND o.order_purchase_timestamp >= '2017-01-01'
  AND o.order_purchase_timestamp <  '2018-09-01'
GROUP BY c.customer_city, c.customer_state
ORDER BY revenue DESC
LIMIT 10;

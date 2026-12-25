-- Question 3: how many orders arrive after the promised date?
--
-- Late = delivered on a day after the estimated delivery date.
-- DATEDIFF(delivered, estimated) gives the number of days between the two dates:
-- above 0 means late, 0 or below means on time.
-- Only delivered orders that have a delivery date. Same period as question 1.

USE olist;

-- 3a. All months together.
-- "DATEDIFF(...) > 0" is 1 when true and 0 when false,
-- so SUM counts the late orders and AVG gives their share.
-- avg_days_late uses late orders only: CASE gives NULL for the others, and AVG ignores NULL.
SELECT
  COUNT(*) AS delivered_orders,
  SUM(DATEDIFF(order_delivered_customer_date, order_estimated_delivery_date) > 0) AS late_orders,
  ROUND(100 * AVG(DATEDIFF(order_delivered_customer_date, order_estimated_delivery_date) > 0), 1) AS late_pct,
  ROUND(AVG(CASE WHEN DATEDIFF(order_delivered_customer_date, order_estimated_delivery_date) > 0
                 THEN DATEDIFF(order_delivered_customer_date, order_estimated_delivery_date) END), 1) AS avg_days_late
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
  AND order_purchase_timestamp >= '2017-01-01'
  AND order_purchase_timestamp <  '2018-09-01';

-- 3b. The same calculation for each month of purchase.
SELECT
  DATE_FORMAT(order_purchase_timestamp, '%Y-%m') AS month,
  COUNT(*) AS delivered_orders,
  SUM(DATEDIFF(order_delivered_customer_date, order_estimated_delivery_date) > 0) AS late_orders,
  ROUND(100 * AVG(DATEDIFF(order_delivered_customer_date, order_estimated_delivery_date) > 0), 1) AS late_pct
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
  AND order_purchase_timestamp >= '2017-01-01'
  AND order_purchase_timestamp <  '2018-09-01'
GROUP BY DATE_FORMAT(order_purchase_timestamp, '%Y-%m')
ORDER BY month
LIMIT 100;

-- 3c. The same calculation for each customer state.
-- States with few delivered orders have a less reliable rate, so read late_pct with delivered_orders.
SELECT
  c.customer_state,
  COUNT(*) AS delivered_orders,
  SUM(DATEDIFF(o.order_delivered_customer_date, o.order_estimated_delivery_date) > 0) AS late_orders,
  ROUND(100 * AVG(DATEDIFF(o.order_delivered_customer_date, o.order_estimated_delivery_date) > 0), 1) AS late_pct
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
  AND o.order_purchase_timestamp >= '2017-01-01'
  AND o.order_purchase_timestamp <  '2018-09-01'
GROUP BY c.customer_state
ORDER BY late_pct DESC
LIMIT 100;

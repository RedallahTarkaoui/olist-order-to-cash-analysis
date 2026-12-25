-- Question 1: how much revenue per month, and how fast does it grow?
--
-- Revenue = total paid by customers, freight included, by month of purchase,
-- without canceled or unavailable orders. Amounts are in Brazilian reais.
-- Period: January 2017 to August 2018. The months outside it are missing or almost empty.

USE olist;

-- Step 1: "monthly" is a temporary result with one row per month.
WITH monthly AS (
  SELECT
    DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS month,
    COUNT(DISTINCT o.order_id) AS orders_count,  -- DISTINCT: an order with 2 payments counts once
    SUM(p.payment_value) AS revenue
  FROM orders o
  JOIN order_payments p ON p.order_id = o.order_id
  WHERE o.order_status NOT IN ('canceled', 'unavailable')
    AND o.order_purchase_timestamp >= '2017-01-01'
    AND o.order_purchase_timestamp <  '2018-09-01'
  GROUP BY DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m')
)
-- Step 2: compare each month with the month before.
-- LAG(revenue) gives the revenue of the previous row.
-- The first month has no previous row, so its growth is NULL.
SELECT
  month,
  orders_count,
  revenue,
  ROUND(100 * (revenue - LAG(revenue) OVER (ORDER BY month))
        / LAG(revenue) OVER (ORDER BY month), 1) AS growth_pct
FROM monthly
ORDER BY month
LIMIT 100;

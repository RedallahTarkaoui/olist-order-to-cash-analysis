-- Question 2: how do customers pay, and do they use installments?
-- Same period and same order filter as question 1.

USE olist;

-- 2a. Orders and revenue by payment type.
-- An order paid in two ways is counted once in each payment type.
-- SUM(SUM(...)) OVER () is the total of all rows, used to get each share in %.
SELECT
  p.payment_type,
  COUNT(DISTINCT p.order_id) AS orders_count,
  SUM(p.payment_value) AS revenue,
  ROUND(100 * SUM(p.payment_value) / SUM(SUM(p.payment_value)) OVER (), 1) AS revenue_pct
FROM order_payments p
JOIN orders o ON o.order_id = p.order_id
WHERE o.order_status NOT IN ('canceled', 'unavailable')
  AND o.order_purchase_timestamp >= '2017-01-01'
  AND o.order_purchase_timestamp <  '2018-09-01'
GROUP BY p.payment_type
ORDER BY revenue DESC;

-- 2b. Number of installments, for credit card payments only.
-- Here each row counted is a payment, not an order.
SELECT
  p.payment_installments,
  COUNT(*) AS payments_count,
  ROUND(100 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS payments_pct,
  ROUND(AVG(p.payment_value), 2) AS avg_payment
FROM order_payments p
JOIN orders o ON o.order_id = p.order_id
WHERE p.payment_type = 'credit_card'
  AND o.order_status NOT IN ('canceled', 'unavailable')
  AND o.order_purchase_timestamp >= '2017-01-01'
  AND o.order_purchase_timestamp <  '2018-09-01'
GROUP BY p.payment_installments
ORDER BY p.payment_installments
LIMIT 100;

-- Follow-up checks: three points that the five questions left open.
-- Same period and same order filter as question 1.

USE olist;

-- 9a. Was Black Friday behind the November 2017 peak?
-- Black Friday 2017 was on November 24. This lists the five busiest days of the whole period.
SELECT
  DATE(order_purchase_timestamp) AS purchase_day,
  COUNT(*) AS orders_count
FROM orders
WHERE order_status NOT IN ('canceled', 'unavailable')
  AND order_purchase_timestamp >= '2017-01-01'
  AND order_purchase_timestamp <  '2018-09-01'
GROUP BY DATE(order_purchase_timestamp)
ORDER BY orders_count DESC
LIMIT 5;

-- 9b. Do the payments match the price of the items plus freight?
-- An order can have several payments and several items. Joining the two tables directly
-- would count amounts more than once, so each table is first reduced to one row per order.
-- LEFT JOIN keeps the few orders that have a payment but no item.
WITH paid AS (
  SELECT order_id, SUM(payment_value) AS paid
  FROM order_payments
  GROUP BY order_id
),
items AS (
  SELECT order_id, SUM(price) AS price, SUM(freight_value) AS freight
  FROM order_items
  GROUP BY order_id
)
SELECT
  COUNT(*) AS orders_count,
  SUM(p.paid) AS paid,
  SUM(i.price) AS price,
  SUM(i.freight) AS freight,
  SUM(p.paid) - SUM(i.price) - SUM(i.freight) AS difference,
  SUM(i.order_id IS NULL) AS orders_without_items
FROM orders o
JOIN paid p ON p.order_id = o.order_id
LEFT JOIN items i ON i.order_id = o.order_id
WHERE o.order_status NOT IN ('canceled', 'unavailable')
  AND o.order_purchase_timestamp >= '2017-01-01'
  AND o.order_purchase_timestamp <  '2018-09-01';

-- 9c. Does freight explain why some states have a higher average order?
-- Average price of the items and average freight per order, by state.
-- Only orders that have items.
WITH items AS (
  SELECT order_id, SUM(price) AS price, SUM(freight_value) AS freight
  FROM order_items
  GROUP BY order_id
)
SELECT
  c.customer_state,
  COUNT(*) AS orders_count,
  ROUND(AVG(i.price), 2) AS avg_price,
  ROUND(AVG(i.freight), 2) AS avg_freight
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
JOIN items i ON i.order_id = o.order_id
WHERE o.order_status NOT IN ('canceled', 'unavailable')
  AND o.order_purchase_timestamp >= '2017-01-01'
  AND o.order_purchase_timestamp <  '2018-09-01'
GROUP BY c.customer_state
ORDER BY AVG(i.price + i.freight) DESC
LIMIT 100;

-- 9d. How many delivered orders have no review, or more than one?
SELECT
  COUNT(*) AS delivered_orders,
  SUM(reviews_count = 0) AS without_review,
  SUM(reviews_count > 1) AS with_several_reviews
FROM (
  SELECT o.order_id, COUNT(r.review_id) AS reviews_count
  FROM orders o
  LEFT JOIN order_reviews r ON r.order_id = o.order_id
  WHERE o.order_status = 'delivered'
    AND o.order_delivered_customer_date IS NOT NULL
    AND o.order_purchase_timestamp >= '2017-01-01'
    AND o.order_purchase_timestamp <  '2018-09-01'
  GROUP BY o.order_id
) AS reviews_per_order;

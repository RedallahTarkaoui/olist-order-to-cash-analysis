-- Question 5: do late deliveries get worse reviews?
-- Same definition of "late" and same filters as question 3.
-- Each row counted is a review, not an order: some orders have no review, and some have more than one.
-- The result shows a link between delay and score, not a proof of cause.

USE olist;

-- 5a. On time versus late.
-- "review_score <= 2" is 1 when true and 0 when false, so AVG gives the share of bad reviews.
SELECT
  CASE WHEN DATEDIFF(o.order_delivered_customer_date, o.order_estimated_delivery_date) > 0
       THEN 'late' ELSE 'on time' END AS delivery,
  COUNT(*) AS reviews_count,
  ROUND(AVG(r.review_score), 2) AS avg_score,
  ROUND(100 * AVG(r.review_score <= 2), 1) AS pct_1_or_2_stars,
  ROUND(100 * AVG(r.review_score = 5), 1) AS pct_5_stars
FROM orders o
JOIN order_reviews r ON r.order_id = o.order_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
  AND o.order_purchase_timestamp >= '2017-01-01'
  AND o.order_purchase_timestamp <  '2018-09-01'
GROUP BY delivery
ORDER BY avg_score DESC;

-- 5b. Average score by length of delay.
-- CASE stops at the first condition that is true, so each review is in one group only.
-- The numbers 0 to 3 at the start of the names keep the groups in the right order.
SELECT
  CASE
    WHEN DATEDIFF(o.order_delivered_customer_date, o.order_estimated_delivery_date) <= 0 THEN '0. on time'
    WHEN DATEDIFF(o.order_delivered_customer_date, o.order_estimated_delivery_date) <= 3 THEN '1. 1-3 days late'
    WHEN DATEDIFF(o.order_delivered_customer_date, o.order_estimated_delivery_date) <= 7 THEN '2. 4-7 days late'
    ELSE '3. 8+ days late'
  END AS delay_group,
  COUNT(*) AS reviews_count,
  ROUND(AVG(r.review_score), 2) AS avg_score
FROM orders o
JOIN order_reviews r ON r.order_id = o.order_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
  AND o.order_purchase_timestamp >= '2017-01-01'
  AND o.order_purchase_timestamp <  '2018-09-01'
GROUP BY delay_group
ORDER BY delay_group;

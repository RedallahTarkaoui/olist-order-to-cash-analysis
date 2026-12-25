-- 03. Check that the load worked, before calculating anything.
--
-- The first five lines must match the number of rows in the CSV files:
--   customers 99441, orders 99441, order_payments 103886,
--   order_reviews 99224, order_items 112650
-- The two "bad" lines must be 0.
-- The last line can be above 0: some orders have no delivery date.

USE olist;

SELECT 'customers' AS check_name, COUNT(*) AS result FROM customers
UNION ALL SELECT 'orders', COUNT(*) FROM orders
UNION ALL SELECT 'order_payments', COUNT(*) FROM order_payments
UNION ALL SELECT 'order_reviews', COUNT(*) FROM order_reviews
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items
-- A date that was not read correctly can become 0000-00-00, which is before 2000.
UNION ALL SELECT 'bad order dates', COUNT(*) FROM orders
  WHERE order_purchase_timestamp < '2000-01-01'
     OR order_estimated_delivery_date < '2000-01-01'
     OR order_delivered_customer_date < '2000-01-01'
UNION ALL SELECT 'bad review scores', COUNT(*) FROM order_reviews
  WHERE review_score NOT BETWEEN 1 AND 5
UNION ALL SELECT 'orders without delivery date', COUNT(*) FROM orders
  WHERE order_delivered_customer_date IS NULL;

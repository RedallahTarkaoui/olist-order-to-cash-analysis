-- 02. Load the five CSV files into the tables.
-- Run this file once, after 01_create_tables.sql.
--
-- CHANGE THE PATHS: 'C:/olist/' is an example folder.
-- Replace it with your own folder in the five commands, and keep the forward slashes (/).
--
-- The order matters: customers first, then orders, then the tables that point to orders.
--
-- What the options mean:
--   FIELDS TERMINATED BY ','    a comma separates the columns
--   OPTIONALLY ENCLOSED BY '"'  some values are inside double quotes
--   ESCAPED BY ''               a backslash in the text is a normal character
--   LINES TERMINATED BY '\n'    each row ends with a new line
--   IGNORE 1 LINES              skip the header row

USE olist;

LOAD DATA INFILE 'C:/olist/olist_customers_dataset.csv'
INTO TABLE customers CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY ''
LINES TERMINATED BY '\n' IGNORE 1 LINES;

-- Some dates are empty in the file. Each one is first read into a variable (@...),
-- then NULLIF turns the empty text into NULL, which means "no date".
LOAD DATA INFILE 'C:/olist/olist_orders_dataset.csv'
INTO TABLE orders CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY ''
LINES TERMINATED BY '\n' IGNORE 1 LINES
(order_id, customer_id, order_status, order_purchase_timestamp,
 @approved, @carrier, @delivered, order_estimated_delivery_date)
SET order_approved_at = NULLIF(@approved, ''),
    order_delivered_carrier_date = NULLIF(@carrier, ''),
    order_delivered_customer_date = NULLIF(@delivered, '');

LOAD DATA INFILE 'C:/olist/olist_order_payments_dataset.csv'
INTO TABLE order_payments CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY ''
LINES TERMINATED BY '\n' IGNORE 1 LINES;

-- Same method here: an empty title or comment becomes NULL.
LOAD DATA INFILE 'C:/olist/olist_order_reviews_dataset.csv'
INTO TABLE order_reviews CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY ''
LINES TERMINATED BY '\n' IGNORE 1 LINES
(review_id, order_id, review_score, @title, @message,
 review_creation_date, review_answer_timestamp)
SET review_comment_title = NULLIF(@title, ''),
    review_comment_message = NULLIF(@message, '');

LOAD DATA INFILE 'C:/olist/olist_order_items_dataset.csv'
INTO TABLE order_items CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY ''
LINES TERMINATED BY '\n' IGNORE 1 LINES;

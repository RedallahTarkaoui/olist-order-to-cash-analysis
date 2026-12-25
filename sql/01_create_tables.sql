-- 01. Create the database and its five tables.
-- Run this file first. Written for MariaDB (XAMPP).

-- utf8mb4 stores every kind of letter. The reviews are in Portuguese (ã, ç, é).
CREATE DATABASE olist CHARACTER SET utf8mb4;
USE olist;

-- One row per customer_id. Each order points to one customer_id.
CREATE TABLE customers (
  customer_id              CHAR(32)     NOT NULL,
  customer_unique_id       CHAR(32)     NOT NULL,
  customer_zip_code_prefix CHAR(5)      NOT NULL,  -- text, so a zip code keeps its first 0
  customer_city            VARCHAR(100) NOT NULL,
  customer_state           CHAR(2)      NOT NULL,
  PRIMARY KEY (customer_id)
);

-- One row per order.
-- Three dates can be NULL, because some orders were never approved, shipped or delivered.
CREATE TABLE orders (
  order_id                      CHAR(32)    NOT NULL,
  customer_id                   CHAR(32)    NOT NULL,
  order_status                  VARCHAR(20) NOT NULL,
  order_purchase_timestamp      DATETIME    NOT NULL,
  order_approved_at             DATETIME    NULL,
  order_delivered_carrier_date  DATETIME    NULL,
  order_delivered_customer_date DATETIME    NULL,
  order_estimated_delivery_date DATETIME    NOT NULL,  -- the promised date
  PRIMARY KEY (order_id),
  FOREIGN KEY (customer_id) REFERENCES customers (customer_id)
);

-- One row per payment. One order can have several payments,
-- so the primary key needs two columns.
CREATE TABLE order_payments (
  order_id             CHAR(32)      NOT NULL,
  payment_sequential   INT           NOT NULL,  -- 1st, 2nd, 3rd payment of the order
  payment_type         VARCHAR(30)   NOT NULL,
  payment_installments INT           NOT NULL,
  payment_value        DECIMAL(10,2) NOT NULL,  -- DECIMAL keeps money exact
  PRIMARY KEY (order_id, payment_sequential),
  FOREIGN KEY (order_id) REFERENCES orders (order_id)
);

-- One row per review of an order. The comment is optional.
CREATE TABLE order_reviews (
  review_id               CHAR(32)     NOT NULL,
  order_id                CHAR(32)     NOT NULL,
  review_score            INT          NOT NULL,  -- from 1 to 5 stars
  review_comment_title    VARCHAR(255) NULL,
  review_comment_message  TEXT         NULL,
  review_creation_date    DATETIME     NULL,
  review_answer_timestamp DATETIME     NULL,
  PRIMARY KEY (review_id, order_id),
  FOREIGN KEY (order_id) REFERENCES orders (order_id)
);

-- One row per item in an order.
CREATE TABLE order_items (
  order_id            CHAR(32)      NOT NULL,
  order_item_id       INT           NOT NULL,  -- 1st, 2nd, 3rd item of the order
  product_id          CHAR(32)      NOT NULL,
  seller_id           CHAR(32)      NOT NULL,
  shipping_limit_date DATETIME      NOT NULL,
  price               DECIMAL(10,2) NOT NULL,
  freight_value       DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (order_id, order_item_id),
  FOREIGN KEY (order_id) REFERENCES orders (order_id)
);

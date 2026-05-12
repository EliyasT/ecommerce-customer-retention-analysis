-- =====================================================
-- DATA CLEANING & TYPE CONVERSION
-- Goal: Clean imported CSV data and convert text columns
--       into proper SQL data types for analysis
-- =====================================================

-- Orders table
ALTER TABLE orders
ALTER COLUMN order_purchase_timestamp 
    TYPE TIMESTAMP USING NULLIF(order_purchase_timestamp, '')::timestamp,
ALTER COLUMN order_approved_at 
    TYPE TIMESTAMP USING NULLIF(order_approved_at, '')::timestamp,
ALTER COLUMN order_delivered_carrier_date 
    TYPE TIMESTAMP USING NULLIF(order_delivered_carrier_date, '')::timestamp,
ALTER COLUMN order_delivered_customer_date 
    TYPE TIMESTAMP USING NULLIF(order_delivered_customer_date, '')::timestamp,
ALTER COLUMN order_estimated_delivery_date 
    TYPE TIMESTAMP USING NULLIF(order_estimated_delivery_date, '')::timestamp;

-- Order items table
ALTER TABLE order_items
ALTER COLUMN shipping_limit_date 
    TYPE TIMESTAMP USING NULLIF(shipping_limit_date, '')::timestamp;

-- Reviews table
ALTER TABLE reviews
ALTER COLUMN review_creation_date 
    TYPE TIMESTAMP USING NULLIF(review_creation_date, '')::timestamp,
ALTER COLUMN review_answer_timestamp 
    TYPE TIMESTAMP USING NULLIF(review_answer_timestamp, '')::timestamp;
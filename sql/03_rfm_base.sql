-- =====================================================
-- RFM CUSTOMER SEGMENTATION
-- Goal: Create customer-level RFM metrics for segmentation
-- =====================================================

WITH customer_orders AS (
    SELECT 
        c.customer_unique_id,
        o.order_id,
        o.order_purchase_timestamp,
        p.payment_value
    FROM customers c
    JOIN orders o 
        ON c.customer_id = o.customer_id
    JOIN payments p 
        ON o.order_id = p.order_id
    WHERE o.order_status = 'delivered'
)
SELECT 
    customer_unique_id,
    MAX(order_purchase_timestamp) AS last_purchase_date,
    COUNT(DISTINCT order_id) AS frequency,
    SUM(payment_value) AS monetary
FROM customer_orders
GROUP BY customer_unique_id;
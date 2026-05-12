-- =====================================================
-- REPEAT PURCHASE ANALYSIS
-- Goal: Measure repeat purchase behavior and calculate
--       the percentage of customers making multiple orders
-- =====================================================

WITH customer_orders AS (
    SELECT 
        c.customer_unique_id,
        COUNT(o.order_id) AS total_orders
    FROM customers c
    JOIN orders o 
        ON c.customer_id = o.customer_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_unique_id
)
SELECT 
    COUNT(*) AS total_customers,
    SUM(CASE WHEN total_orders > 1 THEN 1 ELSE 0 END) AS repeat_customers,
    ROUND(
        SUM(CASE WHEN total_orders > 1 THEN 1 ELSE 0 END) * 100.0 
        / COUNT(*), 
        2
    ) AS repeat_purchase_rate_percent
FROM customer_orders;
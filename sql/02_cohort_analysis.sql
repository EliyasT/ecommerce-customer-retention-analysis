-- =====================================================
-- COHORT RETENTION ANALYSIS
-- Goal: Track customer retention over time based on
--       customers' first purchase month
-- =====================================================

WITH first_purchase AS (
    SELECT 
        c.customer_unique_id,
        MIN(o.order_purchase_timestamp) AS first_purchase_date
    FROM customers c
    JOIN orders o 
        ON c.customer_id = o.customer_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_unique_id
),
cohort_data AS (
    SELECT 
        c.customer_unique_id,
        DATE_TRUNC('month', fp.first_purchase_date) AS cohort_month,
        DATE_TRUNC('month', o.order_purchase_timestamp) AS order_month
    FROM customers c
    JOIN orders o 
        ON c.customer_id = o.customer_id
    JOIN first_purchase fp 
        ON c.customer_unique_id = fp.customer_unique_id
    WHERE o.order_status = 'delivered'
),
cohort_index AS (
    SELECT 
        customer_unique_id,
        cohort_month,
        order_month,
        (
            EXTRACT(YEAR FROM age(order_month, cohort_month)) * 12 +
            EXTRACT(MONTH FROM age(order_month, cohort_month))
        )::INT AS month_number
    FROM cohort_data
),
cohort_counts AS (
    SELECT 
        cohort_month,
        month_number,
        COUNT(DISTINCT customer_unique_id) AS num_customers
    FROM cohort_index
    GROUP BY cohort_month, month_number
),
cohort_size AS (
    SELECT 
        cohort_month,
        num_customers AS cohort_size
    FROM cohort_counts
    WHERE month_number = 0
)
SELECT 
    TO_CHAR(cc.cohort_month, 'YYYY-MM') AS cohort_month,
    cc.month_number,
    cc.num_customers,
    cs.cohort_size,
    ROUND(cc.num_customers * 100.0 / cs.cohort_size, 2) AS retention_rate_percent
FROM cohort_counts cc
JOIN cohort_size cs 
    ON cc.cohort_month = cs.cohort_month
WHERE cc.month_number <= 6
ORDER BY cc.cohort_month, cc.month_number;
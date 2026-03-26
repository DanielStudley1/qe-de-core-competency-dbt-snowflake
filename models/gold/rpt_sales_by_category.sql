{{ config(
    materialized='table',
    tags=['gold', 'report']
) }}

-- ============================================================================
-- GOLD LAYER - REPORT: SALES BY CATEGORY
-- ============================================================================
-- Aggregates total revenue and order count per product category
-- ============================================================================

SELECT
    c.category_id,
    c.category_name,
    c.department,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    COUNT(DISTINCT oi.customer_id) AS customer_count,
    COALESCE(SUM(oi.quantity), 0) AS total_units_sold,
    COALESCE(SUM(oi.line_total), 0) AS total_revenue
FROM {{ ref('dim_categories') }} c
LEFT JOIN {{ ref('stg_products') }} p
    ON UPPER(TRIM(p.product_category)) = c.category_name
LEFT JOIN {{ ref('fct_order_items') }} oi
    ON oi.product_id = p.product_id
GROUP BY c.category_id, c.category_name, c.department
ORDER BY total_revenue DESC

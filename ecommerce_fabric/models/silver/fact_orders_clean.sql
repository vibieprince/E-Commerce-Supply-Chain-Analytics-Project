-- Purpose: Canonical order fact table (used by all aggregations)

{{ config(materialized='table', alias='fact_orders_clean') }}

select
    order_id,
    customer_id,
    product_id,

    order_date,
    product_category,

    quantity,
    order_amount,

    order_status,
    is_delivered,
    is_returned,
    is_cancelled,
    is_failed_order

from {{ ref('bronze_orders') }};

{{ config(
    materialized = 'view',
    alias = 'bronze_orders'
) }}

select
    -- Identifiers
    order_id,
    customer_id,
    product_id,

    -- Dates
    order_date,

    -- Product info
    product_category,

    -- Metrics
    quantity,
    order_amount,

    -- Status
    order_status,

    -- Business flags (already validated in staging)
    is_delivered,
    is_returned,
    is_cancelled,
    is_failed_order

from {{ ref('stg_orders') }}

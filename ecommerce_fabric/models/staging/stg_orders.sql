{{ config(
    materialized = 'view',
    alias = 'stg_orders'
) }}

select
    -- Primary identifiers
    order_id,
    customer_id,
    product_id,

    -- Dates
    cast(order_date as date) as order_date,

    -- Product info
    product_category,

    -- Metrics
    cast(quantity as int) as quantity,
    cast(order_amount as decimal(18,2)) as order_amount,

    -- Order status (normalized)
    upper(order_status) as order_status,

    -- ✅ Derived flags (used everywhere later)
    case 
        when upper(order_status) = 'DELIVERED' then 1 
        else 0 
    end as is_delivered,

    case 
        when upper(order_status) = 'RETURNED' then 1 
        else 0 
    end as is_returned,

    case 
        when upper(order_status) = 'CANCELLED' then 1 
        else 0 
    end as is_cancelled,

    -- ❗ Business-critical flag
    case
        when upper(order_status) in ('CANCELLED', 'RETURNED') then 1
        else 0
    end as is_failed_order

from {{ source('source', 'source_orders') }}

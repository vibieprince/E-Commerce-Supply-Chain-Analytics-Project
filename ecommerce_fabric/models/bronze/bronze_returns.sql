{{ config(
    materialized = 'view',
    alias = 'bronze_returns'
) }}

select
    -- Identifiers
    order_id,

    -- Dates
    return_date,

    -- Return attributes
    return_reason,
    refund_status,

    -- Monetary metrics
    refund_amount,

    -- Business flags (validated in staging)
    is_refunded,
    is_quality_issue,
    is_logistics_issue,
    is_customer_driven_return

from {{ ref('stg_returns') }}

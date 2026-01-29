{{ config(
    materialized = 'view',
    alias = 'stg_returns'
) }}

select
    -- Identifiers
    order_id,

    -- Dates
    cast(return_date as date) as return_date,

    -- Return details
    upper(return_reason) as return_reason,

    -- Refund metrics
    cast(refund_amount as decimal(18,2)) as refund_amount,
    upper(refund_status) as refund_status,

    -- Derived flags (critical for analysis)
    case
        when upper(refund_status) = 'REFUNDED' then 1
        else 0
    end as is_refunded,

    case
        when upper(return_reason) in (
            'DEFECTIVE ITEM',
            'DAMAGED IN TRANSIT'
        ) then 1
        else 0
    end as is_quality_issue,

    case
        when upper(return_reason) in (
            'WRONG ITEM DELIVERED',
            'LATE DELIVERY'
        ) then 1
        else 0
    end as is_logistics_issue,

    case
        when upper(return_reason) = 'CHANGED MIND' then 1
        else 0
    end as is_customer_driven_return

from {{ source('source', 'source_returns') }}

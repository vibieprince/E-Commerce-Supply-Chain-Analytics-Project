{{ config(
    materialized='view',
    alias='stg_payments'
) }}

select
    -- Join key
    order_id,

    -- Date
    cast(payment_date as date) as payment_date,

    -- Payment details
    payment_mode,
    payment_status,

    -- Amounts
    cast(paid_amount as decimal(18,2))   as paid_amount,
    cast(refund_amount as decimal(18,2)) as refund_amount,

    -- Flags for analytics
    case
        when payment_status = 'Success' then 1
        else 0
    end as is_payment_successful,

    case
        when payment_status = 'Refunded'
             or refund_amount > 0 then 1
        else 0
    end as is_refunded

from {{ source('source', 'source_payments') }}

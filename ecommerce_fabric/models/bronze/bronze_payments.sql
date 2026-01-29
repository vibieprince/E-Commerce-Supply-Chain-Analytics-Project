{{ config(
    materialized = 'view',
    alias = 'bronze_payments'
) }}

select
    -- Identifiers
    order_id,

    -- Dates
    payment_date,

    -- Payment attributes
    payment_mode,
    payment_status,

    -- Monetary metrics
    paid_amount,
    refund_amount,

    -- Business flags (validated in staging)
    is_payment_successful,
    is_refunded

from {{ ref('stg_payments') }}

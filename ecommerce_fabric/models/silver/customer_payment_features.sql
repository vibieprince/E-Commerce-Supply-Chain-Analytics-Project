-- Purpose: Financial trust & payment reliability
{{ config(materialized='table', alias='customer_payment_features') }}

select
    o.customer_id,

    /* -------------------------------
       Payment volume & value
       ------------------------------- */

    count(*) as total_payment_attempts,

    sum(p.paid_amount) as total_paid_amount,
    sum(p.refund_amount) as total_refund_amount,

    avg(p.paid_amount) as avg_payment_amount,

    /* -------------------------------
       Payment outcome counts
       ------------------------------- */

    sum(case when p.is_payment_successful = 1 then 1 else 0 end)
        as successful_payments,

    sum(case when p.is_refunded = 1 then 1 else 0 end)
        as refunded_payments,

    sum(case when p.is_payment_successful = 0 then 1 else 0 end)
        as failed_payments,

    /* -------------------------------
       Payment reliability metrics
       ------------------------------- */

    -- Success = NOT failed (refunds are still initial success)
    cast(
        sum(case when p.is_payment_successful = 1 then 1 else 0 end)
        as float
    )
    /
    nullif(count(*), 0)
        as payment_success_rate,

    -- Refund risk among successful payments
    cast(
        sum(case when p.is_refunded = 1 then 1 else 0 end)
        as float
    )
    /
    nullif(
        sum(case when p.is_payment_successful = 1 then 1 else 0 end),
        0
    )
        as refund_rate

from {{ ref('bronze_payments') }} p
join {{ ref('fact_orders_clean') }} o
  on p.order_id = o.order_id
group by o.customer_id;

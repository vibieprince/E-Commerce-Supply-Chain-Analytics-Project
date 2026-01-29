-- Purpose: FINAL JOINED FEATURE SET (Customer-level ML table)
{{ config(materialized='table', alias='silver_customer_features') }}

select
    c.customer_id,

    /* -------------------------------
       Identity & demographics
       ------------------------------- */

    c.gender,
    c.customer_age,
    c.city,
    c.state,
    c.device_type,
    c.is_premium_member,

    /* -------------------------------
       Order behavior
       ------------------------------- */

    coalesce(o.total_orders, 0)              as total_orders,
    coalesce(o.avg_order_value, 0)           as avg_order_value,
    coalesce(o.return_rate, 0)               as return_rate,
    coalesce(o.cancellation_rate, 0)         as cancellation_rate,
    o.days_since_last_order,   -- keep NULL if no orders

    /* -------------------------------
       Payment behavior
       ------------------------------- */

    coalesce(p.payment_success_rate, 0)      as payment_success_rate,
    coalesce(p.total_paid_amount, 0)         as total_paid_amount,

    /* -------------------------------
       Return behavior
       ------------------------------- */

    coalesce(r.quality_issue_ratio, 0)        as quality_issue_ratio,

    /* -------------------------------
       Fulfillment behavior
       ------------------------------- */

    f.avg_delivery_days,   -- NULL means no delivered orders
    coalesce(f.delivery_completion_rate, 0)  as delivery_completion_rate,
    coalesce(f.delivery_quality_rate, 0)     as delivery_quality_rate,

    /* -------------------------------
       BUSINESS LABEL (heuristic, not ground truth)
       ------------------------------- */

    case
        when coalesce(o.total_orders, 0) >= 3
         and coalesce(o.return_rate, 0) < 0.30
         and coalesce(p.payment_success_rate, 0) >= 0.90
        then 1
        else 0
    end as is_loyal_customer

from {{ ref('dim_customers') }} c
left join {{ ref('customer_order_features') }} o
  on c.customer_id = o.customer_id
left join {{ ref('customer_payment_features') }} p
  on c.customer_id = p.customer_id
left join {{ ref('customer_return_features') }} r
  on c.customer_id = r.customer_id
left join {{ ref('customer_fulfillment_features') }} f
  on c.customer_id = f.customer_id;

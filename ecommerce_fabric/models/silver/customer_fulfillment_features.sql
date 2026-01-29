-- Purpose: Delivery experience & SLA performance (ML-safe)
{{ config(materialized='table', alias='customer_fulfillment_features') }}

select
    o.customer_id,

    /* -------------------------------
       Delivery duration metrics
       ------------------------------- */

    avg(case
        when s.is_delivered = 1 then s.delivery_days
        else null
    end) as avg_delivery_days,

    /* Keep NULLs – do NOT fake 0s for ML */
    count(case when s.is_delivered = 1 then 1 end)
        as delivered_orders,

    /* -------------------------------
       Speed-based metrics
       ------------------------------- */

    sum(case when s.is_fast_delivery = 1 then 1 else 0 end)
        as fast_deliveries,

    sum(case when s.is_delayed_delivery = 1 then 1 else 0 end)
        as delayed_deliveries,

    /* -------------------------------
       Completion & quality rates
       ------------------------------- */

    -- Did the order reach the customer at all?
    cast(count(case when s.is_delivered = 1 then 1 end) as float)
        / nullif(count(*), 0)
        as delivery_completion_rate,

    -- Among delivered orders, how many were NOT delayed
    cast(
        count(case when s.is_delivered = 1 then 1 end)
        - sum(case when s.is_delayed_delivery = 1 then 1 else 0 end)
        as float
    ) / nullif(count(case when s.is_delivered = 1 then 1 end), 0)
        as delivery_quality_rate,

    /* -------------------------------
       Failure signals (important for ML)
       ------------------------------- */

    cast(sum(case when s.is_rto = 1 then 1 else 0 end) as float)
        / nullif(count(*), 0)
        as rto_rate

from {{ ref('bronze_shipments') }} s
join {{ ref('fact_orders_clean') }} o
  on s.order_id = o.order_id
group by o.customer_id;

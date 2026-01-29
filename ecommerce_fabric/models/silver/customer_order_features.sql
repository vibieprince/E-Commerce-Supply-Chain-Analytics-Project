-- Purpose: Frequency + monetary behavior (CORE loyalty signals)

{{ config(materialized='table', alias='customer_order_features') }}

with orders as (
    select
        customer_id,
        order_id,
        order_date,
        order_amount,
        quantity,
        is_delivered,
        is_returned,
        is_cancelled
    from {{ ref('fact_orders_clean') }}
),

aggregates as (
    select
        customer_id,

        /* -------------------------------
           Frequency & monetary signals
           ------------------------------- */
        count(*) as total_orders,
        sum(order_amount) as total_order_value,
        avg(order_amount) as avg_order_value,
        sum(quantity) as total_quantity_ordered,

        /* -------------------------------
           Outcome counts
           ------------------------------- */
        sum(is_delivered) as delivered_orders,
        sum(is_returned)  as returned_orders,
        sum(is_cancelled) as cancelled_orders,

        max(order_date) as last_order_date
    from orders
    group by customer_id
),

reference_date as (
    select max(order_date) as ref_date
    from orders
)

select
    a.customer_id,

    /* -------------------------------
       Base metrics
       ------------------------------- */
    a.total_orders,
    a.total_order_value,
    a.avg_order_value,
    a.total_quantity_ordered,
    a.delivered_orders,
    a.returned_orders,
    a.cancelled_orders,

    /* -------------------------------
       SAFE behavioral rates (bounded between 0 and 1)
       ------------------------------- */

    -- Cancelled / total (bounded)
    case
        when a.total_orders > 0
        then case
                when a.cancelled_orders * 1.0 / a.total_orders < 0 then 0
                when a.cancelled_orders * 1.0 / a.total_orders > 1 then 1
                else a.cancelled_orders * 1.0 / a.total_orders
             end
        else 0
    end as cancellation_rate,

    -- Delivered / (total - cancelled) (bounded)
    case
        when (a.total_orders - a.cancelled_orders) > 0
        then case
                when a.delivered_orders * 1.0
                     / (a.total_orders - a.cancelled_orders) < 0 then 0
                when a.delivered_orders * 1.0
                     / (a.total_orders - a.cancelled_orders) > 1 then 1
                else a.delivered_orders * 1.0
                     / (a.total_orders - a.cancelled_orders)
             end
        else 0
    end as delivery_rate,

    -- Returned / delivered (bounded)
    case
        when a.delivered_orders > 0
        then case
                when a.returned_orders * 1.0 / a.delivered_orders < 0 then 0
                when a.returned_orders * 1.0 / a.delivered_orders > 1 then 1
                else a.returned_orders * 1.0 / a.delivered_orders
             end
        else 0
    end as return_rate,

    /* -------------------------------
       Recency (dataset-aware)
       ------------------------------- */
    datediff(
        day,
        a.last_order_date,
        r.ref_date
    ) as days_since_last_order

from aggregates a
cross join reference_date r;

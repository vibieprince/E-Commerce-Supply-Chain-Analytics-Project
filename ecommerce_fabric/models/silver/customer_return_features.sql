-- Purpose: Customer intent & dissatisfaction patterns
{{ config(materialized='table', alias='customer_return_features') }}

select
    o.customer_id,

    /* -------------------------------
       Return volume & value
       ------------------------------- */

    count(*) as total_returns,

    sum(r.refund_amount) as total_refunded_amount,

    avg(r.refund_amount) as avg_refund_amount,

    /* -------------------------------
       Return reason breakdown
       ------------------------------- */

    sum(case when r.is_quality_issue = 1 then 1 else 0 end)
        as quality_related_returns,

    sum(case when r.is_logistics_issue = 1 then 1 else 0 end)
        as logistics_related_returns,

    sum(case when r.is_customer_driven_return = 1 then 1 else 0 end)
        as customer_driven_returns,

    /* -------------------------------
       Return composition ratios
       ------------------------------- */

    cast(
        sum(case when r.is_quality_issue = 1 then 1 else 0 end)
        as float
    ) / nullif(count(*), 0)
        as quality_issue_ratio,

    cast(
        sum(case when r.is_logistics_issue = 1 then 1 else 0 end)
        as float
    ) / nullif(count(*), 0)
        as logistics_issue_ratio,

    cast(
        sum(case when r.is_customer_driven_return = 1 then 1 else 0 end)
        as float
    ) / nullif(count(*), 0)
        as customer_driven_ratio

from {{ ref('bronze_returns') }} r
join {{ ref('fact_orders_clean') }} o
  on r.order_id = o.order_id
group by o.customer_id;

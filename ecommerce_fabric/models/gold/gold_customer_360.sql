select
    c.customer_id,
    c.gender,
    c.customer_age,
    c.city,
    c.state,
    c.device_type,
    c.is_premium_member,

    s.total_orders,
    s.avg_order_value,
    s.return_rate,
    s.cancellation_rate,
    s.payment_success_rate,
    s.delivery_quality_rate,

    ml.customer_segment,
    ml.customer_cluster,
    ml.is_loyal_customer

from {{ ref('dim_customers') }} c
left join {{ ref('silver_customer_features') }} s
    on c.customer_id = s.customer_id
left join {{ source('ml_outputs', 'gold_customer_ml_features') }} ml
    on c.customer_id = ml.customer_id

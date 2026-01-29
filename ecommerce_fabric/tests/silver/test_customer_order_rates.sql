select *
from {{ ref('customer_order_features') }}
where
    delivery_rate < 0
    or delivery_rate > 1
    or return_rate < 0
    or return_rate > 1
    or cancellation_rate < 0
    or cancellation_rate > 1

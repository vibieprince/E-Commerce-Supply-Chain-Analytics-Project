select *
from {{ ref('customer_fulfillment_features') }}
where delivery_completion_rate < 0
   or delivery_completion_rate > 1
   or delivery_quality_rate < 0
   or delivery_quality_rate > 1

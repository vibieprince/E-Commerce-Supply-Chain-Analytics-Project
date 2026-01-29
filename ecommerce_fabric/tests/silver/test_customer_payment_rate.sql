select *
from {{ ref('customer_payment_features') }}
where payment_success_rate < 0
   or payment_success_rate > 1

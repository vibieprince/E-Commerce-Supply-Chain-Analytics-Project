select
    customer_id,
    customer_cluster,
    customer_segment,
    is_loyal_customer
from {{ source('ml_outputs', 'gold_customer_ml_features') }}

-- Used by marketing
-- Used by CRM
-- Used by Power BI
-- Zero ML noise
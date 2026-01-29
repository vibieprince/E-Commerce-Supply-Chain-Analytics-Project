select *
from {{ ref('customer_return_features') }}
where quality_issue_ratio < 0
   or quality_issue_ratio > 1

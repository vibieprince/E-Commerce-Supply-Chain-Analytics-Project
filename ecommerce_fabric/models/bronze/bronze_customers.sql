{{ config(
    materialized = 'view',
    alias = 'bronze_customers'
) }}

select
    customer_id,
    first_name,
    last_name,
    full_name,
    gender,
    date_of_birth,
    customer_age,
    signup_date,
    signup_platform,
    mobile_number,
    email_id,
    city,
    state,
    pincode,
    country,
    preferred_language,
    device_type,
    is_premium_member,
    account_status,
    is_active_account,
    is_blocked_account
from {{ ref('stg_customers') }}

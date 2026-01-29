{{ config(
    materialized='view',
    alias='stg_customers'
) }}

select
    -- Primary key
    customer_id,

    -- Customer name
    trim(first_name) as first_name,
    trim(last_name)  as last_name,
    concat(trim(first_name), ' ', trim(last_name)) as full_name,

    -- Demographics
    gender,
    cast(date_of_birth as date) as date_of_birth,

    -- Derived age (safe for analytics)
    datediff(year, cast(date_of_birth as date), CAST(GETDATE() AS DATE)) as customer_age,

    -- Signup details
    cast(signup_date as date) as signup_date,
    signup_platform,

    -- Contact info
    mobile_number,
    lower(email_id) as email_id,

    -- Location
    city,
    state,
    pincode,
    country,

    -- Preferences
    preferred_language,
    device_type,

    -- Membership
    case
        when upper(is_premium_member) in ('YES', 'TRUE', '1', 'Y') then 1
        else 0
    end as is_premium_member,

    -- Account status (controlled values)
    account_status,

    -- Status flags (VERY important for analytics)
    case
        when account_status = 'Active' then 1
        else 0
    end as is_active_account,

    case
        when account_status = 'Blocked' then 1
        else 0
    end as is_blocked_account

from {{ source('source', 'source_customers') }}
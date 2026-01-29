{{ config(
    materialized = 'view',
    alias = 'stg_shipments'
) }}

select
    -- Identifiers
    order_id,

    -- Dates
    cast(shipment_date as date)  as shipment_date,
    cast(delivery_date as date)  as delivery_date,

    -- Status
    upper(shipment_status) as shipment_status,

    -- Delivery metrics (SAFE CAST)
    cast(cast(delivery_days as float) as int) as delivery_days,

    -- Logistics
    upper(logistics_partner) as logistics_partner,

    -- Derived business flags
    case
        when upper(shipment_status) = 'DELIVERED' then 1
        else 0
    end as is_delivered,

    case
        when upper(shipment_status) = 'RTO' then 1
        else 0
    end as is_rto,

    case
        when upper(shipment_status) = 'NOT SHIPPED' then 1
        else 0
    end as is_not_shipped,

    -- SLA / performance indicators (FIXED)
    case
        when try_cast(delivery_days as float) is not null
             and try_cast(delivery_days as float) <= 2
        then 1 else 0
    end as is_fast_delivery,

    case
        when try_cast(delivery_days as float) is not null
             and try_cast(delivery_days as float) > 5
        then 1 else 0
    end as is_delayed_delivery,

    -- Lifecycle flags
    case
        when shipment_date is not null then 1
        else 0
    end as is_shipment_initiated,

    case
        when shipment_date is not null
         and delivery_date is not null then 1
        else 0
    end as is_shipment_completed

from {{ source('source', 'source_shipments') }}

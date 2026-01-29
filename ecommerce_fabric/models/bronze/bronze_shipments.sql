{{ config(
    materialized = 'view',
    alias = 'bronze_shipments'
) }}

select
    -- Identifiers
    order_id,

    -- Dates
    shipment_date,
    delivery_date,

    -- Shipment attributes
    shipment_status,
    logistics_partner,

    -- Delivery metrics
    delivery_days,

    -- Operational flags (validated in staging)
    is_delivered,
    is_rto,
    is_not_shipped,
    is_fast_delivery,
    is_delayed_delivery,
    is_shipment_initiated,
    is_shipment_completed

from {{ ref('stg_shipments') }}

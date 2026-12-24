{{ config(materialized='table') }}

SELECT
    branch_id,
    ifsc_code,
    branch_name,
    city,
    region_zone,
    branch_manager_id,
    branch_tier,
    contact_phone,
    is_active,
    updated_at

FROM {{ ref('branch') }}


{% snapshot bank_snap_scd2 %}

{{
    config(
        target_schema='PUBLIC',
        unique_key='branch_id',
        strategy='timestamp',
        updated_at='updated_at'
    )
}}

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
    updated_at::TIMESTAMP_NTZ AS updated_at
FROM {{ ref('bank_seed') }}

{% endsnapshot %}

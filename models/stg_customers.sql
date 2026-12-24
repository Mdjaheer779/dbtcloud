SELECT
    customer_id,
    UPPER(customer_name) AS customer_nanak,
    UPPER(city) AS city,
    balance,
    status
FROM {{ ref('bank_customers') }}

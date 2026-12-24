SELECT
    order_id,
    product_name,
    category,
    city,
    quantity,
    price,
    quantity * price AS total_amount
FROM {{ ref('sales_data') }}
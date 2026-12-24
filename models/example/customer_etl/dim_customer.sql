
{{ config(materialized='table') }}

SELECT

    COALESCE(SPLIT_PART(C_NAME, '#', 1), '?')
        AS FIRST_NAME,

    COALESCE(SPLIT_PART(C_NAME, '#', 2), '?')
        AS CUSTOMER_ID,

    COALESCE(C_ADDRESS, '?')
        AS C_ADDRESS,

    COALESCE(C_NATIONKEY, 0)
        AS C_NATIONKEY,

    REPLACE(COALESCE(C_PHONE, '?'), '-', '')
        AS C_PHONE,

    COALESCE(C_ACCTBAL, 0)
        AS C_ACCTBAL,

    COALESCE(C_MKTSEGMENT, '?')
        AS C_MKTSEGMENT,

    COALESCE(C_COMMENT, '?')
        AS C_COMMENT,

    CURRENT_TIMESTAMP()::TIMESTAMP_NTZ
        AS INSERT_DATE,

    TO_NUMBER(
        TO_CHAR(CURRENT_TIMESTAMP(), 'YYYYMMDDHH24MISS')
    ) AS LOAD_JOB_NUMBER

FROM {{ ref('stage_customer') }}

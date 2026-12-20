-- Databricks notebook source

CREATE OR REPLACE VIEW stg_dim_store AS
SELECT
    store_key,
    store_name,
    province,
    store_format,
    opened_date
FROM (
    SELECT
        TRIM(store_key) AS store_key,
        TRIM(store_name) AS store_name,
        TRIM(province) AS province,
        TRIM(store_format) AS store_format,
        CAST(opened_date AS DATE) AS opened_date,
        ROW_NUMBER() OVER (
            PARTITION BY TRIM(store_key)
            ORDER BY opened_date DESC
        ) AS rn
    FROM data_analyst.analyst.dim_store
    WHERE store_key IS NOT NULL
) t
WHERE rn = 1;

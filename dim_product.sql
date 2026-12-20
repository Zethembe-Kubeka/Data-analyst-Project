-- Databricks notebook source
CREATE OR REPLACE VIEW stg_dim_product AS
SELECT
    product_key,
    product_name,
    category,
    subcategory,
    is_script,
    list_price,
    fee_band
FROM (
    SELECT
        TRIM(product_key) AS product_key,
        TRIM(product_name) AS product_name,
        TRIM(category) AS category,
        TRIM(subcategory) AS subcategory,
        CAST(is_script AS BOOLEAN) AS is_script,
        CAST(list_price AS DECIMAL(18, 2)) AS list_price,
        NULLIF(TRIM(fee_band), '') AS fee_band,
        ROW_NUMBER() OVER (
            PARTITION BY TRIM(product_key)
            ORDER BY product_name
        ) AS rn
    FROM data_analyst.analyst.dim_product
    WHERE product_key IS NOT NULL
) t
WHERE rn = 1;

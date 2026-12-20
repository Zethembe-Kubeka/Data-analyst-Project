-- Databricks notebook source

CREATE OR REPLACE VIEW stg_product_cost_greg AS
SELECT
    product_key,
    cost_price,
    as_of,
    captured_by,
    note
FROM (
    SELECT
        TRIM(product_key) AS product_key,
        CAST(cost_price AS DECIMAL(18, 2)) AS cost_price,
        CAST(as_of AS DATE) AS as_of,
        LOWER(TRIM(captured_by)) AS captured_by,
        NULLIF(TRIM(note), '') AS note,
        ROW_NUMBER() OVER (
            PARTITION BY TRIM(product_key)
            ORDER BY CAST(as_of AS DATE) DESC, CAST(cost_price AS DECIMAL(18, 2)) DESC
        ) AS rn
    FROM data_analyst.analyst.product_cost_greg
    WHERE product_key IS NOT NULL
) t
WHERE rn = 1;

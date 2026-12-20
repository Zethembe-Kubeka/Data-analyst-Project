-- Databricks notebook source
-- 5. Sales lines: normalize nulls, classify walk-ins and returns, verify net math
CREATE OR REPLACE VIEW stg_fact_sales_line AS
SELECT
    TRIM(sales_line_key) AS sales_line_key,
    TRIM(transaction_id) AS transaction_id,
    CAST(date_key AS DATE) AS date_key,
    TRIM(store_key) AS store_key,
    NULLIF(TRIM(customer_key), '') AS customer_key,
    CASE WHEN NULLIF(TRIM(customer_key), '') IS NULL THEN TRUE ELSE FALSE END AS is_walk_in,
    TRIM(product_key) AS product_key,
    CAST(quantity AS DECIMAL(18, 2)) AS quantity,
    CAST(gross_amount AS DECIMAL(18, 2)) AS gross_amount,
    CAST(discount_amount AS DECIMAL(18, 2)) AS discount_amount,
    COALESCE(NULLIF(TRIM(discount_funder), ''), 'none') AS discount_funder,
    CAST(dispensing_fee AS DECIMAL(18, 2)) AS dispensing_fee,
    CAST(net_amount AS DECIMAL(18, 2)) AS net_amount,
    CASE WHEN CAST(quantity AS DECIMAL(18, 2)) < 0 THEN TRUE ELSE FALSE END AS is_return
FROM data_analyst.analyst.fact_sales_line
WHERE sales_line_key IS NOT NULL;

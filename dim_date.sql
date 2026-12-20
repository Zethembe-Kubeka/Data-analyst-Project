-- Databricks notebook source

CREATE OR REPLACE VIEW stg_dim_date AS
SELECT
    CAST(date_key AS DATE) AS date_key,
    CAST(year AS INT) AS year,
    CAST(month AS INT) AS month,
    TRIM(month_name) AS month_name,
    CAST(quarter AS INT) AS quarter,
    TRIM(day_of_week) AS day_of_week,
    CAST(is_weekend AS BOOLEAN) AS is_weekend,
    CAST(fiscal_year AS INT) AS fiscal_year,
    CAST(fiscal_quarter AS INT) AS fiscal_quarter,
    CAST(fiscal_period AS INT) AS fiscal_period,
    CAST(fiscal_week AS INT) AS fiscal_week,
    TRIM(fiscal_period_label) AS fiscal_period_label
FROM data_analyst.analyst.dim_date
WHERE date_key IS NOT NULL;


CREATE OR REPLACE VIEW stg_legacy_report_figures AS
SELECT
    TRIM(report_id) AS report_id,
    TRIM(as_of) AS as_of,
    TRIM(measure) AS measure,
    TRIM(dimension) AS dimension,
    CAST(value AS DECIMAL(18, 2)) AS value
FROM legacy_report_figures;

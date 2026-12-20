-- Databricks notebook source
CREATE OR REPLACE VIEW stg_legacy_report_figures AS
SELECT
    TRIM(report_id) AS report_id,
    TRIM(as_of) AS as_of,
    TRIM(measure) AS measure,
    TRIM(dimension) AS dimension,
    CAST(value AS DECIMAL(18, 2)) AS value
FROM data_analyst.analyst.legacy_report_figures;

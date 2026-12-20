-- Databricks notebook source

CREATE OR REPLACE VIEW stg_legacy_reports AS
SELECT
    TRIM(report_id) AS report_id,
    TRIM(report_name) AS report_name,
    TRIM(tool) AS tool,
    TRIM(owner_team) AS owner_team,
    TRIM(refresh) AS refresh,
    TRIM(definition) AS definition,
    CAST(views_90d AS INT) AS views_90d,
    CAST(last_viewed AS DATE) AS last_viewed
FROM data_analyst.analyst.legacy_reports;

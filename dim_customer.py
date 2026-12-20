# Databricks notebook source
# /// script
# [tool.databricks.environment]
# environment_version = "6"
# ///
# MAGIC %sql
# MAGIC CREATE OR REPLACE VIEW stg_dim_customer AS
# MAGIC WITH cleaned_versions AS (
# MAGIC     SELECT
# MAGIC         TRIM(customer_key) AS customer_key,
# MAGIC         LOWER(TRIM(email_hash)) AS email_hash,
# MAGIC         CAST(join_date AS DATE) AS join_date,
# MAGIC         TRIM(tier) AS tier,
# MAGIC         CAST(tier_valid_from AS DATE) AS tier_valid_from,
# MAGIC         CASE
# MAGIC             WHEN CAST(tier_valid_to AS DATE) = DATE '9999-12-31' THEN NULL
# MAGIC             ELSE CAST(tier_valid_to AS DATE)
# MAGIC         END AS tier_valid_to,
# MAGIC         CAST(is_current_tier AS BOOLEAN) AS is_current_tier,
# MAGIC         TRIM(province) AS province,
# MAGIC         TRIM(age_band) AS age_band,
# MAGIC         CAST(is_active AS BOOLEAN) AS is_active
# MAGIC     FROM data_analyst.analyst.dim_customer
# MAGIC     WHERE customer_key IS NOT NULL
# MAGIC ),
# MAGIC canonical_key_map AS (
# MAGIC     SELECT
# MAGIC         customer_key,
# MAGIC         email_hash,
# MAGIC         tier,
# MAGIC         province,
# MAGIC         age_band,
# MAGIC         is_current_tier,
# MAGIC         ROW_NUMBER() OVER (
# MAGIC             PARTITION BY customer_key
# MAGIC             ORDER BY is_current_tier DESC, tier_valid_from DESC
# MAGIC         ) AS key_rn
# MAGIC     FROM cleaned_versions
# MAGIC )
# MAGIC SELECT
# MAGIC     c.customer_key,
# MAGIC     c.email_hash,
# MAGIC     c.join_date,
# MAGIC     c.tier,
# MAGIC     c.tier_valid_from,
# MAGIC     c.tier_valid_to,
# MAGIC     c.is_current_tier,
# MAGIC     c.province,
# MAGIC     c.age_band,
# MAGIC     c.is_active,
# MAGIC     k.email_hash AS canonical_email_hash
# MAGIC FROM cleaned_versions c
# MAGIC LEFT JOIN canonical_key_map k
# MAGIC     ON c.customer_key = k.customer_key
# MAGIC    AND k.key_rn = 1;

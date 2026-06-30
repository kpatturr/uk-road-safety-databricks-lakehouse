-- Databricks notebook source
-- Use Correct Catalog and Schema

USE CATALOG workspace;
USE SCHEMA road_safety_project;

-- COMMAND ----------

-- Dashboard 1 - KPI Summary

SELECT *
FROM gold_kpi_summary;

-- COMMAND ----------

-- Dashboard 2 - Monthly Trend

SELECT 
    month_start,
    severity_label,
    collision_count
FROM gold_monthly_collision_trend
ORDER BY month_start, severity_label;

-- COMMAND ----------

-- Dashboard 3 - Severity Distribution

SELECT 
    severity_label,
    SUM(collision_count) AS  collision_count
FROM gold_monthly_collision_trend
GROUP BY severity_label
ORDER BY collision_count DESC;

-- COMMAND ----------

-- Dashboard 4 - Collision by hour

SELECT
    collision_hour,
    SUM(collision_count) AS collision_count
FROM gold_time_patterns
GROUP BY collision_hour
ORDER BY collision_hour;

-- COMMAND ----------

-- Dashboard 5 - Collision by day

SELECT
  day_of_week,
  day_name,
  SUM(collision_count) AS collision_count
FROM gold_time_patterns
GROUP BY day_of_week, day_name
ORDER BY day_of_week;

-- COMMAND ----------

-- Dashboard 6 - Vehicle group risk

SELECT
  vehicle_group,
  severity_label,
  SUM(collisions_involving_vehicle_type) AS collision_count
FROM gold_vehicle_risk
GROUP BY vehicle_group, severity_label
ORDER BY collision_count DESC;

-- COMMAND ----------

-- Dashboard 7 - Casualty Type Analysis

SELECT
  casualty_type,
  casualty_severity_label,
  SUM(casualty_count) AS casualty_count
FROM workspace.road_safety_project.gold_casualty_analysis
GROUP BY casualty_type, casualty_severity_label
ORDER BY casualty_count DESC;

-- COMMAND ----------

-- Dashboard 8 - Top Local Authorities

SELECT
  location_area_code AS local_authority_code,
  SUM(collision_count) AS collision_count,
  SUM(casualty_count) AS casualty_count
FROM workspace.road_safety_project.gold_location_risk
GROUP BY location_area_code
ORDER BY collision_count DESC
LIMIT 15;

-- COMMAND ----------

-- Dashboard 9 - Data Quality Results

SELECT
  table_name,
  check_name,
  failed_records
FROM workspace.road_safety_project.gold_data_quality_results
ORDER BY failed_records DESC;
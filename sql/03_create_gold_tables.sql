-- Databricks notebook source
-- Use correct schema

USE CATALOG workspace;
USE SCHEMA road_safety_project;

-- COMMAND ----------

-- Check Tables

SHOW TABLES

-- COMMAND ----------

-- Gold KPI summary

CREATE OR REPLACE TABLE gold_kpi_summary AS
SELECT
  COUNT(DISTINCT collision_index) AS total_collisions,
  SUM(number_of_casualties) AS total_casualties,
  SUM(number_of_vehicles) AS total_vehicles_involved,

  SUM(CASE WHEN severity_label = 'Fatal' THEN 1 ELSE 0 END) AS fatal_collisions,
  SUM(CASE WHEN severity_label = 'Serious' THEN 1 ELSE 0 END) AS serious_collisions,
  SUM(CASE WHEN severity_label = 'Slight' THEN 1 ELSE 0 END) AS slight_collisions,

  ROUND(SUM(number_of_casualties) / COUNT(DISTINCT collision_index), 2) AS avg_casualties_per_collision,
  ROUND(SUM(number_of_vehicles) / COUNT(DISTINCT collision_index), 2) AS avg_vehicles_per_collision
FROM silver_collisions;

-- COMMAND ----------

-- Check Gold kpi summary

SELECT *
FROM gold_kpi_summary
LIMIT 10;

-- COMMAND ----------

-- Monthly Collision Trend

CREATE OR REPLACE TABLE gold_monthly_collision_trend AS
SELECT
  collision_year,
  collision_month,
  MAKE_DATE(collision_year, collision_month, 1) AS month_start,
  severity_label,
  COUNT(DISTINCT collision_index) AS collision_count,
  SUM(number_of_casualties) AS casualty_count
FROM silver_collisions
WHERE collision_month IS NOT NULL
GROUP BY
  collision_year,
  collision_month,
  MAKE_DATE(collision_year, collision_month, 1),
  severity_label;

-- COMMAND ----------

-- Check Monthly collision trend

SELECT *
FROM gold_monthly_collision_trend
ORDER BY month_start, severity_label;

-- COMMAND ----------

-- Time Pattern Table

CREATE OR REPLACE TABLE gold_time_patterns AS
SELECT
  day_of_week,
  day_name,
  collision_hour,
  severity_label,
  COUNT(DISTINCT collision_index) AS collision_count,
  SUM(number_of_casualties) AS casualty_count
FROM silver_collisions
WHERE collision_hour IS NOT NULL
GROUP BY
  day_of_week,
  day_name,
  collision_hour,
  severity_label;

-- COMMAND ----------

-- Check time pattern table

SELECT *
FROM gold_time_patterns
ORDER BY day_of_week, collision_hour;

-- COMMAND ----------

-- Vehicle Risk Table

CREATE OR REPLACE TABLE gold_vehicle_risk AS
SELECT
  v.vehicle_group,
  v.vehicle_type_label,
  c.severity_label,
  COUNT(*) AS vehicle_records,
  COUNT(DISTINCT v.collision_index) AS collisions_involving_vehicle_type
FROM silver_vehicles v
INNER JOIN silver_collisions c
  ON v.collision_index = c.collision_index
GROUP BY
  v.vehicle_group,
  v.vehicle_type_label,
  c.severity_label;

-- COMMAND ----------

-- Check vehicle risk table

SELECT *
FROM gold_vehicle_risk
ORDER BY collisions_involving_vehicle_type DESC;

-- COMMAND ----------

-- Casualty Analysis Table

CREATE OR REPLACE TABLE gold_casualty_analysis AS
SELECT
  casualty_type,
  casualty_gender,
  casualty_severity_label,
  COUNT(*) AS casualty_count,
  ROUND(AVG(age_of_casualty), 1) AS avg_casualty_age
FROM silver_casualties
WHERE age_of_casualty IS NULL
   OR age_of_casualty BETWEEN 0 AND 110
GROUP BY
  casualty_type,
  casualty_gender,
  casualty_severity_label;

-- COMMAND ----------

-- Check Casualty Analysis Table

SELECT *
FROM gold_casualty_analysis
ORDER BY casualty_count DESC;

-- COMMAND ----------

-- Create Location Risk Table

CREATE OR REPLACE TABLE gold_location_risk AS
SELECT
  location_area_code,
  local_authority_ons_district,
  local_authority_highway_current,
  severity_label,
  COUNT(DISTINCT collision_index) AS collision_count,
  SUM(number_of_casualties) AS casualty_count,
  ROUND(AVG(speed_limit), 1) AS avg_speed_limit
FROM silver_collisions
WHERE location_area_code IS NOT NULL
GROUP BY
  location_area_code,
  local_authority_ons_district,
  local_authority_highway_current,
  severity_label;

-- COMMAND ----------

-- Check Location Risk Table

SELECT *
FROM gold_location_risk
ORDER BY collision_count DESC;

-- COMMAND ----------

-- Check Tables

SHOW TABLES;
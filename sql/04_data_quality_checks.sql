-- Databricks notebook source
USE CATALOG workspace;
USE SCHEMA road_safety_project;

-- COMMAND ----------

-- Create Gold Data quality results table

CREATE OR REPLACE TABLE gold_data_quality_results AS

SELECT
  'silver_collisions' AS table_name,
  'Duplicate collision_index' AS check_name,
  COUNT(*) AS failed_records
FROM (
  SELECT collision_index
  FROM silver_collisions
  GROUP BY collision_index
  HAVING COUNT(*) > 1
)

UNION ALL

SELECT
  'silver_collisions' AS table_name,
  'Missing collision_date' AS check_name,
  COUNT(*) AS failed_records
FROM silver_collisions
WHERE collision_date IS NULL

UNION ALL

SELECT
  'silver_collisions' AS table_name,
  'Missing latitude or longitude' AS check_name,
  COUNT(*) AS failed_records
FROM silver_collisions
WHERE latitude IS NULL OR longitude IS NULL

UNION ALL

SELECT
  'silver_collisions' AS table_name,
  'Invalid casualty count' AS check_name,
  COUNT(*) AS failed_records
FROM silver_collisions
WHERE number_of_casualties < 0

UNION ALL

SELECT
  'silver_collisions' AS table_name,
  'Invalid vehicle count' AS check_name,
  COUNT(*) AS failed_records
FROM silver_collisions
WHERE number_of_vehicles < 0

UNION ALL

SELECT
  'silver_vehicles' AS table_name,
  'Vehicle records without matching collision' AS check_name,
  COUNT(*) AS failed_records
FROM silver_vehicles v
LEFT JOIN silver_collisions c
  ON v.collision_index = c.collision_index
WHERE c.collision_index IS NULL

UNION ALL

SELECT
  'silver_casualties' AS table_name,
  'Casualty records without matching collision' AS check_name,
  COUNT(*) AS failed_records
FROM silver_casualties ca
LEFT JOIN silver_collisions c
  ON ca.collision_index = c.collision_index
WHERE c.collision_index IS NULL

UNION ALL

SELECT
  'silver_casualties' AS table_name,
  'Invalid casualty age' AS check_name,
  COUNT(*) AS failed_records
FROM silver_casualties
WHERE age_of_casualty IS NOT NULL
  AND (age_of_casualty < 0 OR age_of_casualty > 110);

-- COMMAND ----------

-- Check Table

SELECT *
FROM gold_data_quality_results
ORDER BY failed_records DESC;
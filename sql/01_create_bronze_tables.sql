-- Databricks notebook source
-- Use Correct Catalog and Schema

USE CATALOG workspace;
USE SCHEMA road_safety_project;
SELECT current_catalog(), current_schema();

-- COMMAND ----------

-- Check Tables

SHOW TABLES;

-- COMMAND ----------

-- Create Bronze Collisions Table

CREATE OR REPLACE TABLE bronze_collisions AS
SELECT 
    *,
    current_timestamp() AS ingestion_timestamp,
    'GOV.UK Department for Transport' AS source_system,
    2024 AS source_year,
    'collisons' AS source_file_type
FROM raw_collisions_2024;

-- COMMAND ----------

-- Check bronze_collisions table

SELECT *
FROM bronze_collisions
LIMIT 10;

-- COMMAND ----------

-- Create Bronze Vehicles Table

CREATE OR REPLACE TABLE bronze_vehicles
AS
SELECT 
    *,
    current_timestamp() AS ingestion_timestamp,
    'GOV.UK Department for Transport' AS source_system,
    2024 AS source_year,
    'vehicles' AS source_file_type
FROM raw_vehicles_2024;
    

-- COMMAND ----------

-- Check bronze_vehicles table

SELECT *
FROM bronze_vehicles
LIMIT 10;

-- COMMAND ----------

-- Create Bronze Casualties Table

CREATE OR REPLACE TABLE bronze_casualties AS
SELECT
  *,
  current_timestamp() AS ingestion_timestamp,
  'GOV.UK Department for Transport' AS source_system,
  2024 AS source_year,
  'casualties' AS source_file_type
FROM raw_casualties_2024;

-- COMMAND ----------

-- Check bronze_casualties table

SELECT *
FROM bronze_casualties
LIMIT 10;

-- COMMAND ----------


-- Validate Bronze Row Counts
-- Counts should match

SELECT 'raw_collisions_2024' AS table_name, COUNT(*) AS row_count
FROM raw_collisions_2024

UNION ALL

SELECT 'bronze_collisions' AS table_name, COUNT(*) AS row_count
FROM bronze_collisions

UNION ALL

SELECT 'raw_vehicles_2024' AS table_name, COUNT(*) AS row_count
FROM raw_vehicles_2024

UNION ALL

SELECT 'bronze_vehicles' AS table_name, COUNT(*) AS row_count
FROM bronze_vehicles

UNION ALL

SELECT 'raw_casualties_2024' AS table_name, COUNT(*) AS row_count
FROM raw_casualties_2024

UNION ALL

SELECT 'bronze_casualties' AS table_name, COUNT(*) AS row_count
FROM bronze_casualties;

-- COMMAND ----------

-- Add Table Comments

COMMENT ON TABLE bronze_collisions IS
'Bronze layer table containing raw 2024 UK road collision records with ingestion metadata. Source: GOV.UK Department for Transport road safety open data.';

COMMENT ON TABLE bronze_vehicles IS
'Bronze layer table containing raw 2024 UK road vehicle records with ingestion metadata. Source: GOV.UK Department for Transport road safety open data.';

COMMENT ON TABLE bronze_casualties IS
'Bronze layer table containing raw 2024 UK road casualty records with ingestion metadata. Source: GOV.UK Department for Transport road safety open data.';

-- COMMAND ----------

-- Final Check 

SHOW TABLES IN road_safety_project;


-- COMMAND ----------

-- Describe bronze_collisions

DESCRIBE EXTENDED bronze_collisions;

-- COMMAND ----------

-- Describe bronze_vehicles

DESCRIBE EXTENDED bronze_vehicles;

-- COMMAND ----------

-- Describe bronze_casualties

DESCRIBE EXTENDED bronze_casualties;
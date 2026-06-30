-- Databricks notebook source
-- Use correct catalog and schema
USE CATALOG workspace;
USE SCHEMA road_safety_project;

-- COMMAND ----------

--  Check the current catalog and schema
SELECT current_catalog(), current_schema();

-- COMMAND ----------

-- Check table collisons
SELECT *
FROM workspace.road_safety_project.raw_collisions_2024
LIMIT 10;

-- COMMAND ----------

-- Check Rows - Collisions
SELECT COUNT(*) AS collision_rows
FROM workspace.road_safety_project.raw_collisions_2024;


-- COMMAND ----------

-- Check Table Vehicles
SELECT *
FROM workspace.road_safety_project.raw_vehicles_2024
LIMIT 10;

-- COMMAND ----------

-- Check Rows - Vehicles
SELECT COUNT(*) AS vehicle_rows
FROM workspace.road_safety_project.raw_vehicles_2024;


-- COMMAND ----------

-- Check Table Casualties
SELECT *
FROM workspace.road_safety_project.raw_casualties_2024
LIMIT 10;

-- COMMAND ----------

-- Check Rows - Casualties
SELECT COUNT(*) AS casualty_rows
FROM workspace.road_safety_project.raw_casualties_2024;

-- COMMAND ----------


-- Check all tables in schema
SHOW TABLES IN workspace.road_safety_project;

-- COMMAND ----------

-- Describe Table collisons
DESCRIBE TABLE workspace.road_safety_project.raw_collisions_2024

-- COMMAND ----------

-- Describe Table Vehicles
DESCRIBE TABLE workspace.road_safety_project.raw_vehicles_2024


-- COMMAND ----------

-- Describe Table Casualties
DESCRIBE TABLE workspace.road_safety_project.raw_casualties_2024
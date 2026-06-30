-- Databricks notebook source
-- Use correct CATALOG and SCHEMA

USE CATALOG workspace;
USE SCHEMA road_safety_project;
SELECT current_catalog(), current_schema();

-- COMMAND ----------

-- Check bronze collisions

DESCRIBE TABLE bronze_collisions;

-- COMMAND ----------

-- Check bronze vehicles

DESCRIBE TABLE bronze_vehicles;

-- COMMAND ----------

-- Check bronze casualties

DESCRIBE TABLE bronze_casualties;

-- COMMAND ----------

-- Create Silver Collisions

CREATE OR REPLACE TABLE silver_collisions AS
WITH cleaned AS (
  SELECT
    TRIM(CAST(collision_index AS STRING)) AS collision_index,
    CAST(collision_year AS INT) AS collision_year,
    TRIM(CAST(collision_ref_no AS STRING)) AS collision_ref_no,

    CAST(location_easting_osgr AS BIGINT) AS location_easting_osgr,
    CAST(location_northing_osgr AS BIGINT) AS location_northing_osgr,
    CAST(longitude AS DOUBLE) AS longitude,
    CAST(latitude AS DOUBLE) AS latitude,

    CAST(police_force AS INT) AS police_force,

    CAST(collision_severity AS INT) AS collision_severity,

    CASE
      WHEN CAST(collision_severity AS INT) = 1 THEN 'Fatal'
      WHEN CAST(collision_severity AS INT) = 2 THEN 'Serious'
      WHEN CAST(collision_severity AS INT) = 3 THEN 'Slight'
      ELSE 'Unknown'
    END AS severity_label,

    CAST(number_of_vehicles AS INT) AS number_of_vehicles,
    CAST(number_of_casualties AS INT) AS number_of_casualties,

    CAST(`date` AS DATE) AS collision_date,
    CAST(`time` AS TIMESTAMP) AS collision_time,

    TO_TIMESTAMP(
      CONCAT(
        CAST(CAST(`date` AS DATE) AS STRING),
        ' ',
        DATE_FORMAT(CAST(`time` AS TIMESTAMP), 'HH:mm:ss')
      )
    ) AS collision_timestamp,

    CAST(day_of_week AS INT) AS day_of_week,

    CASE
      WHEN CAST(day_of_week AS INT) = 1 THEN 'Sunday'
      WHEN CAST(day_of_week AS INT) = 2 THEN 'Monday'
      WHEN CAST(day_of_week AS INT) = 3 THEN 'Tuesday'
      WHEN CAST(day_of_week AS INT) = 4 THEN 'Wednesday'
      WHEN CAST(day_of_week AS INT) = 5 THEN 'Thursday'
      WHEN CAST(day_of_week AS INT) = 6 THEN 'Friday'
      WHEN CAST(day_of_week AS INT) = 7 THEN 'Saturday'
      ELSE 'Unknown'
    END AS day_name,

    MONTH(CAST(`date` AS DATE)) AS collision_month,
    HOUR(CAST(`time` AS TIMESTAMP)) AS collision_hour,

    CASE
      WHEN CAST(local_authority_district AS INT) = -1 THEN NULL
      ELSE CAST(local_authority_district AS INT)
    END AS local_authority_district,

    TRIM(CAST(local_authority_ons_district AS STRING)) AS local_authority_ons_district,
    TRIM(CAST(local_authority_highway AS STRING)) AS local_authority_highway,
    TRIM(CAST(local_authority_highway_current AS STRING)) AS local_authority_highway_current,

    COALESCE(
      NULLIF(TRIM(CAST(local_authority_ons_district AS STRING)), ''),
      NULLIF(TRIM(CAST(local_authority_highway_current AS STRING)), ''),
      CONCAT('POLICE_FORCE_', CAST(police_force AS STRING))
    ) AS location_area_code,

    CAST(road_type AS INT) AS road_type,

    CASE
      WHEN CAST(road_type AS INT) = 1 THEN 'Roundabout'
      WHEN CAST(road_type AS INT) = 2 THEN 'One way street'
      WHEN CAST(road_type AS INT) = 3 THEN 'Dual carriageway'
      WHEN CAST(road_type AS INT) = 6 THEN 'Single carriageway'
      WHEN CAST(road_type AS INT) = 7 THEN 'Slip road'
      WHEN CAST(road_type AS INT) = 9 THEN 'Unknown'
      WHEN CAST(road_type AS INT) = 12 THEN 'One way street / slip road'
      ELSE 'Other / Missing'
    END AS road_type_label,

    CAST(speed_limit AS INT) AS speed_limit,
    CAST(junction_detail AS INT) AS junction_detail,

    CAST(light_conditions AS INT) AS light_conditions,

    CASE
      WHEN CAST(light_conditions AS INT) = 1 THEN 'Daylight'
      WHEN CAST(light_conditions AS INT) = 4 THEN 'Darkness - lights lit'
      WHEN CAST(light_conditions AS INT) = 5 THEN 'Darkness - lights unlit'
      WHEN CAST(light_conditions AS INT) = 6 THEN 'Darkness - no lighting'
      WHEN CAST(light_conditions AS INT) = 7 THEN 'Darkness - lighting unknown'
      ELSE 'Other / Missing'
    END AS light_conditions_label,

    CAST(weather_conditions AS INT) AS weather_conditions,

    CASE
      WHEN CAST(weather_conditions AS INT) = 1 THEN 'Fine no high winds'
      WHEN CAST(weather_conditions AS INT) = 2 THEN 'Raining no high winds'
      WHEN CAST(weather_conditions AS INT) = 3 THEN 'Snowing no high winds'
      WHEN CAST(weather_conditions AS INT) = 4 THEN 'Fine high winds'
      WHEN CAST(weather_conditions AS INT) = 5 THEN 'Raining high winds'
      WHEN CAST(weather_conditions AS INT) = 6 THEN 'Snowing high winds'
      WHEN CAST(weather_conditions AS INT) = 7 THEN 'Fog or mist'
      WHEN CAST(weather_conditions AS INT) = 8 THEN 'Other'
      WHEN CAST(weather_conditions AS INT) = 9 THEN 'Unknown'
      ELSE 'Other / Missing'
    END AS weather_conditions_label,

    CAST(road_surface_conditions AS INT) AS road_surface_conditions,

    CASE
      WHEN CAST(road_surface_conditions AS INT) = 1 THEN 'Dry'
      WHEN CAST(road_surface_conditions AS INT) = 2 THEN 'Wet or damp'
      WHEN CAST(road_surface_conditions AS INT) = 3 THEN 'Snow'
      WHEN CAST(road_surface_conditions AS INT) = 4 THEN 'Frost or ice'
      WHEN CAST(road_surface_conditions AS INT) = 5 THEN 'Flood'
      ELSE 'Other / Missing'
    END AS road_surface_label,

    CAST(urban_or_rural_area AS INT) AS urban_or_rural_area,

    CASE
      WHEN CAST(urban_or_rural_area AS INT) = 1 THEN 'Urban'
      WHEN CAST(urban_or_rural_area AS INT) = 2 THEN 'Rural'
      WHEN CAST(urban_or_rural_area AS INT) = 3 THEN 'Unallocated'
      ELSE 'Unknown'
    END AS urban_or_rural_label,

    ingestion_timestamp,
    source_system,
    source_year,
    source_file_type

  FROM bronze_collisions
)

SELECT *
FROM cleaned
WHERE collision_index IS NOT NULL;

-- COMMAND ----------

-- Create Silver Vehicles

CREATE OR REPLACE TABLE silver_vehicles AS
WITH cleaned AS (
  SELECT
    TRIM(CAST(collision_index AS STRING)) AS collision_index,
    CAST(collision_year AS INT) AS collision_year,
    TRIM(CAST(collision_ref_no AS STRING)) AS collision_ref_no,

    CAST(vehicle_reference AS INT) AS vehicle_reference,
    CAST(vehicle_type AS INT) AS vehicle_type,

    CASE
      WHEN CAST(vehicle_type AS INT) = 1 THEN 'Pedal cycle'
      WHEN CAST(vehicle_type AS INT) IN (2, 3, 4, 5, 23, 97) THEN 'Motorcycle'
      WHEN CAST(vehicle_type AS INT) = 8 THEN 'Taxi / private hire'
      WHEN CAST(vehicle_type AS INT) = 9 THEN 'Car'
      WHEN CAST(vehicle_type AS INT) IN (10, 11) THEN 'Bus / coach'
      WHEN CAST(vehicle_type AS INT) IN (19, 20, 21, 98) THEN 'Goods vehicle'
      WHEN CAST(vehicle_type AS INT) = 17 THEN 'Agricultural vehicle'
      WHEN CAST(vehicle_type AS INT) = 22 THEN 'Mobility scooter'
      ELSE 'Other / Unknown'
    END AS vehicle_type_label,

    CASE
      WHEN CAST(vehicle_type AS INT) = 1 THEN 'Cycle'
      WHEN CAST(vehicle_type AS INT) IN (2, 3, 4, 5, 23, 97) THEN 'Motorcycle'
      WHEN CAST(vehicle_type AS INT) IN (8, 9) THEN 'Car / Taxi'
      WHEN CAST(vehicle_type AS INT) IN (10, 11) THEN 'Bus / Coach'
      WHEN CAST(vehicle_type AS INT) IN (19, 20, 21, 98) THEN 'Goods Vehicle'
      ELSE 'Other / Unknown'
    END AS vehicle_group,

    CAST(towing_and_articulation AS INT) AS towing_and_articulation,
    CAST(vehicle_manoeuvre AS INT) AS vehicle_manoeuvre,
    CAST(vehicle_direction_from AS INT) AS vehicle_direction_from,
    CAST(vehicle_direction_to AS INT) AS vehicle_direction_to,
    CAST(vehicle_location_restricted_lane AS INT) AS vehicle_location_restricted_lane,
    CAST(junction_location AS INT) AS junction_location,
    CAST(skidding_and_overturning AS INT) AS skidding_and_overturning,
    CAST(hit_object_in_carriageway AS INT) AS hit_object_in_carriageway,
    CAST(vehicle_leaving_carriageway AS INT) AS vehicle_leaving_carriageway,
    CAST(hit_object_off_carriageway AS INT) AS hit_object_off_carriageway,
    CAST(first_point_of_impact AS INT) AS first_point_of_impact,
    CAST(vehicle_left_hand_drive AS INT) AS vehicle_left_hand_drive,
    CAST(journey_purpose_of_driver AS INT) AS journey_purpose_of_driver,

    CAST(sex_of_driver AS INT) AS sex_of_driver,

    CASE
      WHEN CAST(sex_of_driver AS INT) = 1 THEN 'Male'
      WHEN CAST(sex_of_driver AS INT) = 2 THEN 'Female'
      WHEN CAST(sex_of_driver AS INT) = 3 THEN 'Not known'
      ELSE 'Unknown'
    END AS driver_gender,

    CAST(age_of_driver AS INT) AS age_of_driver,
    CAST(age_band_of_driver AS INT) AS age_band_of_driver,
    CAST(engine_capacity_cc AS INT) AS engine_capacity_cc,
    CAST(propulsion_code AS INT) AS propulsion_code,
    CAST(age_of_vehicle AS INT) AS age_of_vehicle,
    CAST(generic_make_model AS STRING) AS generic_make_model,
    CAST(driver_imd_decile AS INT) AS driver_imd_decile,

    ingestion_timestamp,
    source_system,
    source_year,
    source_file_type

  FROM bronze_vehicles
)

SELECT *
FROM cleaned
WHERE collision_index IS NOT NULL
  AND vehicle_reference IS NOT NULL;

-- COMMAND ----------

-- Create Silver Casualities

CREATE OR REPLACE TABLE silver_casualties AS
WITH cleaned AS (
  SELECT
    TRIM(CAST(collision_index AS STRING)) AS collision_index,
    CAST(collision_year AS INT) AS collision_year,
    TRIM(CAST(collision_ref_no AS STRING)) AS collision_ref_no,

    CAST(vehicle_reference AS INT) AS vehicle_reference,
    CAST(casualty_reference AS INT) AS casualty_reference,

    CAST(casualty_class AS INT) AS casualty_class,

    CASE
      WHEN CAST(casualty_class AS INT) = 1 THEN 'Driver / Rider'
      WHEN CAST(casualty_class AS INT) = 2 THEN 'Passenger'
      WHEN CAST(casualty_class AS INT) = 3 THEN 'Pedestrian'
      ELSE 'Unknown'
    END AS casualty_type,

    CAST(sex_of_casualty AS INT) AS sex_of_casualty,

    CASE
      WHEN CAST(sex_of_casualty AS INT) = 1 THEN 'Male'
      WHEN CAST(sex_of_casualty AS INT) = 2 THEN 'Female'
      WHEN CAST(sex_of_casualty AS INT) = 9 THEN 'Unknown'
      ELSE 'Unknown'
    END AS casualty_gender,

    CAST(age_of_casualty AS INT) AS age_of_casualty,
    CAST(age_band_of_casualty AS INT) AS age_band_of_casualty,

    CAST(casualty_severity AS INT) AS casualty_severity,

    CASE
      WHEN CAST(casualty_severity AS INT) = 1 THEN 'Fatal'
      WHEN CAST(casualty_severity AS INT) = 2 THEN 'Serious'
      WHEN CAST(casualty_severity AS INT) = 3 THEN 'Slight'
      ELSE 'Unknown'
    END AS casualty_severity_label,

    CAST(pedestrian_location AS INT) AS pedestrian_location,
    CAST(pedestrian_movement AS INT) AS pedestrian_movement,
    CAST(car_passenger AS INT) AS car_passenger,
    CAST(bus_or_coach_passenger AS INT) AS bus_or_coach_passenger,
    CAST(pedestrian_road_maintenance_worker AS INT) AS pedestrian_road_maintenance_worker,
    CAST(casualty_type AS INT) AS casualty_type_code,
    CAST(casualty_imd_decile AS INT) AS casualty_imd_decile,

    ingestion_timestamp,
    source_system,
    source_year,
    source_file_type

  FROM bronze_casualties
)

SELECT *
FROM cleaned
WHERE collision_index IS NOT NULL
  AND vehicle_reference IS NOT NULL
  AND casualty_reference IS NOT NULL;

-- COMMAND ----------

-- Check count of collisions

SELECT severity_label, COUNT(*) AS collision_count
FROM silver_collisions
GROUP BY severity_label
ORDER BY collision_count DESC;

-- COMMAND ----------

-- Validate row count

SELECT 'bronze_collisions' AS table_name, COUNT(*) AS row_count FROM bronze_collisions
UNION ALL
SELECT 'silver_collisions' AS table_name, COUNT(*) AS row_count FROM silver_collisions
UNION ALL
SELECT 'bronze_vehicles' AS table_name, COUNT(*) AS row_count FROM bronze_vehicles
UNION ALL
SELECT 'silver_vehicles' AS table_name, COUNT(*) AS row_count FROM silver_vehicles
UNION ALL
SELECT 'bronze_casualties' AS table_name, COUNT(*) AS row_count FROM bronze_casualties
UNION ALL
SELECT 'silver_casualties' AS table_name, COUNT(*) AS row_count FROM silver_casualties;
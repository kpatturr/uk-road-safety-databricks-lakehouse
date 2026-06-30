# Data Model

## Data Flow

``` text
Raw CSV Files
   ↓
Raw Databricks Tables
   ↓
Bronze Delta Tables
   ↓
Silver Cleaned Tables
   ↓
Gold Analytics Tables
   ↓
Databricks Dashboard
```

## Source Tables

- raw_collisions_2024
- raw_vehicles_2024
- raw_casualties_2024

## Bronze Layer

Bronze tables preserve the uploaded source data and add ingestion metadata.

- bronze_collisions
- bronze_vehicles
- bronze_casualties

Metadata columns:
- ingestion_timestamp
- source_system
- source_year
- source_file_type

## Silver Layer

Silver tables contain cleaned and analysis-ready data.

| Table | Grain | Key Columns |
|---|---|---|
| silver_collisions | One row per collision | collision_index, collision_date, severity_label, number_of_vehicles, number_of_casualties, location_area_code |
| silver_vehicles | One row per vehicle involved in a collision | collision_index, vehicle_reference, vehicle_type_label, vehicle_group, driver_gender, age_of_driver |
| silver_casualties | One row per casualty | collision_index, vehicle_reference, casualty_reference, casualty_type, casualty_gender, casualty_severity_label |

## Relationships

| From Table | To Table | Join Key | Relationship |
|---|---|---|---|
| silver_collisions | silver_vehicles | collision_index | One collision to many vehicles |
| silver_collisions | silver_casualties | collision_index | One collision to many casualties |
| silver_vehicles | silver_casualties | collision_index + vehicle_reference | One vehicle to many casualties |

## Gold Layer

Gold tables are dashboard-ready analytical tables.

| Gold Table | Purpose |
|---|---|
| gold_kpi_summary | Overall collision, casualty and vehicle KPIs |
| gold_monthly_collision_trend | Monthly collision trend by severity |
| gold_time_patterns | Collision patterns by day and hour |
| gold_vehicle_risk | Vehicle group and severity analysis |
| gold_casualty_analysis | Casualty type, gender and severity analysis |
| gold_location_risk | Location-level collision and casualty analysis |
| gold_data_quality_results | Data quality validation results |

## Dashboard Model

The dashboard reads from Gold tables only.

``` text
Gold Tables
   ↓
Dashboard SQL Datasets
   ↓
KPI Cards, Charts and Tables
```

## Design Notes

- `collision_index` is the primary join key.
- The dashboard does not query Raw, Bronze or Silver tables directly.
- Gold tables reduce repeated logic inside dashboard queries.
- `local_authority_district` was not used for reporting because it contained `-1` values.
- `location_area_code` was created using available ONS/highway local authority fields.

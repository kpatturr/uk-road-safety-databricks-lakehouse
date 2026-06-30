# UK Road Safety Analytics Lakehouse with Databricks SQL and Delta Lake

## Project Overview

This project builds an end-to-end analytics Lakehouse on Databricks using official UK Department for Transport road safety data.

The project ingests 2024 road safety CSV files for collisions, vehicles and casualties, transforms them through Bronze, Silver and Gold layers, applies data quality checks, and builds a Databricks dashboard for road safety analysis.

The goal of this project is to demonstrate a practical data engineering workflow using Databricks SQL, Delta Lake, Lakehouse architecture, analytical modelling and dashboarding.

---

## Dashboard Preview

![UK Road Safety Dashboard](dashboards/1.png)
![UK Road Safety Dashboard](dashboards/2.png)
![UK Road Safety Dashboard](dashboards/3.png)
![UK Road Safety Dashboard](dashboards/4.png)



---

## Dataset

Source: UK Department for Transport Road Safety Open Data.

Files used:

- Road Safety Data - Collisions - 2024
- Road Safety Data - Vehicles - 2024
- Road Safety Data - Casualties - 2024

The full raw files are not included in this repository. They should be downloaded directly from the official GOV.UK road safety open data page.

Small sample files are included in the `sample_data/` folder for reference.

---

## Architecture

```text
Official GOV.UK CSV Files
        ↓
Raw Databricks Tables
        ↓
Bronze Delta Tables
        ↓
Silver Cleaned Tables
        ↓
Gold Analytics Tables
        ↓
Databricks SQL Dashboard
```

---

## Lakehouse Layers

### Raw Layer

The Raw layer contains the uploaded CSV files as Databricks tables.

| Table | Description |
|---|---|
| `raw_collisions_2024` | Uploaded 2024 collision records |
| `raw_vehicles_2024` | Uploaded 2024 vehicle records |
| `raw_casualties_2024` | Uploaded 2024 casualty records |

---

### Bronze Layer

The Bronze layer stores controlled copies of the raw data with ingestion metadata.

| Table | Description |
|---|---|
| `bronze_collisions` | Raw collision data with ingestion metadata |
| `bronze_vehicles` | Raw vehicle data with ingestion metadata |
| `bronze_casualties` | Raw casualty data with ingestion metadata |

Metadata columns added to Bronze tables:

| Column | Description |
|---|---|
| `ingestion_timestamp` | Timestamp when the data was ingested |
| `source_system` | Source of the dataset |
| `source_year` | Year of the source dataset |
| `source_file_type` | File category such as collisions, vehicles or casualties |

---

### Silver Layer

The Silver layer contains cleaned, standardised and analysis-ready tables.

| Table | Grain | Description |
|---|---|---|
| `silver_collisions` | One row per collision | Cleaned collision-level data |
| `silver_vehicles` | One row per vehicle involved in a collision | Cleaned vehicle-level data |
| `silver_casualties` | One row per casualty | Cleaned casualty-level data |

Key Silver layer transformations:

- Standardised collision identifiers
- Cast date, timestamp and numeric fields
- Created collision severity labels
- Created vehicle type and vehicle group labels
- Created casualty type and casualty severity labels
- Created time-based fields such as month, day and hour
- Created location reporting fields using local authority ONS/highway fields
- Removed records with missing key identifiers

---

### Gold Layer

The Gold layer contains dashboard-ready analytical tables.

| Table | Purpose |
|---|---|
| `gold_kpi_summary` | Overall collision, casualty and vehicle KPIs |
| `gold_monthly_collision_trend` | Monthly collision trends by severity |
| `gold_time_patterns` | Collision patterns by day and hour |
| `gold_vehicle_risk` | Vehicle group and severity analysis |
| `gold_casualty_analysis` | Casualty type, gender and severity analysis |
| `gold_location_risk` | Location-level collision and casualty analysis |
| `gold_data_quality_results` | Data quality validation results |

The Databricks dashboard reads only from the Gold layer.

---

## Data Model

The main join key across the project is `collision_index`.

| From Table | To Table | Join Key | Relationship |
|---|---|---|---|
| `silver_collisions` | `silver_vehicles` | `collision_index` | One collision to many vehicles |
| `silver_collisions` | `silver_casualties` | `collision_index` | One collision to many casualties |
| `silver_vehicles` | `silver_casualties` | `collision_index` + `vehicle_reference` | One vehicle to many casualties |

For more detail, see:

[Data Model](docs/data_model.md)

---

## Dashboard

The Databricks dashboard includes:

| Dashboard Section | Description |
|---|---|
| Total Collisions | Overall number of collisions in 2024 |
| Total Casualties | Total number of casualties recorded |
| Vehicles Involved | Total vehicles involved in collisions |
| Fatal Collisions | Count of fatal collisions |
| Serious Collisions | Count of serious collisions |
| Average Casualties per Collision | Average casualty count per collision |
| Monthly Collision Trend | Collision trend by month and severity |
| Collision Severity Distribution | Split of fatal, serious and slight collisions |
| Collisions by Hour | Time-of-day collision pattern |
| Collisions by Day of Week | Weekly collision pattern |
| Vehicle Group Risk | Collision severity by vehicle group |
| Casualties by Type and Severity | Casualty profile analysis |
| Top Local Authorities | Location areas with highest collision counts |
| Data Quality Results | Summary of validation checks |

---

## Data Quality Checks

The project includes data quality checks for:

| Check | Purpose |
|---|---|
| Duplicate collision IDs | Ensures collision records are unique |
| Missing collision dates | Checks date completeness |
| Missing latitude or longitude | Checks geospatial completeness |
| Invalid casualty counts | Ensures casualty counts are valid |
| Invalid vehicle counts | Ensures vehicle counts are valid |
| Vehicle records without matching collision records | Checks referential integrity |
| Casualty records without matching collision records | Checks referential integrity |
| Invalid casualty age values | Checks age values are within a realistic range |

---

## Repository Structure

```text
uk-road-safety-databricks-lakehouse/
│
├── README.md
│
├── sql/
│   ├── 00_setup.sql
│   ├── 01_create_bronze_tables.sql
│   ├── 02_create_silver_tables.sql
│   ├── 03_create_gold_tables.sql
│   ├── 04_data_quality_checks.sql
│   └── 05_dashboard_queries.sql
│
├── dashboards/
│   ├── uk_road_safety_dashboard.pdf
│   └── dashboard_screenshot.png
│
├── docs/
│   ├── architecture_diagram.png
│   ├── data_model.md
│   └── project_summary.md
│
└── sample_data/
    ├── sample_collisions_2024.csv
    ├── sample_vehicles_2024.csv
    └── sample_casualties_2024.csv
```

---

## Documentation

- [Project Summary](docs/project_summary.md)
- [Data Model](docs/data_model.md)

---

## Skills Demonstrated

- Databricks SQL
- Delta Lake
- Lakehouse architecture
- Bronze, Silver and Gold data modelling
- SQL-based data transformation
- Data cleaning and standardisation
- Data quality checks
- Multi-table joins
- Dashboard development
- Public sector open data analysis
- GitHub project documentation

---

## Future Improvements

Potential future improvements include:

- Add multiple years of road safety data
- Add lookup tables to convert local authority codes into readable names
- Add dashboard filters for severity, vehicle group and location
- Add geospatial visualisations using latitude and longitude
- Automate the pipeline using Databricks Workflows
- Add Databricks Git folder integration
- Add unit-test style data quality checks
- Extend the project with predictive or anomaly analysis

---

## CV Summary

Built an end-to-end UK Road Safety Analytics Lakehouse on Databricks using SQL and Delta Lake, transforming official Department for Transport collision, vehicle and casualty datasets through Bronze, Silver and Gold analytical layers.

Developed cleaned and standardised Silver tables, created dashboard-ready Gold tables, implemented data quality checks, and designed a Databricks SQL dashboard to analyse collision severity, casualty profiles, vehicle risk, time-based patterns and location-level road safety trends.

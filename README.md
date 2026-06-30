# UK Road Safety Analytics Lakehouse with Databricks SQL and Delta Lake

## Project Overview

This project builds an end-to-end analytics lakehouse on Databricks using official UK Department for Transport road safety data.

The project ingests 2024 road safety CSV files for collisions, vehicles and casualties, then transforms them through Bronze, Silver and Gold layers before building a Databricks dashboard for road safety analysis.

## Dataset

Source: UK Department for Transport Road Safety Open Data.

Files used:

- Road Safety Data - Collisions - 2024
- Road Safety Data - Vehicles - 2024
- Road Safety Data - Casualties - 2024

The full raw files are not included in this repository. They should be downloaded directly from the official GOV.UK road safety open data page.

## Architecture

```text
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
Databricks SQL Dashboard
```

# Lakehouse Layers

## Raw Layer

The raw layer contains uploaded CSV files as Databricks tables:

``` text
raw_collisions_2024
raw_vehicles_2024
raw_casualties_2024
Bronze Layer
```

## The Bronze layer stores raw data with ingestion metadata:

``` text
bronze_collisions
bronze_vehicles
bronze_casualties
Silver Layer
```

## The Silver layer standardises data types, cleans fields, creates labels, and prepares analysis-ready tables:

``` text
silver_collisions
silver_vehicles
silver_casualties
Gold Layer
```

## The Gold layer contains dashboard-ready analytical tables:

``` text
gold_kpi_summary
gold_monthly_collision_trend
gold_time_patterns
gold_vehicle_risk
gold_casualty_analysis
gold_location_risk
gold_data_quality_results
Dashboard
```

## The Databricks dashboard includes:

``` text
Total collisions
Total casualties
Vehicles involved
Fatal and serious collisions
Monthly collision trend by severity
Collision severity distribution
Collisions by hour and day of week
Vehicle group risk
Casualties by type and severity
Top local authorities by collision count
Data quality check results
Data Quality Checks
```

## The project includes checks for:

``` text
Duplicate collision IDs
Missing collision dates
Missing latitude or longitude
Invalid casualty counts
Invalid vehicle counts
Vehicle records without matching collision records
Casualty records without matching collision records
Skills Demonstrated
Databricks SQL
Delta Lake
Lakehouse architecture
Bronze / Silver / Gold data modelling
Data cleaning
SQL transformations
Data quality checks
Dashboarding
Multi-table analytical modelling
```

## Repository Structure

``` text
uk-road-safety-databricks-lakehouse/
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
│   ├── uk_road_safety_dashboard.lvdash.json
│   └── dashboard_screenshot.png
│
├── docs/
│   ├── architecture_diagram.png
│   ├── data_model.md
│   └── project_summary.md
│
└── sample_data/
    └── sample_collisions_2024.csv
```

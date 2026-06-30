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

# Project Summary

## Project Title

**UK Road Safety Analytics Lakehouse using Databricks SQL and Delta Lake**

---

## Project Overview

This project builds an end-to-end analytics Lakehouse on Databricks using official UK Department for Transport road safety open data.

The project uses 2024 road safety datasets covering collisions, vehicles and casualties. The raw CSV files are ingested into Databricks, transformed through Bronze, Silver and Gold layers, validated using data quality checks, and finally used to build an interactive Databricks dashboard.

The main objective is to demonstrate a realistic data engineering workflow using a Lakehouse architecture, SQL transformations, Delta tables, analytical modelling and dashboard reporting.

---

## Dataset

The project uses official UK Department for Transport Road Safety Open Data for 2024.

Files used:

- Road Safety Data - Collisions - 2024
- Road Safety Data - Vehicles - 2024
- Road Safety Data - Casualties - 2024

The full raw datasets are not included in this repository. They should be downloaded directly from the official GOV.UK road safety open data source.

Small sample files are included in the `sample_data/` folder for reference.

---

## Project Architecture

The project follows a Bronze, Silver and Gold Lakehouse architecture.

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

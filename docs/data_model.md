# Data Model

## Project Layers

This project follows a Bronze, Silver and Gold Lakehouse architecture in Databricks.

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
Databricks Dashboard
# Sakila Data Warehouse

## Overview

An end-to-end data warehouse project based on the Sakila movie rental database, developed to support business intelligence, analytical reporting, and data-driven decision-making.

## Technologies

- Python 3.12.10
- MySQL
- Pandas
- SQLAlchemy
- Great Expectations
- Matplotlib
- Jupyter Notebook

## Dimensional Model

The warehouse uses a Galaxy Schema consisting of three fact tables and five conformed dimensions.

### Fact Tables

- `FACT_rental_lifecycle` — Accumulating Snapshot
- `FACT_payment` — Transactional
- `FACT_inventory` — Periodic Snapshot

### Dimension Tables

- `dim_date`
- `dim_film`
- `dim_customer`
- `dim_store`
- `dim_staff`

## ETL Pipeline

1. Extract data from the Sakila OLTP database.
2. Perform pre-ETL data quality validation.
3. Clean and transform the extracted data.
4. Construct dimension and fact tables.
5. Load data into the MySQL data warehouse.
6. Perform post-ETL data quality validation.
7. Support analytical reporting and visualization.

## Project Structure

- `etl.ipynb`: Main ETL implementation.
- `warehouse_schema.sql`: Warehouse database structure and initialization.
- `requirements.txt`: Python dependencies.
- `test_connection.py`: MySQL connection testing.
- `.env.example`: Database configuration template.
- `.gitignore`: Excludes credentials and local environment files.

## Installation and Usage

1. Install Python 3.12 and MySQL.
2. Install the Sakila sample database.
3. Install the dependencies using `pip install -r requirements.txt`.
4. Copy `.env.example` to `.env` and configure your MySQL credentials.
5. Execute `warehouse_schema.sql` in MySQL Workbench to initialize a fresh warehouse.
6. Run `test_connection.py` to verify connectivity.
7. Open `etl.ipynb` and execute the cells sequentially.

The notebook is designed for an initial warehouse load. Running the full pipeline against an already populated warehouse requires reinitialization of the target database.

## Data Quality and Limitations

Data quality is evaluated using Great Expectations and custom Pandas checks, including completeness, uniqueness, referential integrity, revenue reconciliation, and inventory consistency.

Late fees are estimated because the source database does not explicitly distinguish between fee types. Historical inventory snapshots assume that physical inventory remained unchanged during the analyzed period.

## Business Objectives

The dimensional model supports 20 business questions covering rental activity, financial performance, customer behavior, staff and store performance, geographical trends, and inventory management.

## Author

Yana Shrim

Computer Science — An-Najah National University

Academic Data Warehouse Project

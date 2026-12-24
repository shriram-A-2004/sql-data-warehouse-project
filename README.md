# SQL Data Warehouse Project

## Overview

This project demonstrates the design and implementation of a SQL-based Data Warehouse using **Microsoft SQL Server**. The objective is to integrate raw data from CRM (Customer Relationship Management) and ERP (Enterprise Resource Planning) source systems, perform data cleansing and transformation, and build a structured data warehouse for analytical and reporting purposes.

The project follows the **Medallion Architecture (Bronze, Silver, and Gold layers)** and implements a Star Schema data model to support business intelligence and analytical workloads.

## Project Objectives

- Design and build a modern SQL Data Warehouse.
- Integrate data from multiple CRM and ERP source systems.
- Implement ETL processes using SQL Server.
- Perform data cleansing, standardization, and transformation.
- Develop fact and dimension tables.
- Implement a Star Schema for analytical queries.
- Prepare business-ready data for reporting and future machine learning applications.

## Data Warehouse Architecture

The project follows a three-layer architecture:

### 1. Bronze Layer – Raw Data

- Stores raw data directly from source CSV files.
- Data is loaded into SQL Server using `BULK INSERT`.
- Implements full-load processing.
- Uses a truncate-and-insert approach.
- No data transformations are performed at this stage.

### 2. Silver Layer – Cleaned and Transformed Data

- Performs data cleansing and standardization.
- Handles duplicate records.
- Standardizes customer information and product details.
- Handles invalid values and inconsistent data formats.
- Transforms date, sales, price, and quantity fields.
- Integrates and enriches CRM and ERP data.

### 3. Gold Layer – Business-Ready Data

- Creates analytical views.
- Integrates data from multiple source tables.
- Implements business logic and aggregations.
- Uses a Star Schema data model.
- Provides fact and dimension tables for reporting and analysis.

## Data Sources

The project integrates two source systems:

**CRM (Customer Relationship Management)**

| Source File | Description |
|---|---|
| cust_info.csv | Customer information |
| prd_info.csv | Product information |
| sales_details.csv | Sales and transaction details |

**ERP (Enterprise Resource Planning)**

| Source File | Description |
|---|---|
| CUST_AZ12.csv | Additional customer information |
| LOC_A101.csv | Customer location information |
| PX_CAT_G1V2.csv | Product category information |

## Data Model – Star Schema

The Gold layer consists of one fact table and two dimension tables.

### Fact Table

**fact_sales**

Contains transactional sales information.

- Order Number
- Product Key (Foreign Key)
- Customer Key (Foreign Key)
- Order Date
- Shipping Date
- Due Date
- Sales Amount
- Quantity
- Price

### Dimension Tables

**dim_customers**

Contains customer-related information.

- Customer Key (Surrogate Key)
- Customer ID
- Customer Number
- First Name
- Last Name
- Country
- Marital Status
- Gender
- Birthdate

**dim_products**

Contains product-related information.

- Product Key (Surrogate Key)
- Product ID
- Product Number
- Product Name
- Category ID
- Category
- Subcategory
- Maintenance
- Cost
- Product Line
- Start Date

## ETL Workflow

The data warehouse follows this workflow:

1. Extract raw CRM and ERP data from CSV files.
2. Load the source data into the Bronze layer.
3. Transfer and transform data into the Silver layer.
4. Perform data quality checks and standardization.
5. Integrate CRM and ERP datasets.
6. Create Gold-layer fact and dimension views.
7. Implement the Star Schema for analytical purposes.

## SQL Concepts and Techniques

The project uses the following SQL concepts:

- DDL (Data Definition Language)
- DML (Data Manipulation Language)
- Stored Procedures
- Views
- Joins and Data Integration
- Common Table Expressions (CTEs)
- Window Functions (`ROW_NUMBER()`)
- Aggregate Functions
- CASE Statements
- Data Cleaning and Transformation
- Surrogate Key Generation
- BULK INSERT
- TRUNCATE and INSERT operations

## Technologies Used

- Microsoft SQL Server
- SQL (T-SQL)
- SQL Server Management Studio (SSMS)
- CSV Files
- Draw.io (Architecture and Data Modelling)

## Project Structure

```text
sql-data-warehouse-project/
│
├── datasets/
│   ├── source_crm/
│   │   ├── cust_info.csv
│   │   ├── prd_info.csv
│   │   └── sales_details.csv
│   │
│   └── source_erp/
│       ├── CUST_AZ12.csv
│       ├── LOC_A101.csv
│       └── PX_CAT_G1V2.csv
│
├── scripts/
│   ├── bronze/
│   ├── silver/
│   └── gold/
│
├── docs/
│   └── diagrams/
│
└── README.md
```

## Future Improvements

- Build interactive dashboards using Power BI or Tableau.
- Perform advanced business analysis using SQL.
- Integrate Python for exploratory data analysis.
- Develop predictive analytics and machine learning applications.

## Learning Outcomes

Through this project, I gained practical experience in:

- Designing a SQL Data Warehouse.
- Understanding Medallion Architecture.
- Implementing ETL workflows.
- Integrating CRM and ERP datasets.
- Performing data cleansing and transformation.
- Creating fact and dimension tables.
- Designing Star Schema data models.
- Writing advanced SQL queries using T-SQL.

---

**If you find this project useful, feel free to explore the repository!**

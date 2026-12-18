# Data Warehouse and Analytics Project

An end-to-end Data Warehouse solution built using **Microsoft SQL Server**, implementing the **Medallion Architecture (Bronze, Silver, and Gold)** to integrate, clean, transform, and model data from CRM and ERP systems into an analytics-ready data warehouse.

---

## 📌 Project Overview

This project focuses on building a modern Data Warehouse that consolidates sales-related information from two different source systems: **CRM (Customer Relationship Management)** and **ERP (Enterprise Resource Planning)**.

The solution follows the Medallion Architecture, where data passes through three layers:

- **Bronze Layer:** Stores raw data from source systems without applying transformations.
- **Silver Layer:** Cleans, standardizes, and transforms raw data to ensure consistency and quality.
- **Gold Layer:** Organizes business-ready data into a Star Schema consisting of fact and dimension views for analytical reporting.

The primary objective is to create a centralized and reliable data repository that enables efficient querying, business analysis, and data-driven decision-making.

### Key Highlights

- Designed a modern Data Warehouse using Microsoft SQL Server.
- Integrated data from multiple CRM and ERP source systems.
- Implemented ETL processes using SQL.
- Applied data cleansing, standardization, and transformation techniques.
- Implemented data quality checks to identify inconsistencies and duplicates.
- Developed a Star Schema with fact and dimension views.
- Created a Gold Layer Data Catalog documenting business entities and attributes.

---

## 🎯 Project Requirements

### 1. Building the Data Warehouse (Data Engineering)

**Objective:**

Develop a modern Data Warehouse using SQL Server to consolidate sales-related data from CRM and ERP systems, providing a structured foundation for analytical reporting.

**Specifications:**

| Requirement | Description |
|---|---|
| Data Sources | Import data from two source systems (CRM and ERP), provided as CSV files. |
| Data Quality | Identify and resolve missing values, duplicates, inconsistent formats, and other data quality issues. |
| Data Integration | Combine CRM and ERP data into a unified and business-friendly data model. |
| Data Architecture | Implement the Medallion Architecture (Bronze, Silver, and Gold). |
| Data Modeling | Develop fact and dimension views using a Star Schema. |
| Data Scope | Focus on the latest available dataset; historical data tracking is not required. |
| Documentation | Maintain clear documentation of the data architecture, data catalog, and transformation logic. |

### 2. BI: Analytics and Reporting

**Objective:**

Enable business stakeholders to explore sales-related data and generate meaningful insights through SQL-based analytical queries.

**Key Areas of Analysis:**

- **Customer Analysis:** Understand customer demographics, geographical distribution, and purchasing behavior.
- **Product Analysis:** Evaluate product performance across categories and subcategories.
- **Sales Analysis:** Analyze sales performance, revenue, quantities sold, and order trends.

---

## 🏗️ Data Architecture

This project follows the **Medallion Architecture**, organizing data into three progressive layers: Bronze, Silver, and Gold.

### Architecture Diagram

The following diagram illustrates the end-to-end data flow across the Bronze, Silver, and Gold layers.

![Data Warehouse Architecture](docs/data_architecture.png)

### Layer Description

| Layer | Description |
|---|---|
| 🥉 Bronze Layer | Stores raw data from CRM and ERP source files with minimal modifications. Acts as the initial landing layer. |
| 🥈 Silver Layer | Performs data cleansing, standardization, handling of missing values, removal of duplicates, and integration of related datasets. |
| 🥇 Gold Layer | Contains business-ready data organized into fact and dimension views, following a Star Schema for analytical workloads. |

### Gold Layer – Star Schema

The Gold Layer consists of the following views:

| View | Type | Description |
|---|---|---|
| `gold.dim_customers` | Dimension | Stores integrated customer demographic and geographical information. |
| `gold.dim_products` | Dimension | Stores product details, categories, and product attributes. |
| `gold.fact_sales` | Fact | Stores sales transactions and measurable business metrics. |

The fact view connects to the customer and product dimensions through surrogate keys, enabling efficient analytical queries.

---

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| Microsoft SQL Server | Database and Data Warehouse implementation |
| SQL / T-SQL | Data extraction, transformation, cleansing, and querying |
| SQL Server Management Studio (SSMS) | Database management and SQL development |
| Draw.io | Data architecture and modeling diagrams |
| Git & GitHub | Version control and project documentation |

---

## 📂 Repository Structure

```text
SQL-Data-Warehouse-Project/
│
├── datasets/
│   ├── source_crm/
│   └── source_erp/
│
├── docs/
│   ├── data_architecture.drawio
│   ├── data_catalog.md
│   └── requirements.md
│
├── scripts/
│   ├── bronze/
│   │   └── ... SQL scripts for raw data ingestion
│   │
│   ├── silver/
│   │   └── ... SQL scripts for data cleansing and transformation
│   │
│   └── gold/
│       ├── gold_ddl.sql
│       └── gold_quality_checks.sql
│
├── tests/
│   └── ... Data quality validation scripts
│
├── LICENSE
└── README.md
```

**Note:** The structure above represents the intended organization of the project. Keep folder and file names synchronized with the actual repository.

---

## 🚀 Project Execution Workflow

The project follows this execution sequence:

1. **Database Setup:** Create the SQL Server database and required schemas.
2. **Bronze Layer:** Load raw CRM and ERP CSV files into the Bronze layer.
3. **Silver Layer:** Clean, standardize, and integrate the raw datasets.
4. **Gold Layer:** Create customer and product dimensions and the sales fact view.
5. **Quality Validation:** Execute validation queries to verify data consistency, uniqueness, and referential integrity.
6. **Documentation:** Maintain data catalogs and document the warehouse architecture.

---

## 📜 License

This project is subject to the license specified in the [LICENSE](LICENSE) file.

Please refer to that file for permissions, conditions, and limitations regarding the use, modification, and distribution of this project.

---

## 👩‍💻 About Me

Hi! I'm **Riya Avasthi**, a Computer Engineering graduate with an interest in Data Engineering, SQL, and building data-driven solutions.

I enjoy working with data, solving practical problems, and developing systems that transform raw information into meaningful insights.

I'm continuously learning and building practical projects to strengthen my understanding of data engineering concepts and real-world industry workflows.

**Let's Connect:**

- GitHub: [Riya-Avasthi](https://github.com/Riya-Avasthi)
- LinkedIn: [Connect with me on LinkedIn](https://www.linkedin.com/in/riya-avasthi/)

---

⭐ If you find this project useful, feel free to explore the repository and share your feedback!

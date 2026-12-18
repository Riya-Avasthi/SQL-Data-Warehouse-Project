# Data Warehouse and Analytics Project

An end-to-end Data Warehouse solution built using **Microsoft SQL Server, T-SQL, and Python**, implementing the **Medallion Architecture (Bronze, Silver, and Gold)** to integrate, clean, transform, and model data from CRM and ERP systems into an analytics-ready data warehouse.

---

## 📌 Project Overview

This project focuses on building a modern Data Warehouse that consolidates sales-related information from two different source systems: **CRM (Customer Relationship Management)** and **ERP (Enterprise Resource Planning)**.

The solution follows the Medallion Architecture, where data passes through three layers:

- **Bronze Layer:** Stores raw data from source systems with minimal modifications.
- **Silver Layer:** Cleans, standardizes, and transforms raw data to ensure consistency and quality.
- **Gold Layer:** Organizes business-ready data into a Star Schema consisting of fact and dimension views for analytical reporting.

The project also includes a **Python-based pipeline** to orchestrate SQL scripts and stored procedures, automate layer loading, execute quality checks, and log pipeline execution.

The primary objective is to create a centralized and reliable data repository that enables efficient querying, business analysis, and data-driven decision-making.

### Key Highlights

- Designed a modern Data Warehouse using Microsoft SQL Server.
- Integrated data from multiple CRM and ERP source systems.
- Implemented ETL processes using SQL and stored procedures.
- Applied data cleansing, standardization, and transformation techniques.
- Implemented data quality checks to identify inconsistencies and duplicates.
- Developed a Star Schema with fact and dimension views.
- Built a Python-based pipeline to automate data warehouse execution.
- Implemented logging and error handling for pipeline execution.
- Created a Gold Layer Data Catalog documenting business entities and attributes.

---

## 🎯 Project Requirements

### 1. Building the Data Warehouse (Data Engineering)

**Objective:**

Develop a modern Data Warehouse using SQL Server to consolidate sales-related data from CRM and ERP systems, providing a structured foundation for analytical reporting.

**Specifications:**

| Requirement       | Description                                                                                           |
| ----------------- | ----------------------------------------------------------------------------------------------------- |
| Data Sources      | Import data from two source systems (CRM and ERP), provided as CSV files.                             |
| Data Quality      | Identify and resolve missing values, duplicates, inconsistent formats, and other data quality issues. |
| Data Integration  | Combine CRM and ERP data into a unified and business-friendly data model.                             |
| Data Architecture | Implement the Medallion Architecture (Bronze, Silver, and Gold).                                      |
| Data Modeling     | Develop fact and dimension views using a Star Schema.                                                 |
| Data Scope        | Focus on the latest available dataset; historical data tracking is not required.                      |
| Orchestration     | Automate SQL script execution and stored procedure calls using Python.                                |
| Documentation     | Maintain clear documentation of the data architecture, data catalog, and transformation logic.        |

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


The following diagram illustrates the end-to-end data flow across the Bronze, Silver, and Gold layers.

![Data Warehouse Architecture]\(Docs\Data Architechture Diagram.png.png)

### Layer Description

| Layer           | Description                                                                                                                       |
| --------------- | --------------------------------------------------------------------------------------------------------------------------------- |
| 🥉 Bronze Layer | Stores raw data from CRM and ERP source files with minimal modifications. Acts as the initial landing layer.                      |
| 🥈 Silver Layer | Performs data cleansing, standardization, handling of missing values, removal of duplicates, and integration of related datasets. |
| 🥇 Gold Layer   | Contains business-ready data organized into fact and dimension views, following a Star Schema for analytical workloads.           |

### Gold Layer – Star Schema

The Gold Layer consists of the following views:

| View                 | Type      | Description                                                          |
| -------------------- | --------- | -------------------------------------------------------------------- |
| `gold.dim_customers` | Dimension | Stores integrated customer demographic and geographical information. |
| `gold.dim_products`  | Dimension | Stores product details, categories, and product attributes.          |
| `gold.fact_sales`    | Fact      | Stores sales transactions and measurable business metrics.           |

The fact view connects to the customer and product dimensions through surrogate keys, enabling efficient analytical queries.

---

## 🛠️ Technologies Used

| Technology                          | Purpose                                                  |
| ----------------------------------- | -------------------------------------------------------- |
| Microsoft SQL Server                | Database and Data Warehouse implementation               |
| SQL / T-SQL                         | Data extraction, transformation, cleansing, and querying |
| Python                              | Pipeline orchestration and automation                    |
| PyODBC                              | Python-to-SQL Server connectivity                        |
| Python-dotenv                       | Environment-based database configuration                 |
| SQL Server Management Studio (SSMS) | Database management and SQL development                  |
| Draw\.io                            | Data architecture and modeling diagrams                  |
| Git & GitHub                        | Version control and project documentation                |

---

## 📂 Repository Structure

The repository is organized into the following structure:

```text
SQL-Data-Warehouse-Project/
│
├── Datasets/
│   ├── CRM/
│   └── ERP/
│
├── Docs/
│
├── Scripts/
│   ├── Bronze/
│   │   ├── ddlBronze.sql
│   │   └── ProcedureLoadBronze.sql
│   │
│   ├── Silver/
│   │   ├── ddlSilver.sql
│   │   └── ProcedureLoadSilver.sql
│   │
│   └── Gold/
│       └── ddlGold.sql
│
├── Tests/
│   ├── QualityChecksSilver.sql
│   └── QualityChecksGold.sql
│
├── Pipeline/
│   ├── config.py
│   ├── logger.py
│   ├── sql_executor.py
│   ├── run_pipeline.py
│   ├── requirements.txt
│   ├── .env.example
│   ├── .gitignore
│   └── logs/
│       └── .gitkeep
│
├── LICENSE
└── README.md
```

---

## ⚙️ Python Pipeline

A Python-based orchestration layer automates the execution of the Data Warehouse loading process.

### Pipeline Responsibilities

- Establishes a connection to Microsoft SQL Server using PyODBC.
- Executes SQL scripts in the correct sequence.
- Creates Bronze and Silver tables during initial setup.
- Creates and executes Bronze and Silver stored procedures.
- Executes Gold Layer scripts to create analytical views.
- Runs Silver and Gold data quality checks.
- Logs execution details, errors, and pipeline status.

### Pipeline Execution Workflow

The pipeline follows this sequence:

```text
         Python Pipeline
                |
                v
       Database Connection
                |
                v
       Bronze Layer Loading
                |
                v
       Silver Layer Loading
                |
                v
       Gold Layer Creation
                |
                v
       Data Quality Checks
                |
                v
       Pipeline Completed
```

### Initial Setup

Before running the pipeline:

1. Install Microsoft SQL Server and the required ODBC driver.
2. Create the target database in SQL Server.
3. Configure the database connection in `Pipeline/.env`.
4. Ensure the SQL Server service account has access to the source CSV files used by the Bronze loading procedure.

Create your `.env` file using `.env.example` as a template:

```env
SQL_SERVER=localhost
SQL_DATABASE=DataWarehouse
SQL_DRIVER=ODBC Driver 18 for SQL Server
SQL_TRUSTED_CONNECTION=yes
```

Install the Python dependencies from the project root:

```bash
pip install -r Pipeline/requirements.txt
```

### First-Time Pipeline Execution

Run the following command from the project root:

```bash
python Pipeline/run_pipeline.py --setup
```

The `--setup` option:

1. Creates Bronze tables.
2. Creates Silver tables.
3. Creates Bronze and Silver stored procedures.
4. Loads the Bronze layer.
5. Loads the Silver layer.
6. Creates Gold views.
7. Executes data quality checks.

**Important:** The DDL scripts for Bronze and Silver drop and recreate their tables. Therefore, `--setup` should only be used for initial setup or an intentional database rebuild.

### Subsequent Pipeline Executions

After the initial setup, execute:

```bash
python Pipeline/run_pipeline.py
```

This runs the loading and validation process without recreating the Bronze and Silver tables.

### Data Loading Strategy

The current implementation uses a **Full Refresh Loading Strategy**.

- Bronze and Silver stored procedures use `TRUNCATE TABLE` before loading data.
- Existing records are removed before the latest source data is loaded.
- This prevents duplicate accumulation during repeated full-refresh executions.
- The pipeline does not currently implement incremental loading or historical data tracking.

---

## 🔄 Project Execution Workflow

The complete workflow can be summarized as follows:

1. **Source Data:** Read CRM and ERP datasets provided as CSV files.
2. **Bronze Layer:** Load raw source data into SQL Server Bronze tables.
3. **Silver Layer:** Clean, standardize, validate, and integrate the datasets using SQL stored procedures.
4. **Gold Layer:** Create analytical fact and dimension views following a Star Schema.
5. **Quality Validation:** Execute SQL-based quality checks on Silver and Gold layers.
6. **Python Orchestration:** Automate the execution sequence, database interactions, and logging.
7. **Analytics:** Use the Gold Layer views for business analysis and reporting.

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

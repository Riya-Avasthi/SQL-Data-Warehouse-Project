# Gold Layer – Data Catalog

## 1. Overview

The Gold Layer represents the business-ready data warehouse layer. It contains structured, integrated, and analytics-ready datasets designed for reporting, business intelligence, and analytical queries.

The Gold Layer follows a **Star Schema** design consisting of:

- **dim_customers:** Contains customer-related attributes by integrating CRM and ERP customer information.
- **dim_products:** Contains product-related attributes by integrating CRM product information with ERP product category details.
- **fact_sales:** Contains transactional sales data, connecting customer and product dimensions through their respective surrogate keys.

### Data Model

The Gold Layer consists of two dimension tables and one fact table:

| Table Name | Table Type | Description |
|---|---|---|
| gold.dim_customers | Dimension | Stores customer demographic and geographical information. |
| gold.dim_products | Dimension | Stores product details, categories, and product attributes. |
| gold.fact_sales | Fact | Stores sales transactions and measurable business metrics. |

---

## 2. Table: gold.dim_customers

**Table Type:** Dimension Table

**Description:** Stores customer information by integrating CRM customer records with ERP customer demographic and location data. Each customer is assigned a unique surrogate key (`customer_key`) for analytical reporting.

| Column Name | Data Type | Description |
|---|---|---|
| customer_key | BIGINT | Unique surrogate key generated using ROW_NUMBER() to identify each customer in the dimension table. |
| customer_id | INT | Unique customer identifier originating from the CRM customer information table. |
| customer_number | NVARCHAR | Business-level customer reference number used to identify customers across integrated systems. |
| first_name | NVARCHAR | First name of the customer. |
| last_name | NVARCHAR | Last name of the customer. |
| marital_status | NVARCHAR | Marital status of the customer as recorded in the CRM system. |
| gender | NVARCHAR | Gender of the customer, prioritizing CRM data and using ERP demographic data as a fallback when CRM data is unavailable. |
| create_date | DATE | Date on which the customer record was originally created in the CRM system. |
| birth_date | DATE | Customer's date of birth obtained from the ERP customer demographic table. |
| country | NVARCHAR | Country associated with the customer's location, obtained from the ERP location table. |

**Source Tables:**
- silver.crm_cust_info
- silver.erp_cust_az12
- silver.erp_loc_a101

**Business Rules:**
- CRM is treated as the master source for customer gender.
- ERP gender is used when CRM gender is unavailable or marked as 'n/a'.
- Missing ERP gender values are represented as 'n/a'.
- Customer surrogate keys are generated using ROW_NUMBER().

---

## 3. Table: gold.dim_products

**Table Type:** Dimension Table

**Description:** Stores current product information by integrating CRM product records with ERP product category information. Historical product records are excluded to maintain a current view of the product catalog.

| Column Name | Data Type | Description |
|---|---|---|
| product_key | BIGINT | Unique surrogate key generated using ROW_NUMBER() to identify each product in the dimension table. |
| product_id | INT | Unique product identifier originating from the CRM product information table. |
| product_number | NVARCHAR | Business-level product reference number used to identify products across systems. |
| product_name | NVARCHAR | Name or description of the product. |
| category_id | NVARCHAR | Identifier linking the product to its corresponding category in the ERP category table. |
| category | NVARCHAR | Main product category obtained from the ERP product category table. |
| subcategory | NVARCHAR | Subcategory describing the product's classification within its main category. |
| maintenance | NVARCHAR | Maintenance-related classification or information associated with the product. |
| product_cost | INT | Cost associated with the product as recorded in the CRM product information table. |
| product_line | NVARCHAR | Product line or business segment to which the product belongs. |
| start_date | DATE | Date from which the product record becomes effective. |

**Source Tables:**
- silver.crm_prd_info
- silver.erp_px_cat_g1v2

**Business Rules:**
- Historical product records are excluded using the condition `prd_end_dt IS NULL`.
- Product category details are obtained from the ERP category table.
- Product surrogate keys are generated using ROW_NUMBER(), ordered by product start date and product number.

---

## 4. Table: gold.fact_sales

**Table Type:** Fact Table

**Description:** Stores sales transaction records and measurable business metrics. It connects customer and product dimension tables using surrogate keys, enabling analytical reporting across customers, products, and sales activities.

**Grain:** One row represents one sales transaction line item from the CRM sales details table.

| Column Name | Data Type | Description |
|---|---|---|
| order_number | NVARCHAR | Sales order reference number identifying the order associated with the transaction. |
| product_key | BIGINT | Foreign key referencing the corresponding product in gold.dim_products. |
| customer_key | BIGINT | Foreign key referencing the corresponding customer in gold.dim_customers. |
| order_date | DATE | Date on which the sales order was placed. |
| shipping_date | DATE | Date on which the sales order was shipped. |
| due_date | DATE | Expected delivery or due date associated with the sales order. |
| sales_amount | INT | Total sales amount recorded for the transaction line item. |
| quantity | INT | Number of product units sold in the transaction. |
| price | INT | Selling price per unit recorded for the transaction. |

**Source Tables:**
- silver.crm_sales_details
- gold.dim_products
- gold.dim_customers

**Business Rules:**
- Sales transactions are obtained from the CRM sales details table.
- Product information is integrated using the product business key (`sls_prd_key`).
- Customer information is integrated using the customer business identifier (`sls_cust_id`).
- Surrogate keys from dimension tables are used to establish relationships.
- Sales measures include sales amount, quantity, and price.

---

## 5. Data Model Relationships

The Gold Layer follows a Star Schema design.

| Fact Table Column | Dimension Table | Dimension Key |
|---|---|---|
| fact_sales.customer_key | dim_customers | customer_key |
| fact_sales.product_key | dim_products | product_key |

### Relationship Overview

- `gold.fact_sales.customer_key` → `gold.dim_customers.customer_key`
- `gold.fact_sales.product_key` → `gold.dim_products.product_key`

The dimension tables provide descriptive attributes, while the fact table stores transactional measures.

---

## 6. Key Analytical Use Cases

The Gold Layer supports the following business intelligence and analytical use cases:

1. **Sales Analysis:** Analyze total revenue, sales quantity, and product pricing.
2. **Customer Analysis:** Understand customer demographics, geographical distribution, and purchasing behavior.
3. **Product Analysis:** Analyze sales performance across product categories and subcategories.
4. **Time-Based Analysis:** Track sales trends using order, shipping, and due dates.
5. **Product Performance:** Identify high-performing products based on revenue and quantity sold.

---

## 7. Data Quality Considerations

The following validation checks are considered during Gold Layer development:

- Customer and product dimension surrogate keys should be unique.
- Product business keys should not contain duplicates in the current product dimension.
- Fact table foreign keys should successfully map to their respective dimension records.
- Customer and product dimension joins should preserve the intended sales transaction grain.
- Missing descriptive attributes should be handled consistently.
- Sales measures should be validated against their source transactional records.

---

**End of Gold Layer Data Catalog**

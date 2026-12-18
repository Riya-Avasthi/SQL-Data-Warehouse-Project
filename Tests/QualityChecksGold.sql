/*
===============================================================================
    DATA WAREHOUSE PROJECT
    GOLD LAYER - DATA QUALITY CHECKS
===============================================================================
Script Purpose:
  Perform data quality checks on Gold Layer views.
  This script validates the integrity, consistency, and reliability of
  Gold Layer dimension and fact views.
  
  It includes:
      1. Customer gender integration validation.
      2. Product business key uniqueness validation.
      3. Fact-to-dimension referential integrity validation.

Usage        :
Execute this script after running gold_ddl.sql.

Review the query results to identify missing mappings, duplicate records,
or inconsistencies in the Gold Layer.

Expected Result:
- Customer gender values should follow the defined source priority.
- Product business keys should be unique.
- Fact records should successfully map to their dimension records.


*/

============================
-- CHECK 1: CUSTOMER GENDER INTEGRATION
--============================

-- Purpose:
-- Validate gender integration between CRM and ERP.
-- CRM is the master source for gender.
-- ERP gender should be used only when CRM gender is 'n/a'.

SELECT
ci.cst_gndr AS crm_gender,
ca.gen AS erp_gender
FROM silver.crm_cust_info ci
LEFT JOIN silver.erp_cust_az12 ca
ON ci.cst_key = ca.cid
LEFT JOIN silver.erp_loc_a101 la
ON ci.cst_key = la.cid;

GO

--============================
-- CHECK 2: PRODUCT KEY UNIQUENESS
--============================

-- Expected Result:
-- No records should be returned.
-- Duplicate product keys may cause incorrect fact-to-dimension joins.

SELECT
prd_key,
COUNT() AS duplicate_count
FROM
(
SELECT
pn.prd_id,
pn.cat_id,
pn.prd_key,
pn.prd_nm,
pn.prd_cost,
pn.prd_line,
pn.prd_start_dt,
pc.cat,
pc.subcat,
pc.maintenance
FROM silver.crm_prd_info pn
LEFT JOIN silver.erp_px_cat_g1v2 pc
ON pn.cat_id = pc.id
WHERE pn.prd_end_dt IS NULL
) t
GROUP BY prd_key
HAVING COUNT() > 1;

GO

--============================
-- CHECK 3: FACT TABLE FOREIGN KEY INTEGRITY
--============================

-- Expected Result:
-- No records should be returned for either missing dimension key.

-- Check missing customer dimension mappings
SELECT
f.*
FROM gold.fact_sales f
LEFT JOIN gold.dim_customers c
ON c.customer_key = f.customer_key
WHERE c.customer_key IS NULL;

GO

-- Check missing product dimension mappings
SELECT
f.*
FROM gold.fact_sales f
LEFT JOIN gold.dim_products p
ON p.product_key = f.product_key
WHERE p.product_key IS NULL;

GO

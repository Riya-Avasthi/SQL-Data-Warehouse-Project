
/*
===============================================================================
    DATA WAREHOUSE PROJECT
    SILVER LAYER - DATA QUALITY CHECKS
===============================================================================

    DESCRIPTION:
    This script performs data quality validation on the Bronze and Silver
    layers of the Data Warehouse.

    The primary objective is to evaluate source data quality before
    transformation and verify that the cleaning and standardization
    operations performed in the Silver layer have been successful.

    VALIDATION AREAS:
        1. Primary Key Integrity
           - Identify NULL values and duplicate records.

        2. Data Cleansing
           - Detect unwanted whitespace.
           - Validate missing and invalid values.

        3. Data Standardization
           - Verify consistency in categorical values such as gender,
             marital status, product lines, and country names.

        4. Data Type Validation
           - Verify column datatypes in Bronze and Silver schemas.

        5. Date Validation
           - Identify invalid dates, out-of-range dates, and incorrect
             chronological ordering.

        6. Business Rule Validation
           - Verify consistency between sales, quantity, and price.
           - Validate calculated product end dates.

    EXECUTION APPROACH:
        - Execute Bronze quality checks before data transformation.
        - Execute Silver quality checks after data transformation.
        - Compare the results to confirm that data quality rules
          have been successfully implemented.

    EXPECTATION:
        Bronze may contain data quality issues because it preserves
        the original source data.

        Silver should contain cleaned, standardized, and validated data.
        Any remaining exceptions should be investigated.

    NOTE:
        This script is intended for data validation and does not modify
        or delete any records.

===============================================================================
*/


/*
===============================================================================
    SECTION 1: CRM - CUSTOMER INFORMATION
===============================================================================
*/


/*=============================================================================
    1.1 BRONZE LAYER - PRE-TRANSFORMATION QUALITY CHECKS
=============================================================================*/


-- ---------------------------------------------------------------------------
-- Check 1: Identify NULL values and duplicate customer IDs.
-- EXPECTATION:
--   - No NULL customer IDs should be used as valid primary keys.
--   - Duplicate IDs must be identified and investigated.
-- ---------------------------------------------------------------------------

SELECT
    cst_id,
    COUNT(*) AS duplicate_count
FROM bronze.crm_cust_info
GROUP BY cst_id
HAVING COUNT(*) > 1
    OR cst_id IS NULL;


-- ---------------------------------------------------------------------------
-- Check 2: Identify unwanted leading or trailing spaces in last names.
-- EXPECTATION:
--   - Query should return ZERO records.
--   - Any returned records require TRIM() transformation.
-- ---------------------------------------------------------------------------

SELECT
    cst_lastname
FROM bronze.crm_cust_info
WHERE cst_lastname != TRIM(cst_lastname);


-- ---------------------------------------------------------------------------
-- Check 3: Examine distinct gender values.
-- EXPECTATION:
--   - Identify all available source values.
--   - Values should be standardized into Female, Male, or n/a.
-- ---------------------------------------------------------------------------

SELECT DISTINCT
    cst_gndr
FROM bronze.crm_cust_info;


-- ---------------------------------------------------------------------------
-- Check 4: Inspect customer table column datatypes.
-- EXPECTATION:
--   - Understand the original source schema.
--   - Customer creation date is expected to be VARCHAR in Bronze.
-- ---------------------------------------------------------------------------

SELECT
    COLUMN_NAME,
    DATA_TYPE,
    CHARACTER_MAXIMUM_LENGTH,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'bronze'
    AND TABLE_NAME = 'crm_cust_info'
ORDER BY ORDINAL_POSITION;


/*=============================================================================
    1.2 SILVER LAYER - POST-TRANSFORMATION QUALITY CHECKS
=============================================================================*/


-- ---------------------------------------------------------------------------
-- Check 1: Verify customer ID uniqueness and completeness.
-- EXPECTATION:
--   - ZERO NULL customer IDs.
--   - ZERO duplicate customer IDs.
-- ---------------------------------------------------------------------------

SELECT
    cst_id,
    COUNT(*) AS duplicate_count
FROM silver.crm_cust_info
GROUP BY cst_id
HAVING COUNT(*) > 1
    OR cst_id IS NULL;


-- ---------------------------------------------------------------------------
-- Check 2: Verify whitespace removal from customer last names.
-- EXPECTATION:
--   - ZERO records with leading or trailing spaces.
-- ---------------------------------------------------------------------------

SELECT
    cst_lastname
FROM silver.crm_cust_info
WHERE cst_lastname != TRIM(cst_lastname);


-- ---------------------------------------------------------------------------
-- Check 3: Verify gender standardization.
-- EXPECTATION:
--   - Only Female, Male, and n/a should be present.
-- ---------------------------------------------------------------------------

SELECT DISTINCT
    cst_gndr
FROM silver.crm_cust_info;


-- ---------------------------------------------------------------------------
-- Check 4: Verify Silver layer column datatypes.
-- EXPECTATION:
--   - cst_create_date should be DATE.
--   - Other columns should have appropriate character or numeric types.
-- ---------------------------------------------------------------------------

SELECT
    COLUMN_NAME,
    DATA_TYPE,
    CHARACTER_MAXIMUM_LENGTH,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'silver'
    AND TABLE_NAME = 'crm_cust_info'
ORDER BY ORDINAL_POSITION;


/*
===============================================================================
    SECTION 2: CRM - PRODUCT INFORMATION
===============================================================================
*/


/*=============================================================================
    2.1 BRONZE LAYER - PRE-TRANSFORMATION QUALITY CHECKS
=============================================================================*/


-- Inspect the source product records.

SELECT *
FROM bronze.crm_prd_info;


-- ---------------------------------------------------------------------------
-- Check 1: Identify NULL values and duplicate product IDs.
-- EXPECTATION:
--   - Product IDs should be unique and non-NULL.
-- ---------------------------------------------------------------------------

SELECT
    prd_id,
    COUNT(*) AS duplicate_count
FROM bronze.crm_prd_info
GROUP BY prd_id
HAVING COUNT(*) > 1
    OR prd_id IS NULL;


-- ---------------------------------------------------------------------------
-- Check 2: Identify unwanted whitespace in product names.
-- EXPECTATION:
--   - ZERO records with leading or trailing spaces.
-- ---------------------------------------------------------------------------

SELECT
    prd_nm
FROM bronze.crm_prd_info
WHERE prd_nm != TRIM(prd_nm);


-- ---------------------------------------------------------------------------
-- Check 3: Identify NULL or negative product costs.
-- EXPECTATION:
--   - Identify all missing or negative costs.
--   - Silver should contain no negative costs.
--   - Missing costs should be handled using the agreed default (0).
-- ---------------------------------------------------------------------------

SELECT
    prd_cost
FROM bronze.crm_prd_info
WHERE prd_cost < 0
    OR prd_cost IS NULL;


-- ---------------------------------------------------------------------------
-- Check 4: Examine distinct product line values.
-- EXPECTATION:
--   - Identify all source codes before standardization.
--   - Silver should contain Mountain, Road, other Sales, Touring, or n/a.
-- ---------------------------------------------------------------------------

SELECT DISTINCT
    prd_line
FROM bronze.crm_prd_info;


-- ---------------------------------------------------------------------------
-- Check 5: Inspect source column datatypes.
-- EXPECTATION:
--   - Understand the original product table schema.
--   - Identify columns requiring datatype conversion.
-- ---------------------------------------------------------------------------

SELECT
    COLUMN_NAME,
    DATA_TYPE,
    CHARACTER_MAXIMUM_LENGTH,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'bronze'
    AND TABLE_NAME = 'crm_prd_info'
ORDER BY ORDINAL_POSITION;


/*=============================================================================
    2.2 SILVER LAYER - POST-TRANSFORMATION QUALITY CHECKS
=============================================================================*/


-- Inspect the transformed product records.

SELECT *
FROM silver.crm_prd_info;


-- ---------------------------------------------------------------------------
-- Check 1: Verify product ID uniqueness and completeness.
-- EXPECTATION:
--   - ZERO NULL product IDs.
--   - ZERO duplicate product IDs.
-- ---------------------------------------------------------------------------

SELECT
    prd_id,
    COUNT(*) AS duplicate_count
FROM silver.crm_prd_info
GROUP BY prd_id
HAVING COUNT(*) > 1
    OR prd_id IS NULL;


-- ---------------------------------------------------------------------------
-- Check 2: Verify whitespace removal from product names.
-- EXPECTATION:
--   - ZERO records with leading or trailing spaces.
-- ---------------------------------------------------------------------------

SELECT
    prd_nm
FROM silver.crm_prd_info
WHERE prd_nm != TRIM(prd_nm);


-- ---------------------------------------------------------------------------
-- Check 3: Verify product costs.
-- EXPECTATION:
--   - ZERO NULL product costs.
--   - ZERO negative product costs.
-- ---------------------------------------------------------------------------

SELECT
    prd_cost
FROM silver.crm_prd_info
WHERE prd_cost < 0
    OR prd_cost IS NULL;


-- ---------------------------------------------------------------------------
-- Check 4: Verify product line standardization.
-- EXPECTATION:
--   - Only standardized product line values should be present.
-- ---------------------------------------------------------------------------

SELECT DISTINCT
    prd_line
FROM silver.crm_prd_info;


-- ---------------------------------------------------------------------------
-- Check 5: Validate product start and end date ordering.
-- EXPECTATION:
--   - Product end date must not be earlier than product start date.
--   - ZERO records should be returned.
-- ---------------------------------------------------------------------------

SELECT *
FROM silver.crm_prd_info
WHERE prd_end_dt < prd_start_dt;


-- ---------------------------------------------------------------------------
-- Check 6: Verify Silver layer column datatypes.
-- EXPECTATION:
--   - prd_start_dt and prd_end_dt should be DATE.
--   - prd_cost should have an appropriate numeric datatype.
-- ---------------------------------------------------------------------------

SELECT
    COLUMN_NAME,
    DATA_TYPE,
    CHARACTER_MAXIMUM_LENGTH,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'silver'
    AND TABLE_NAME = 'crm_prd_info'
ORDER BY ORDINAL_POSITION;


/*
===============================================================================
    SECTION 3: CRM - SALES DETAILS
===============================================================================
*/


/*=============================================================================
    3.1 BRONZE LAYER - PRE-TRANSFORMATION QUALITY CHECKS
=============================================================================*/


-- ---------------------------------------------------------------------------
-- Check 1: Identify invalid sales dates.
-- EXPECTATION:
--   - Dates should contain exactly 8 digits (YYYYMMDD).
--   - Zero dates, invalid ranges, and dates outside the accepted
--     business range should be identified.
-- ---------------------------------------------------------------------------

SELECT
    sls_order_dt
FROM bronze.crm_sales_details
WHERE sls_order_dt <= 0
    OR LEN(sls_order_dt) != 8
    OR sls_order_dt > 20500101
    OR sls_order_dt < 19000101;


-- ---------------------------------------------------------------------------
-- Check 2: Identify incorrect chronological ordering of dates.
-- EXPECTATION:
--   - Order date must not be later than shipping date.
--   - Order date must not be later than due date.
-- ---------------------------------------------------------------------------

SELECT *
FROM bronze.crm_sales_details
WHERE sls_order_dt > sls_ship_dt
    OR sls_order_dt > sls_due_dt;


-- ---------------------------------------------------------------------------
-- Check 3: Validate sales, quantity, and price consistency.
-- BUSINESS RULE:
--   Sales = Quantity * Price
--
-- EXPECTATION:
--   - Sales, quantity, and price should not be NULL.
--   - Values should be positive.
--   - Sales should match quantity multiplied by price.
--   - Invalid sales and price values should be investigated.
-- ---------------------------------------------------------------------------

SELECT DISTINCT
    sls_sales AS old_sls_sales,
    sls_quantity,
    sls_price AS old_sls_price,

    CASE
        WHEN sls_sales IS NULL
            OR sls_sales <= 0
            OR sls_sales != sls_quantity * ABS(sls_price)
        THEN sls_quantity * ABS(sls_price)
        ELSE sls_sales
    END AS corrected_sls_sales,

    CASE
        WHEN sls_price IS NULL
            OR sls_price <= 0
        THEN sls_sales / NULLIF(sls_quantity, 0)
        ELSE sls_price
    END AS corrected_sls_price

FROM bronze.crm_sales_details
WHERE sls_sales != sls_quantity * sls_price
    OR sls_sales IS NULL
    OR sls_quantity IS NULL
    OR sls_price IS NULL
    OR sls_sales <= 0
    OR sls_quantity <= 0
    OR sls_price <= 0
ORDER BY
    sls_sales,
    sls_quantity,
    sls_price;


-- ---------------------------------------------------------------------------
-- Check 4: Inspect Bronze sales table datatypes.
-- EXPECTATION:
--   - Identify source datatypes before conversion.
--   - Date fields are expected to be integer-based YYYYMMDD values.
-- ---------------------------------------------------------------------------

SELECT
    COLUMN_NAME,
    DATA_TYPE,
    CHARACTER_MAXIMUM_LENGTH,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'bronze'
    AND TABLE_NAME = 'crm_sales_details'
ORDER BY ORDINAL_POSITION;


/*=============================================================================
    3.2 SILVER LAYER - POST-TRANSFORMATION QUALITY CHECKS
=============================================================================*/


-- ---------------------------------------------------------------------------
-- Check 1: Validate chronological ordering of sales dates.
-- EXPECTATION:
--   - Order date must not be later than shipping date.
--   - Order date must not be later than due date.
--   - ZERO records should be returned.
-- ---------------------------------------------------------------------------

SELECT *
FROM silver.crm_sales_details
WHERE sls_order_dt > sls_ship_dt
    OR sls_order_dt > sls_due_dt;


-- ---------------------------------------------------------------------------
-- Check 2: Validate sales, quantity, and price consistency.
-- BUSINESS RULE:
--   Sales = Quantity * Price
--
-- EXPECTATION:
--   - All values should be non-NULL and positive.
--   - Sales should match quantity multiplied by price.
--   - ZERO invalid records should remain.
-- ---------------------------------------------------------------------------

SELECT DISTINCT
    sls_sales,
    sls_quantity,
    sls_price
FROM silver.crm_sales_details
WHERE sls_sales != sls_quantity * sls_price
    OR sls_sales IS NULL
    OR sls_quantity IS NULL
    OR sls_price IS NULL
    OR sls_sales <= 0
    OR sls_quantity <= 0
    OR sls_price <= 0
ORDER BY
    sls_sales,
    sls_quantity,
    sls_price;


-- ---------------------------------------------------------------------------
-- Check 3: Verify Silver sales table datatypes.
-- EXPECTATION:
--   - Order, shipping, and due dates should be DATE.
--   - Sales and price should have appropriate numeric datatypes.
-- ---------------------------------------------------------------------------

SELECT
    COLUMN_NAME,
    DATA_TYPE,
    CHARACTER_MAXIMUM_LENGTH,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'silver'
    AND TABLE_NAME = 'crm_sales_details'
ORDER BY ORDINAL_POSITION;


/*
===============================================================================
    SECTION 4: ERP - CUSTOMER DEMOGRAPHICS
===============================================================================
*/


/*=============================================================================
    4.1 BRONZE LAYER - PRE-TRANSFORMATION QUALITY CHECKS
=============================================================================*/


-- Inspect source customer demographic records.

SELECT *
FROM bronze.erp_cust_az12;


-- ---------------------------------------------------------------------------
-- Check 1: Identify out-of-range birth dates.
-- EXPECTATION:
--   - Birth dates should not be earlier than 1924-01-01.
--   - Birth dates should not be in the future.
-- ---------------------------------------------------------------------------

SELECT DISTINCT
    bdate
FROM bronze.erp_cust_az12
WHERE bdate < '1924-01-01'
    OR bdate > GETDATE();


-- ---------------------------------------------------------------------------
-- Check 2: Examine distinct gender values.
-- EXPECTATION:
--   - Identify source gender variations.
--   - Values should be standardized in Silver.
-- ---------------------------------------------------------------------------

SELECT DISTINCT
    gen
FROM bronze.erp_cust_az12;


-- ---------------------------------------------------------------------------
-- Check 3: Inspect source table datatypes.
-- ---------------------------------------------------------------------------

SELECT
    COLUMN_NAME,
    DATA_TYPE,
    CHARACTER_MAXIMUM_LENGTH,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'bronze'
    AND TABLE_NAME = 'erp_cust_az12'
ORDER BY ORDINAL_POSITION;


/*=============================================================================
    4.2 SILVER LAYER - POST-TRANSFORMATION QUALITY CHECKS
=============================================================================*/


-- Inspect cleaned customer demographic records.

SELECT *
FROM silver.erp_cust_az12;


-- ---------------------------------------------------------------------------
-- Check 1: Validate birth dates after transformation.
-- EXPECTATION:
--   - No birth dates earlier than 1924-01-01.
--   - No future birth dates.
-- ---------------------------------------------------------------------------

SELECT DISTINCT
    bdate
FROM silver.erp_cust_az12
WHERE bdate < '1924-01-01'
    OR bdate > GETDATE();


-- ---------------------------------------------------------------------------
-- Check 2: Verify gender standardization.
-- EXPECTATION:
--   - Only Female, Male, and n/a should be present.
-- ---------------------------------------------------------------------------

SELECT DISTINCT
    gen
FROM silver.erp_cust_az12;


-- ---------------------------------------------------------------------------
-- Check 3: Verify Silver table datatypes.
-- EXPECTATION:
--   - Birth date should have an appropriate DATE datatype.
-- ---------------------------------------------------------------------------

SELECT
    COLUMN_NAME,
    DATA_TYPE,
    CHARACTER_MAXIMUM_LENGTH,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'silver'
    AND TABLE_NAME = 'erp_cust_az12'
ORDER BY ORDINAL_POSITION;


/*
===============================================================================
    SECTION 5: ERP - CUSTOMER LOCATION
===============================================================================
*/


/*=============================================================================
    5.1 BRONZE LAYER - PRE-TRANSFORMATION QUALITY CHECKS
=============================================================================*/


-- Inspect source customer location records.

SELECT *
FROM bronze.erp_loc_a101;


-- ---------------------------------------------------------------------------
-- Check 1: Inspect customer keys from CRM.
-- PURPOSE:
--   - Compare ERP customer IDs with CRM customer keys.
--   - Identify the formatting difference involving hyphens.
--   - The transformation removes hyphens to support customer matching.
-- ---------------------------------------------------------------------------

SELECT
    cst_key
FROM silver.crm_cust_info;


-- ---------------------------------------------------------------------------
-- Check 2: Examine distinct country values.
-- EXPECTATION:
--   - Identify inconsistent country codes and names.
--   - Standardize values in Silver.
-- ---------------------------------------------------------------------------

SELECT DISTINCT
    cntry
FROM bronze.erp_loc_a101;


-- ---------------------------------------------------------------------------
-- Check 3: Inspect Bronze table datatypes.
-- ---------------------------------------------------------------------------

SELECT
    COLUMN_NAME,
    DATA_TYPE,
    CHARACTER_MAXIMUM_LENGTH,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'bronze'
    AND TABLE_NAME = 'erp_loc_a101'
ORDER BY ORDINAL_POSITION;


/*=============================================================================
    5.2 SILVER LAYER - POST-TRANSFORMATION QUALITY CHECKS
=============================================================================*/


-- Inspect cleaned customer location records.

SELECT *
FROM silver.erp_loc_a101;


-- ---------------------------------------------------------------------------
-- Check 1: Verify customer key compatibility with CRM.
-- PURPOSE:
--   - Confirm that customer IDs have been normalized.
--   - Verify that formatting differences do not prevent matching.
-- ---------------------------------------------------------------------------

SELECT
    cst_key
FROM silver.crm_cust_info;


-- ---------------------------------------------------------------------------
-- Check 2: Verify country standardization.
-- EXPECTATION:
--   - DE should be standardized to GERMANY.
--   - USA and US should be standardized to United States.
--   - Missing or blank values should be n/a.
-- ---------------------------------------------------------------------------

SELECT DISTINCT
    cntry
FROM silver.erp_loc_a101;


-- ---------------------------------------------------------------------------
-- Check 3: Verify Silver table datatypes.
-- ---------------------------------------------------------------------------

SELECT
    COLUMN_NAME,
    DATA_TYPE,
    CHARACTER_MAXIMUM_LENGTH,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'silver'
    AND TABLE_NAME = 'erp_loc_a101'
ORDER BY ORDINAL_POSITION;


/*
===============================================================================
    SECTION 6: ERP - PRODUCT CATEGORY
===============================================================================
*/


/*=============================================================================
    6.1 BRONZE LAYER - QUALITY CHECKS
=============================================================================*/


-- Inspect source product category records.

SELECT
    id,
    cat,
    subcat,
    maintenance
FROM bronze.erp_px_cat_g1v2;


-- ---------------------------------------------------------------------------
-- Check 1: Identify unwanted whitespace in product categories.
-- EXPECTATION:
--   - ZERO records with leading or trailing spaces.
-- ---------------------------------------------------------------------------

SELECT *
FROM bronze.erp_px_cat_g1v2
WHERE cat != TRIM(cat);


-- ---------------------------------------------------------------------------
-- Check 2: Identify unwanted whitespace in product subcategories.
-- EXPECTATION:
--   - ZERO records with leading or trailing spaces.
-- ---------------------------------------------------------------------------

SELECT *
FROM bronze.erp_px_cat_g1v2
WHERE subcat != TRIM(subcat);


-- ---------------------------------------------------------------------------
-- Check 3: Identify unwanted whitespace in maintenance values.
-- EXPECTATION:
--   - ZERO records with leading or trailing spaces.
-- ---------------------------------------------------------------------------

SELECT *
FROM bronze.erp_px_cat_g1v2
WHERE maintenance != TRIM(maintenance);


-- ---------------------------------------------------------------------------
-- Check 4: Examine distinct product category values.
-- ---------------------------------------------------------------------------

SELECT DISTINCT
    cat
FROM bronze.erp_px_cat_g1v2;


-- ---------------------------------------------------------------------------
-- Check 5: Examine distinct product subcategory values.
-- ---------------------------------------------------------------------------

SELECT DISTINCT
    subcat
FROM bronze.erp_px_cat_g1v2;


-- ---------------------------------------------------------------------------
-- Check 6: Examine distinct maintenance values.
-- ---------------------------------------------------------------------------

SELECT DISTINCT
    maintenance
FROM bronze.erp_px_cat_g1v2;


/*=============================================================================
    6.2 SILVER LAYER - POST-TRANSFORMATION VALIDATION
=============================================================================*/


-- Inspect Silver product category records.

SELECT *
FROM silver.erp_px_cat_g1v2;


-- ---------------------------------------------------------------------------
-- Validation:
--   No transformations were required for this source table.
--
-- EXPECTATION:
--   - Silver records should match Bronze records.
--   - No unwanted whitespace or unexpected values should be introduced.
--   - Source datatypes should be preserved appropriately.
-- ---------------------------------------------------------------------------

SELECT
    id,
    cat,
    subcat,
    maintenance
FROM silver.erp_px_cat_g1v2;


/*
===============================================================================
    END OF DATA QUALITY CHECKS
===============================================================================

    FINAL VALIDATION SUMMARY:

    [ ] Customer primary keys are unique and non-NULL.
    [ ] Customer names contain no unwanted whitespace.
    [ ] Gender and marital status values are standardized.
    [ ] Product IDs are unique and valid.
    [ ] Product costs are non-negative and non-NULL.
    [ ] Product start and end dates are chronologically valid.
    [ ] Sales dates are valid and correctly ordered.
    [ ] Sales, quantity, and price satisfy business rules.
    [ ] Customer birth dates are within the accepted range.
    [ ] Customer gender values are standardized.
    [ ] Customer location codes are normalized.
    [ ] Product category data is validated.
    [ ] Silver layer datatypes are appropriate.

    IMPORTANT:
    A query returning zero records indicates that no violations were
    detected by that particular check. It does not guarantee that
    the entire dataset is free from all possible data quality issues.

===============================================================================
*/

import argparse
import time

from config import SCRIPTS_DIR, TESTS_DIR
from logger import logger
from sql_executor import (
    execute_procedure,
    execute_sql_file
)


def run_pipeline(setup=False):

    pipeline_start = time.time()

    logger.info("=" * 60)
    logger.info("DATA WAREHOUSE PIPELINE STARTED")
    logger.info("=" * 60)

    try:

        # =============================================
        # STEP 1: DATABASE SETUP (FIRST RUN ONLY)
        # =============================================

        if setup:

            logger.info("STEP 1: Creating Bronze and Silver tables")

            execute_sql_file(
                SCRIPTS_DIR / "Bronze" / "ddlBronze.sql"
            )

            execute_sql_file(
                SCRIPTS_DIR / "Silver" / "ddlSilver.sql"
            )

            logger.info("STEP 2: Creating stored procedures")

            execute_sql_file(
                SCRIPTS_DIR / "Bronze" / "ProcedureLoadBronze.sql"
            )

            execute_sql_file(
                SCRIPTS_DIR / "Silver" / "ProcedureLoadSilver.sql"
            )

        # =============================================
        # STEP 2: BRONZE LAYER
        # =============================================

        logger.info("STEP 3: Loading Bronze Layer")

        execute_procedure("bronze.load_bronze")

        # =============================================
        # STEP 3: SILVER LAYER
        # =============================================

        logger.info("STEP 4: Loading Silver Layer")

        execute_procedure("silver.load_silver")

        # =============================================
        # STEP 4: GOLD LAYER
        # =============================================

        logger.info("STEP 5: Creating Gold Views")

        execute_sql_file(
            SCRIPTS_DIR / "Gold" / "ddlGold.sql"
        )

        # =============================================
        # STEP 5: DATA QUALITY CHECKS
        # =============================================

        logger.info("STEP 6: Running Silver Quality Checks")

        execute_sql_file(
            TESTS_DIR / "QualityChecksSilver.sql"
        )

        logger.info("STEP 7: Running Gold Quality Checks")

        execute_sql_file(
            TESTS_DIR / "QualityChecksGold.sql"
        )

        total_time = round(
            time.time() - pipeline_start, 2
        )

        logger.info("=" * 60)
        logger.info("DATA WAREHOUSE PIPELINE COMPLETED")
        logger.info(f"Total execution time: {total_time} seconds")
        logger.info("=" * 60)

    except Exception:

        logger.exception("DATA WAREHOUSE PIPELINE FAILED")
        raise


if __name__ == "__main__":

    parser = argparse.ArgumentParser()

    parser.add_argument(
        "--setup",
        action="store_true",
        help="Create database tables and stored procedures before loading"
    )

    args = parser.parse_args()

    run_pipeline(setup=args.setup)

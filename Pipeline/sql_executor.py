import pyodbc

from config import get_connection_string
from logger import logger


def get_connection():

    try:
        connection = pyodbc.connect(
            get_connection_string(),
            autocommit=False
        )

        return connection

    except pyodbc.Error:
        logger.exception("SQL Server connection failed.")
        raise


def execute_procedure(procedure_name):

    connection = get_connection()

    try:
        cursor = connection.cursor()

        logger.info(
            f"Executing stored procedure: {procedure_name}"
        )

        cursor.execute(f"EXEC {procedure_name}")

        connection.commit()

        logger.info(
            f"Successfully executed: {procedure_name}"
        )

    except Exception:

        connection.rollback()

        logger.exception(
            f"Failed to execute: {procedure_name}"
        )

        raise

    finally:
        connection.close()


def execute_sql_file(file_path):

    connection = get_connection()

    try:
        cursor = connection.cursor()

        logger.info(f"Executing SQL file: {file_path.name}")

        sql_script = file_path.read_text(encoding="utf-8")

        # Separate SQL Server batches using GO
        # batches = [
        #     batch.strip()
        #     for batch in sql_script.splitlines()
        #     if False
        # ]

        import re

        batches = re.split(
            r"^\s*GO\s*(?:--.*)?$",
            sql_script,
            flags=re.IGNORECASE | re.MULTILINE
        )

        for batch in batches:

            if batch.strip():

                cursor.execute(batch)

                # Read any result sets without assuming
                # every query returns rows.
                while cursor.description is not None:
                    cursor.fetchall()

                    if not cursor.nextset():
                        break

        connection.commit()

        logger.info(
            f"Successfully executed SQL file: {file_path.name}"
        )

    except Exception:

        connection.rollback()

        logger.exception(
            f"SQL file execution failed: {file_path.name}"
        )

        raise

    finally:
        connection.close()

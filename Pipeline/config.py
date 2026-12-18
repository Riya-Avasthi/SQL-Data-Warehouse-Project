import os
from pathlib import Path
from dotenv import load_dotenv

# Project directories
PIPELINE_DIR = Path(__file__).resolve().parent
PROJECT_ROOT = PIPELINE_DIR.parent

SCRIPTS_DIR = PROJECT_ROOT / "Scripts"
TESTS_DIR = PROJECT_ROOT / "Tests"
LOGS_DIR = PIPELINE_DIR / "logs"

# Load environment variables
load_dotenv(PIPELINE_DIR / ".env")

# SQL Server configuration
SQL_SERVER = os.getenv("SQL_SERVER", "localhost")
SQL_DATABASE = os.getenv("SQL_DATABASE")
SQL_DRIVER = os.getenv(
    "SQL_DRIVER",
    "ODBC Driver 18 for SQL Server"
)

SQL_TRUSTED_CONNECTION = os.getenv(
    "SQL_TRUSTED_CONNECTION",
    "yes"
).lower() == "yes"


def get_connection_string():

    if not SQL_DATABASE:
        raise ValueError(
            "SQL_DATABASE is missing in the .env file."
        )

    connection_string = (
        f"DRIVER={{{SQL_DRIVER}}};"
        f"SERVER={SQL_SERVER};"
        f"DATABASE={SQL_DATABASE};"
        f"Trusted_Connection={'yes' if SQL_TRUSTED_CONNECTION else 'no'};"
        "TrustServerCertificate=yes;"
    )

    return connection_string

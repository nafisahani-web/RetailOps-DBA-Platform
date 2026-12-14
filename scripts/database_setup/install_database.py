
from pathlib import Path
import os
import re
import pymysql
from dotenv import load_dotenv


# =========================================================
# 1. CONFIGURATION
# =========================================================

BASE_DIR = Path(__file__).resolve().parents[2]
load_dotenv(BASE_DIR / ".env")

DATABASE_NAME = os.getenv(
    "DB_SETUP_NAME",
    "retailops_install_test"
)

DB_CONFIG = {
    "host": os.getenv("DB_HOST", "127.0.0.1"),
    "port": int(os.getenv("DB_PORT", "3307")),
    "user": os.getenv("DB_USER"),
    "password": os.getenv("DB_PASSWORD"),
    "database": DATABASE_NAME,
    "charset": "utf8mb4",
    "autocommit": True,
    "cursorclass": pymysql.cursors.DictCursor
}


# =========================================================
# 2. FILE CONFIGURATION
# =========================================================

SCHEMA_FILES = [
    "categories.sql",
    "suppliers.sql",
    "customers.sql",
    "employees.sql",
    "warehouses.sql",
    "products.sql",
    "orders.sql",
    "product_price_logs.sql",
    "order_items.sql",
    "payments.sql",
    "inventory.sql",
    "stock_movements.sql",
]

OBJECT_FOLDERS = {
    "views": "views",
    "procedures": "procedures",
    "triggers": "triggers",
}

SEED_DATA_FILE = (
    BASE_DIR
    / "database"
    / "seed_data"
    / "retailops_seed.sql"
)


# =========================================================
# 3. SQL FILE EXECUTION
# =========================================================

def execute_sql_file(cursor, file_path):
    if not file_path.exists():
        raise FileNotFoundError(
            f"SQL file not found: {file_path}"
        )

    sql = file_path.read_text(encoding="utf-8")

    # Remove MySQL client DELIMITER commands
    lines = [
        line for line in sql.splitlines()
        if not line.strip().upper().startswith("DELIMITER ")
    ]

    sql = "\n".join(lines).strip()

    # Remove custom delimiter at the end
    if sql.endswith("//"):
        sql = sql[:-2].strip()

    if sql:
        cursor.execute(sql)
        print(f"[OK] {file_path.name}")


# =========================================================
# 4. SQL DUMP STATEMENT PARSER
# =========================================================

def split_sql_statements(sql):
    statements = []
    current = []

    quote = None
    in_line_comment = False
    in_block_comment = False
    escape = False

    i = 0

    while i < len(sql):
        char = sql[i]
        next_char = sql[i + 1] if i + 1 < len(sql) else ""

        if in_line_comment:
            current.append(char)

            if char == "\n":
                in_line_comment = False

            i += 1
            continue

        if in_block_comment:
            current.append(char)

            if char == "*" and next_char == "/":
                current.append(next_char)
                in_block_comment = False
                i += 2
                continue

            i += 1
            continue

        if quote:
            current.append(char)

            if escape:
                escape = False
            elif char == "\\":
                escape = True
            elif char == quote:
                if next_char == quote and quote in ("'", '"', "`"):
                    current.append(next_char)
                    i += 2
                    continue
                quote = None

            i += 1
            continue

        if char in ("'", '"', "`"):
            quote = char
            current.append(char)

        elif char == "#":
            in_line_comment = True
            current.append(char)

        elif (
            char == "-"
            and next_char == "-"
            and (
                i + 2 >= len(sql)
                or sql[i + 2].isspace()
            )
        ):
            in_line_comment = True
            current.extend(["-", "-"])
            i += 2
            continue

        elif char == "/" and next_char == "*":
            in_block_comment = True
            current.extend(["/", "*"])
            i += 2
            continue

        elif char == ";":
            statement = "".join(current).strip()

            if statement:
                statements.append(statement)

            current = []

        else:
            current.append(char)

        i += 1

    remaining = "".join(current).strip()

    if remaining:
        statements.append(remaining)

    return statements


# =========================================================
# 5. SEED DATA IMPORT
# =========================================================

def import_seed_data(cursor):
    if not SEED_DATA_FILE.exists():
        raise FileNotFoundError(
            f"Seed data file not found: {SEED_DATA_FILE}"
        )

    print("\nImporting seed data...")

    sql = SEED_DATA_FILE.read_text(encoding="utf-8")
    statements = split_sql_statements(sql)

    executed = 0

    for statement in statements:
        # Ignore statements containing only ordinary comments
        check = re.sub(
            r"/\*(?!\!).*?\*/",
            "",
            statement,
            flags=re.DOTALL
        )

        check = re.sub(
            r"^\s*(?:--[^\n]*(?:\n|$)|\#[^\n]*(?:\n|$))",
            "",
            check,
            flags=re.MULTILINE
        ).strip()

        if not check:
            continue

        cursor.execute(statement)
        executed += 1

    print(
        f"[OK] Seed data imported "
        f"({executed} SQL statements)"
    )


# =========================================================
# 6. DATABASE SAFETY CHECK
# =========================================================

def check_database_empty(cursor):
    cursor.execute("""
        SELECT COUNT(*) AS total
        FROM information_schema.tables
        WHERE table_schema = %s
    """, (DATABASE_NAME,))

    result = cursor.fetchone()

    if result["total"] > 0:
        raise RuntimeError(
            f"Database '{DATABASE_NAME}' is not empty. "
            "Please use a clean testing database before "
            "running the installer."
        )

    cursor.execute("""
        SELECT COUNT(*) AS total
        FROM information_schema.routines
        WHERE routine_schema = %s
    """, (DATABASE_NAME,))

    result = cursor.fetchone()

    if result["total"] > 0:
        raise RuntimeError(
            "Stored routines already exist in the target database."
        )

    cursor.execute("""
        SELECT COUNT(*) AS total
        FROM information_schema.triggers
        WHERE trigger_schema = %s
    """, (DATABASE_NAME,))

    result = cursor.fetchone()

    if result["total"] > 0:
        raise RuntimeError(
            "Triggers already exist in the target database."
        )


# =========================================================
# 7. MAIN INSTALLATION
# =========================================================

def main():
    connection = None

    try:
        print("=" * 55)
        print("       RETAILOPS DATABASE INSTALLER")
        print("=" * 55)

        print("\nConnecting to MySQL...")
        print(f"Target database: {DATABASE_NAME}")

        connection = pymysql.connect(**DB_CONFIG)

        with connection.cursor() as cursor:

            # Safety check
            print("\nChecking target database...")

            check_database_empty(cursor)

            print("[OK] Target database is empty.")

            # Install schema
            schema_dir = BASE_DIR / "database" / "schema"

            print("\nInstalling schema...")

            for filename in SCHEMA_FILES:
                execute_sql_file(
                    cursor,
                    schema_dir / filename
                )

            # Install views, procedures, triggers
            for folder, subfolder in OBJECT_FOLDERS.items():

                object_dir = (
                    BASE_DIR
                    / "database"
                    / subfolder
                )

                print(f"\nInstalling {folder}...")

                for file_path in sorted(
                    object_dir.glob("*.sql")
                ):
                    execute_sql_file(
                        cursor,
                        file_path
                    )

            # Import seed data
            import_seed_data(cursor)

        print("\n" + "=" * 55)
        print("DATABASE INSTALLATION COMPLETED!")
        print("=" * 55)

        print("\nInstallation summary:")
        print("- 12 Database Tables")
        print("- 5 Database Views")
        print("- 3 Stored Procedures")
        print("- 4 Database Triggers")
        print("- 6 Seed Data Tables")

        print("\nTarget database:", DATABASE_NAME)
        print("Status: SUCCESS")

    except Exception as error:
        print("\n" + "=" * 55)
        print("DATABASE INSTALLATION FAILED!")
        print("=" * 55)

        print("Error:", error)

        raise

    finally:
        if connection:
            connection.close()


# =========================================================
# 8. APPLICATION ENTRY POINT
# =========================================================

if __name__ == "__main__":
    main()

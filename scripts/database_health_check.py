
from scripts.db_connection import get_connection

def check_database_health():
    connection = None

    try:
        connection = get_connection()

        with connection.cursor() as cursor:

            # 1. Check MySQL version
            cursor.execute("SELECT VERSION() AS mysql_version")
            version = cursor.fetchone()

            # 2. Count database tables
            cursor.execute("""
                SELECT COUNT(*) AS total_tables
                FROM information_schema.tables
                WHERE table_schema = DATABASE()
                AND table_type = 'BASE TABLE'
            """)
            tables = cursor.fetchone()

            # 3. Count customers
            cursor.execute("SELECT COUNT(*) AS total FROM customers")
            customers = cursor.fetchone()

            # 4. Count products
            cursor.execute("SELECT COUNT(*) AS total FROM products")
            products = cursor.fetchone()

            # 5. Count orders
            cursor.execute("SELECT COUNT(*) AS total FROM orders")
            orders = cursor.fetchone()

        print("=== RETAILOPS DATABASE HEALTH CHECK ===")
        print("Database Connection : HEALTHY")
        print("MySQL Version       :", version["mysql_version"])
        print("Total Tables        :", tables["total_tables"])
        print("Total Customers     :", customers["total"])
        print("Total Products      :", products["total"])
        print("Total Orders        :", orders["total"])

    except Exception as error:
        print("Database Connection : FAILED")
        print("Error:", error)

    finally:
        if connection:
            connection.close()


if __name__ == "__main__":
    check_database_health()

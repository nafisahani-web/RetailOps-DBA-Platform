
from scripts.db_connection import get_connection

connection = get_connection()

try:
    with connection.cursor() as cursor:
        cursor.execute("""
            SELECT
                customer_id,
                first_name,
                last_name,
                email
            FROM customers
            LIMIT 5
        """)

        customers = cursor.fetchall()

        print("=== DATA CUSTOMER RETAILOPS ===")

        for customer in customers:
            print(customer)

finally:
    connection.close()

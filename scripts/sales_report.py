
import csv
import os
from scripts.db_connection import get_connection

connection = get_connection()

try:
    with connection.cursor() as cursor:
        cursor.execute("""
            SELECT
                c.category_name,
                SUM(oi.quantity) AS total_products_sold,
                SUM(oi.subtotal) AS total_revenue,
                COUNT(DISTINCT o.order_id) AS total_transactions
            FROM categories c
            JOIN products p
                ON c.category_id = p.category_id
            JOIN order_items oi
                ON p.product_id = oi.product_id
            JOIN orders o
                ON oi.order_id = o.order_id
            WHERE o.order_status = 'COMPLETED'
            GROUP BY c.category_id, c.category_name
            ORDER BY total_revenue DESC
        """)

        report = cursor.fetchall()

    os.makedirs("reports", exist_ok=True)

    with open(
        "reports/sales_by_category.csv",
        "w",
        newline="",
        encoding="utf-8-sig"
    ) as file:
        writer = csv.DictWriter(
            file,
            fieldnames=[
                "category_name",
                "total_products_sold",
                "total_revenue",
                "total_transactions"
            ]
        )

        writer.writeheader()
        writer.writerows(report)

    print("Laporan penjualan berhasil dibuat!")
    print(f"Total kategori: {len(report)}")
    print("Lokasi: reports/sales_by_category.csv")

finally:
    connection.close()

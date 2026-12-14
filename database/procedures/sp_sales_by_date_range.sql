
DELIMITER //

CREATE PROCEDURE sp_sales_by_date_range(
    IN p_start_date DATE,
    IN p_end_date DATE
)
BEGIN
    SELECT
        DATE(order_date) AS sales_date,
        COUNT(*) AS total_orders,
        SUM(total_amount) AS total_revenue
    FROM orders
    WHERE order_status = 'COMPLETED'
      AND order_date >= p_start_date
      AND order_date < DATE_ADD(p_end_date, INTERVAL 1 DAY)
    GROUP BY DATE(order_date)
    ORDER BY sales_date;
END //

DELIMITER ;

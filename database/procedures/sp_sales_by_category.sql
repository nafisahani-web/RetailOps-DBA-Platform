
DELIMITER //

CREATE PROCEDURE sp_sales_by_category(
    IN p_order_status VARCHAR(30)
)
BEGIN
    SELECT
        c.category_name,
        SUM(oi.quantity) AS total_sold,
        SUM(oi.subtotal) AS total_revenue
    FROM categories c
    JOIN products p
        ON c.category_id = p.category_id
    JOIN order_items oi
        ON p.product_id = oi.product_id
    JOIN orders o
        ON oi.order_id = o.order_id
    WHERE o.order_status = p_order_status
    GROUP BY
        c.category_id,
        c.category_name
    ORDER BY total_revenue DESC;
END //

DELIMITER ;

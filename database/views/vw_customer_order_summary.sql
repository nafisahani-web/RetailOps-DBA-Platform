
CREATE OR REPLACE VIEW vw_customer_order_summary AS
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    COUNT(o.order_id) AS total_orders,
    SUM(
        CASE
            WHEN o.order_status = 'COMPLETED'
            THEN o.total_amount
            ELSE 0
        END
    ) AS total_completed_spending
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name;
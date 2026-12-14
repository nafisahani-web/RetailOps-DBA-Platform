
CREATE OR REPLACE VIEW vw_payment_summary AS
SELECT
    py.payment_id,
    o.order_id,
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    py.payment_date,
    py.payment_method,
    py.amount,
    py.payment_status
FROM payments py
JOIN orders o
    ON py.order_id = o.order_id
JOIN customers c
    ON o.customer_id = c.customer_id;

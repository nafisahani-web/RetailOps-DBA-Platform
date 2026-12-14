
DELIMITER //

CREATE PROCEDURE sp_get_customer_by_id(
    IN p_customer_id BIGINT
)
BEGIN
    SELECT
        customer_id,
        first_name,
        last_name,
        email,
        phone,
        city
    FROM customers
    WHERE customer_id = p_customer_id;
END //

DELIMITER ;

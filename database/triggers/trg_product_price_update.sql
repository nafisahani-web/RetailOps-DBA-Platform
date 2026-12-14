
DELIMITER //

CREATE TRIGGER trg_product_price_update
AFTER UPDATE ON products
FOR EACH ROW
BEGIN
    IF OLD.selling_price <> NEW.selling_price THEN
        INSERT INTO product_price_logs (
            product_id,
            old_selling_price,
            new_selling_price
        )
        VALUES (
            OLD.product_id,
            OLD.selling_price,
            NEW.selling_price
        );
    END IF;
END //

DELIMITER ;

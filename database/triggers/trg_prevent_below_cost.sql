
DELIMITER //

CREATE TRIGGER trg_prevent_below_cost
BEFORE INSERT ON products
FOR EACH ROW
BEGIN
    IF NEW.selling_price < NEW.purchase_price THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Selling price cannot be lower than purchase price';
    END IF;
END //

DELIMITER ;

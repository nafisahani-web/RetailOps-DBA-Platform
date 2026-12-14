
CREATE TABLE `payments` (
    `payment_id` BIGINT NOT NULL AUTO_INCREMENT,
    `order_id` BIGINT NOT NULL,
    `payment_date` DATETIME DEFAULT CURRENT_TIMESTAMP,
    `payment_method` VARCHAR(30) NOT NULL,
    `amount` DECIMAL(15,2) NOT NULL,
    `payment_status` VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    PRIMARY KEY (`payment_id`),
    KEY `fk_payments_orders` (`order_id`),
    CONSTRAINT `fk_payments_orders`
        FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
    CONSTRAINT `payments_chk_1` CHECK (`amount` > 0)
) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_0900_ai_ci;

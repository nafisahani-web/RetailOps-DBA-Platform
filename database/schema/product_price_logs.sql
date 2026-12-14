
CREATE TABLE `product_price_logs` (
    `log_id` BIGINT NOT NULL AUTO_INCREMENT,
    `product_id` BIGINT NOT NULL,
    `old_selling_price` DECIMAL(15,2) NOT NULL,
    `new_selling_price` DECIMAL(15,2) NOT NULL,
    `changed_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`log_id`),
    KEY `fk_price_log_product` (`product_id`),
    CONSTRAINT `fk_price_log_product`
        FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`)
) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_0900_ai_ci;

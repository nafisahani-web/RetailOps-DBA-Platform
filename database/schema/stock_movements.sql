
CREATE TABLE `stock_movements` (
    `movement_id` BIGINT NOT NULL AUTO_INCREMENT,
    `product_id` BIGINT NOT NULL,
    `warehouse_id` BIGINT NOT NULL,
    `movement_type` VARCHAR(30) NOT NULL,
    `quantity` INT NOT NULL,
    `movement_date` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `notes` VARCHAR(255) DEFAULT NULL,
    PRIMARY KEY (`movement_id`),
    KEY `fk_stock_movements_products` (`product_id`),
    KEY `fk_stock_movements_warehouses` (`warehouse_id`),
    CONSTRAINT `fk_stock_movements_products`
        FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`),
    CONSTRAINT `fk_stock_movements_warehouses`
        FOREIGN KEY (`warehouse_id`) REFERENCES `warehouses` (`warehouse_id`),
    CONSTRAINT `stock_movements_chk_1`
        CHECK (`movement_type` IN ('IN', 'OUT', 'ADJUSTMENT')),
    CONSTRAINT `stock_movements_chk_2` CHECK (`quantity` > 0)
) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_0900_ai_ci;

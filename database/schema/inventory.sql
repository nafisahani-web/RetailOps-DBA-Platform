
CREATE TABLE `inventory` (
    `inventory_id` BIGINT NOT NULL AUTO_INCREMENT,
    `product_id` BIGINT NOT NULL,
    `warehouse_id` BIGINT NOT NULL,
    `quantity` INT NOT NULL DEFAULT 0,
    `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`inventory_id`),
    UNIQUE KEY `uq_inventory_product_warehouse` (`product_id`, `warehouse_id`),
    KEY `fk_inventory_warehouses` (`warehouse_id`),
    CONSTRAINT `fk_inventory_products`
        FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`),
    CONSTRAINT `fk_inventory_warehouses`
        FOREIGN KEY (`warehouse_id`) REFERENCES `warehouses` (`warehouse_id`),
    CONSTRAINT `inventory_chk_1` CHECK (`quantity` >= 0)
) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_0900_ai_ci;


CREATE TABLE `products` (
    `product_id` BIGINT NOT NULL AUTO_INCREMENT,
    `category_id` BIGINT NOT NULL,
    `supplier_id` BIGINT NOT NULL,
    `sku` VARCHAR(50) NOT NULL,
    `product_name` VARCHAR(150) NOT NULL,
    `description` TEXT,
    `purchase_price` DECIMAL(15,2) NOT NULL,
    `selling_price` DECIMAL(15,2) NOT NULL,
    `status` ENUM('ACTIVE','INACTIVE') NOT NULL DEFAULT 'ACTIVE',
    `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`product_id`),
    UNIQUE KEY `sku` (`sku`),
    KEY `fk_products_categories` (`category_id`),
    KEY `fk_products_suppliers` (`supplier_id`),
    KEY `idx_products_selling_price` (`selling_price`),
    CONSTRAINT `fk_products_categories`
        FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`),
    CONSTRAINT `fk_products_suppliers`
        FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`supplier_id`),
    CONSTRAINT `products_chk_1` CHECK (`purchase_price` >= 0),
    CONSTRAINT `products_chk_2` CHECK (`selling_price` >= 0)
) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_0900_ai_ci;

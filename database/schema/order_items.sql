
CREATE TABLE `order_items` (
    `order_item_id` BIGINT NOT NULL AUTO_INCREMENT,
    `order_id` BIGINT NOT NULL,
    `product_id` BIGINT NOT NULL,
    `quantity` INT NOT NULL,
    `unit_price` DECIMAL(15,2) NOT NULL,
    `subtotal` DECIMAL(15,2) NOT NULL,
    PRIMARY KEY (`order_item_id`),
    KEY `fk_order_items_orders` (`order_id`),
    KEY `fk_order_items_products` (`product_id`),
    CONSTRAINT `fk_order_items_orders`
        FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
    CONSTRAINT `fk_order_items_products`
        FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`),
    CONSTRAINT `chk_order_items_subtotal`
        CHECK (`subtotal` = (`quantity` * `unit_price`)),
    CONSTRAINT `order_items_chk_1` CHECK (`quantity` > 0),
    CONSTRAINT `order_items_chk_2` CHECK (`unit_price` >= 0),
    CONSTRAINT `order_items_chk_3` CHECK (`subtotal` >= 0)
) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_0900_ai_ci;


CREATE OR REPLACE VIEW vw_product_inventory AS
SELECT
    p.product_id,
    p.product_name,
    c.category_name,
    w.warehouse_name,
    i.quantity,
    p.purchase_price,
    p.selling_price
FROM products p
JOIN categories c
    ON p.category_id = c.category_id
JOIN inventory i
    ON p.product_id = i.product_id
JOIN warehouses w
    ON i.warehouse_id = w.warehouse_id;

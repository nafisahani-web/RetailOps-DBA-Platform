
CREATE OR REPLACE VIEW vw_inventory_valuation AS
SELECT
    p.product_id,
    p.product_name,
    w.warehouse_name,
    i.quantity,
    p.purchase_price,
    (i.quantity * p.purchase_price) AS inventory_value
FROM products p
JOIN inventory i
    ON p.product_id = i.product_id
JOIN warehouses w
    ON i.warehouse_id = w.warehouse_id;

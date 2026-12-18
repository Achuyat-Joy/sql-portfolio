SELECT p.product_id, p.product_name, p.category
FROM products p
WHERE NOT EXISTS (
    SELECT 1
    FROM order_items oi
    INNER JOIN orders o
        ON oi.order_id = o.order_id
    WHERE oi.product_id = p.product_id
      AND o.status = 'Completed'
);


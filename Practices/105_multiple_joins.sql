SELECT 
    p.product_id, 
    p.product_name, 
    p.category,
    SUM(oi.quantity) AS `Total unit sold`,
    SUM(oi.quantity * oi.unit_price) AS `Total revenue`
FROM products p
INNER JOIN order_items oi
    ON p.product_id = oi.product_id
INNER JOIN orders o
    ON o.order_id = oi.order_id
WHERE o.status = 'Completed'
GROUP BY p.product_id, p.product_name, p.category
ORDER BY `Total revenue` desc;
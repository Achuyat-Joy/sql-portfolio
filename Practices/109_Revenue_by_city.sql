SELECT c.city, 
SUM(oi.quantity * oi.unit_price) as total_revenue,
SUM(oi.quantity) as total_orders,
count(distinct p.category) as unique_customers
FROM customers AS c
INNER JOIN orders o
	ON c.customer_id = o.customer_id
INNER JOIN order_items oi
	ON oi.order_id = o.order_id
INNER JOIN products p
	ON oi.product_id = p.product_id
WHERE o.status = 'Completed'
GROUP BY c.city
ORDER BY total_revenue desc;
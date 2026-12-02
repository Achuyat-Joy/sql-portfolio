SELECT c.customer_id, c.customer_name, 
count(distinct p.category) as `number of distinct categories purchased`
FROM customers AS c
INNER JOIN orders o
	ON c.customer_id = o.customer_id
INNER JOIN order_items oi
	ON oi.order_id = o.order_id
INNER JOIN products p
	ON oi.product_id = p.product_id
WHERE o.status = 'Completed'
GROUP BY c.customer_id
HAVING count(distinct p.category)>1;
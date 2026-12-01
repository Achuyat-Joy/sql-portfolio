SELECT c.customer_id, c.customer_name, c.city
FROM customers AS c
LEFT JOIN orders AS o
	ON c.customer_id = o.customer_id
WHERE o.order_id is null;
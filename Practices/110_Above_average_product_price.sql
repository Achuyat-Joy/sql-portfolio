SELECT product_id, product_name, unit_price
FROM products
WHERE unit_price > (SELECT avg(unit_price) FROM products)
ORDER BY unit_price desc;
WITH CustomerSpending AS (
    -- Step 1: Calculate total completed spending per customer
    SELECT 
        c.customer_id,
        c.customer_name,
        SUM(oi.quantity * oi.unit_price) AS total_spending
    FROM customers c
    JOIN orders o 
        ON c.customer_id = o.customer_id
    JOIN order_items oi 
        ON o.order_id = oi.order_id
    WHERE o.status = 'Completed'
    GROUP BY c.customer_id, c.customer_name
),
SpendingBenchmark AS (
    -- Step 2: Compute the average across customer-level totals
    SELECT 
        customer_id,
        customer_name,
        total_spending,
        AVG(total_spending) OVER() AS avg_customer_spending
    FROM CustomerSpending
)
-- Step 3: Filter for customers above the benchmark and sort
SELECT 
    customer_id,
    customer_name,
    total_spending
FROM SpendingBenchmark
WHERE total_spending > avg_customer_spending
ORDER BY total_spending DESC;
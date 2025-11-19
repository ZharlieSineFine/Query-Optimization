-- Unoptimized: For each item, check if it has the customer's highest freight cost.
EXPLAIN ANALYZE
WITH active_customers AS (
    -- Get the top 100 customers who made the most number of orders
    SELECT c.customer_account_id
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    GROUP BY c.customer_account_id
    ORDER BY COUNT(o.order_id) DESC
    LIMIT 100
)
-- Find the item with the highest freight_value for each of these top 100 customers
SELECT c.customer_account_id, si.order_id, si.freight_value
FROM shipping_items si
JOIN orders o ON si.order_id = o.order_id
JOIN customers c ON o.customer_id = c.customer_id
WHERE c.customer_account_id IN (SELECT customer_account_id FROM active_customers)
    AND si.freight_value = (
        -- Executes for each item and match with the max freight value for each top customer
        SELECT MAX(si2.freight_value)
        FROM shipping_items si2
        JOIN orders o2 ON si2.order_id = o2.order_id
        JOIN customers c2 ON o2.customer_id = c2.customer_id
        WHERE c2.customer_account_id = c.customer_account_id
    )
ORDER BY si.freight_value DESC;
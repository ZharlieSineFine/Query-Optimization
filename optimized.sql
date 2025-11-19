-- Optimized: Match each top customer with their highest freight cost order using lateral join.
EXPLAIN ANALYZE
WITH active_customers AS (
    -- Get the top 100 customers who made the most number of orders
    SELECT c.customer_account_id
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    GROUP BY c.customer_account_id
    ORDER BY COUNT(o.order_id) DESC
    LIMIT 100)
-- Rank each top 100 customer's items and keep all max values including the ties
-- and use LATERAL join to match with the customers
SELECT ac.customer_account_id, top_items.order_id, top_items.freight_value
FROM active_customers ac
LEFT JOIN LATERAL (
    -- Find all items for each one customer from the top 100 and rank them by freight_value
    SELECT si.order_id, si.freight_value,
           -- All ties for max freight value will get a rank of '1'
        RANK() OVER (ORDER BY si.freight_value DESC) AS freight_rank
    FROM shipping_items si
    JOIN orders o ON si.order_id = o.order_id
    JOIN customers c ON o.customer_id = c.customer_id
    WHERE c.customer_account_id = ac.customer_account_id -- The correlation
) AS top_items ON TRUE
WHERE top_items.freight_rank = 1
ORDER BY top_items.freight_value DESC;
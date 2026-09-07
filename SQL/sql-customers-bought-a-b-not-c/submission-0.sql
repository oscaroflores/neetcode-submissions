-- Write your query below
SELECT c.customer_id, c.customer_name
FROM customers c 
JOIN (
    SELECT o.customer_id
    FROM orders o
    GROUP BY o.customer_id
    HAVING COUNT(CASE WHEN o.product_name = 'A' THEN 1 END) > 0
    AND COUNT(CASE WHEN o.product_name = 'B' THEN 1 END) > 0
    AND COUNT(CASE WHEN o.product_name = 'C' THEN 1 END) = 0
) o
ON c.customer_id = o.customer_id
ORDER BY c.customer_name;
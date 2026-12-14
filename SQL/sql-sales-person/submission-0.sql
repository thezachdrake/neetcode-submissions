-- Write your query below
SELECT sp.name
FROM sales_person sp
LEFT JOIN (
    SELECT o.sales_id, c.name
    FROM orders o
    LEFT JOIN company c
    ON o.com_id = c.com_id
    WHERE c.name = 'CRIMSON'
) as cp
ON cp.sales_id=sp.sales_id
WHERE cp.name IS NULL
ORDER BY sp.name;

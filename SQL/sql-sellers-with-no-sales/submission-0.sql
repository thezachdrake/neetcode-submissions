-- Write your query below
SELECT s.seller_name
FROM seller s
LEFT JOIN (
    SELECT order_id, seller_id
    FROM orders
    WHERE EXTRACT(year from sale_date) = '2020'
) o
ON s.seller_id = o.seller_id
WHERE o.order_id IS NULL
ORDER BY s.seller_name
SELECT c.customer_id,
       c.full_name,
       c.email,
       o.order_id,
       o.order_date,
       o.status AS order_status,
       COALESCE(pay.status, 'no_payment') AS payment_status,
       COUNT(oi.product_id) AS items_count
FROM customers c
INNER JOIN orders o ON o.customer_id = c.customer_id
LEFT JOIN payments pay ON pay.order_id = o.order_id
LEFT JOIN order_items oi ON oi.order_id = o.order_id
GROUP BY c.customer_id, c.full_name, c.email, o.order_id, o.order_date, o.status, pay.status
ORDER BY o.order_date DESC;
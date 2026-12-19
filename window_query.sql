SELECT customer_id,
       order_id,
       order_date,
       total_amount,
       ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY total_amount DESC) AS rn,
       RANK()       OVER (PARTITION BY customer_id ORDER BY total_amount DESC) AS rnk,
       SUM(total_amount) OVER (PARTITION BY customer_id ORDER BY order_date
                               ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_total,
       LAG(total_amount) OVER (PARTITION BY customer_id ORDER BY order_date) AS prev_order_amount
FROM orders
ORDER BY customer_id, order_date;
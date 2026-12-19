EXPLAIN ANALYZE
WITH sales AS (
    SELECT oi.product_id,
           SUM(oi.quantity * oi.unit_price) AS revenue,
           SUM(oi.quantity) AS units_sold
    FROM order_items oi
    JOIN orders o ON o.order_id = oi.order_id
    WHERE o.order_date >= now() - INTERVAL '90 days'
      AND o.status IN ('paid','shipped','delivered')
    GROUP BY oi.product_id
),
filtered AS (
    SELECT product_id, revenue, units_sold
    FROM sales
    WHERE units_sold >= 2
)
SELECT p.name, f.revenue, f.units_sold
FROM filtered f
JOIN products p ON p.product_id = f.product_id
ORDER BY f.revenue DESC
LIMIT 5;

CREATE INDEX idx_orders_date_status ON orders(order_date, status);
CREATE INDEX idx_order_items_order_product ON order_items(order_id, product_id);
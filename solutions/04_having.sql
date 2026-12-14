-- Find customers with at least two paid orders.
SELECT customer_id,COUNT(*) FROM orders WHERE status='paid' GROUP BY customer_id HAVING COUNT(*)>=2 ORDER BY customer_id;

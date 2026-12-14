-- Find the previous paid order amount per customer.
SELECT id,LAG(amount) OVER(PARTITION BY customer_id ORDER BY order_date,id) FROM orders WHERE status='paid' ORDER BY id;

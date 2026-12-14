-- Compute running paid revenue by day.
WITH d AS (SELECT order_date,SUM(amount) total FROM orders WHERE status='paid' GROUP BY order_date) SELECT order_date,SUM(total) OVER(ORDER BY order_date ROWS UNBOUNDED PRECEDING) FROM d ORDER BY order_date;

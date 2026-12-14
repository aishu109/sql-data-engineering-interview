-- Calculate three-row moving average of daily paid revenue.
WITH d AS (SELECT order_date,SUM(amount) total FROM orders WHERE status='paid' GROUP BY order_date) SELECT order_date,ROUND(AVG(total) OVER(ORDER BY order_date ROWS BETWEEN 2 PRECEDING AND CURRENT ROW),2) FROM d ORDER BY order_date;

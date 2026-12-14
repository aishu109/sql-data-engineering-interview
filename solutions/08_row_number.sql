-- Find latest order per customer, deterministic for ties.
WITH r AS (SELECT id,customer_id,ROW_NUMBER() OVER(PARTITION BY customer_id ORDER BY order_date DESC,id DESC) AS rn FROM orders) SELECT customer_id,id FROM r WHERE rn=1 ORDER BY customer_id;

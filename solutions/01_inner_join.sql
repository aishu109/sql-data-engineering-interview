-- Return every paid order with its customer name.
SELECT o.id,c.name FROM orders o JOIN customers c ON o.customer_id=c.id WHERE o.status='paid' ORDER BY o.id;

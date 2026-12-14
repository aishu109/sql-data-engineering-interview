-- Show paid totals for all customers, replacing missing totals with zero.
SELECT c.id,COALESCE(SUM(o.amount),0) FROM customers c LEFT JOIN orders o ON o.customer_id=c.id AND o.status='paid' GROUP BY c.id ORDER BY c.id;

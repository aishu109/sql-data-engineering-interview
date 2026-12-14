-- Classify orders of amount >= 200 as high value.
SELECT id,CASE WHEN amount>=200 THEN 'high' ELSE 'standard' END FROM orders ORDER BY id;

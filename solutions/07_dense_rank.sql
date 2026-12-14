-- Find second highest distinct paid amount, including ties.
WITH r AS (SELECT id,amount,DENSE_RANK() OVER(ORDER BY amount DESC) AS rn FROM orders WHERE status='paid') SELECT id,amount FROM r WHERE rn=2 ORDER BY id;

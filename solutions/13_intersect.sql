-- Find batch IDs present in both source and target.
SELECT batch FROM source_batches INTERSECT SELECT batch FROM target_batches ORDER BY batch;

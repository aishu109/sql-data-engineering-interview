-- Keep latest ingestion per business event ID.
WITH r AS (SELECT *,ROW_NUMBER() OVER(PARTITION BY business_id ORDER BY ingest_ts DESC,event_id DESC) rn FROM events) SELECT business_id,event_id FROM r WHERE rn=1 ORDER BY business_id;

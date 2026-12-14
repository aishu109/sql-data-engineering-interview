-- Find events ingested more than 60 minutes late.
SELECT event_id FROM events WHERE unixepoch(ingest_ts)-unixepoch(event_ts)>3600 ORDER BY event_id;

-- Postgres. Raw landing tables: columns stay TEXT so dirty data loads without errors.
-- Cleaning happens in views (03_cleaning_views.sql), never in the raw tables.
DROP TABLE IF EXISTS raw_crm_leads, raw_web_visits, raw_call_tracking CASCADE;

CREATE TABLE raw_crm_leads (
  crm_id TEXT, full_name TEXT, email TEXT, phone TEXT,
  consent TEXT, status TEXT, created_at TEXT
);
CREATE TABLE raw_web_visits (
  visit_id TEXT, email TEXT, phone TEXT, page TEXT,
  visited_at TEXT, form_submitted TEXT
);
CREATE TABLE raw_call_tracking (
  call_id TEXT, phone TEXT, duration_sec TEXT, called_at TEXT, campaign TEXT
);

-- Load the CSVs with psql from the repo root:
-- \copy raw_crm_leads FROM 'data/crm_leads.csv' CSV HEADER
-- \copy raw_web_visits FROM 'data/web_visits.csv' CSV HEADER
-- \copy raw_call_tracking FROM 'data/call_tracking.csv' CSV HEADER

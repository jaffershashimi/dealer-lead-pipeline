-- Postgres. Cleaning views. Rules: lowercase and trim email, empty email -> NULL,
-- phone -> last 10 digits only, text flags -> integers.

CREATE OR REPLACE VIEW clean_crm AS
SELECT
  crm_id::int AS crm_id,
  full_name,
  NULLIF(LOWER(TRIM(email)), '') AS email,
  NULLIF(RIGHT(REGEXP_REPLACE(COALESCE(phone, ''), '\D', '', 'g'), 10), '') AS phone,
  consent::int AS consent,
  LOWER(TRIM(status)) AS status,
  created_at::date AS created_at
FROM raw_crm_leads;

CREATE OR REPLACE VIEW clean_web AS
SELECT
  visit_id::int AS visit_id,
  NULLIF(LOWER(TRIM(email)), '') AS email,
  NULLIF(RIGHT(REGEXP_REPLACE(COALESCE(phone, ''), '\D', '', 'g'), 10), '') AS phone,
  page,
  visited_at::date AS visited_at,
  form_submitted::int AS form_submitted
FROM raw_web_visits;

CREATE OR REPLACE VIEW clean_calls AS
SELECT
  call_id::int AS call_id,
  NULLIF(RIGHT(REGEXP_REPLACE(COALESCE(phone, ''), '\D', '', 'g'), 10), '') AS phone,
  duration_sec::int AS duration_sec,
  called_at::date AS called_at,
  campaign
FROM raw_call_tracking;

-- One row per person in the CRM: duplicates (same email or same phone) collapse
-- to the earliest record. Consent is the lowest value seen, so one "no" wins.
CREATE OR REPLACE VIEW crm_people AS
SELECT DISTINCT ON (COALESCE(email, phone))
  crm_id, full_name, email, phone,
  MIN(consent) OVER (PARTITION BY COALESCE(email, phone)) AS consent,
  status, created_at
FROM clean_crm
ORDER BY COALESCE(email, phone), created_at, crm_id;

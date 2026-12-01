-- Postgres. Match people across the three sources, then flag hot leads.
-- Match rule: same clean email OR same 10-digit phone.

-- Q1. Duplicate CRM records
SELECT COALESCE(email, phone) AS person_key, COUNT(*) AS copies
FROM clean_crm GROUP BY COALESCE(email, phone) HAVING COUNT(*) > 1;

-- Q2. Activity per CRM person across all sources
CREATE OR REPLACE VIEW person_activity AS
SELECT
  p.crm_id, p.full_name, p.email, p.phone, p.consent, p.status,
  (SELECT COUNT(*) FROM clean_web w
     WHERE (w.email IS NOT NULL AND w.email = p.email)
        OR (w.phone IS NOT NULL AND w.phone = p.phone)) AS web_visits,
  (SELECT COALESCE(MAX(w.form_submitted), 0) FROM clean_web w
     WHERE (w.email IS NOT NULL AND w.email = p.email)
        OR (w.phone IS NOT NULL AND w.phone = p.phone)) AS submitted_form,
  (SELECT COALESCE(MAX(c.duration_sec), 0) FROM clean_calls c
     WHERE c.phone IS NOT NULL AND c.phone = p.phone) AS longest_call_sec
FROM crm_people p;

-- Q3. Web or call activity with no CRM match (new people to add to the CRM)
SELECT 'web' AS source, w.visit_id AS id, w.email, w.phone
FROM clean_web w
WHERE NOT EXISTS (SELECT 1 FROM crm_people p
  WHERE (w.email IS NOT NULL AND w.email = p.email)
     OR (w.phone IS NOT NULL AND w.phone = p.phone))
UNION ALL
SELECT 'call', c.call_id, NULL, c.phone
FROM clean_calls c
WHERE NOT EXISTS (SELECT 1 FROM crm_people p WHERE c.phone = p.phone);

-- Q4. Hot leads: consent, still open, and at least one strong signal
-- (submitted a form, OR call of 3+ minutes, OR 2+ web visits).
CREATE OR REPLACE VIEW hot_leads AS
SELECT crm_id, full_name, email, phone, web_visits, submitted_form, longest_call_sec
FROM person_activity
WHERE consent = 1
  AND status = 'open'
  AND (submitted_form = 1 OR longest_call_sec >= 180 OR web_visits >= 2);

SELECT * FROM hot_leads ORDER BY crm_id;

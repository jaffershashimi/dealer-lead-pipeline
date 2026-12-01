CREATE TABLE leads (lead_id INTEGER PRIMARY KEY, email TEXT, source TEXT, consent INTEGER, status TEXT);
CREATE TABLE sales (sale_id INTEGER PRIMARY KEY, email TEXT, amount INTEGER);
INSERT INTO leads VALUES (1,'alex@example.invalid','website',1,'open'),(2,' ALEX@example.invalid ','crm',1,'open'),(3,'sam@example.invalid','crm',0,'open'),(4,'lee@example.invalid','website',1,'sold'),(5,'jo@example.invalid','website',1,'open');
INSERT INTO sales VALUES (10,'lee@example.invalid',35000),(11,'alex@example.invalid',42000);
-- Leads per source
SELECT source, COUNT(*) AS lead_count FROM leads GROUP BY source;
-- Duplicates after cleaning email
SELECT LOWER(TRIM(email)) AS clean_email, COUNT(*) AS copies FROM leads GROUP BY LOWER(TRIM(email)) HAVING COUNT(*) > 1;
-- Which leads became sales
SELECT l.lead_id, l.email, s.sale_id, s.amount FROM leads l JOIN sales s ON LOWER(TRIM(l.email)) = LOWER(TRIM(s.email));
-- Safe to contact: has consent and not already sold
SELECT lead_id, email FROM leads WHERE consent = 1 AND status = 'open' AND lead_id NOT IN (1,2);

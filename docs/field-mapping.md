# Field Mapping

How each source field maps to the cleaned views. All data is synthetic.

## CRM leads (`data/crm_leads.csv` -> `raw_crm_leads` -> `clean_crm`)
| Source field | Clean field | Rule |
|---|---|---|
| crm_id | crm_id (int) | cast to integer |
| full_name | full_name | unchanged |
| email | email | trim, lowercase, empty -> NULL |
| phone | phone | keep digits only, last 10 digits, empty -> NULL |
| consent | consent (int) | 1 = may contact, 0 = do not contact |
| status | status | trim, lowercase (`open`, `sold`) |
| created_at | created_at (date) | cast to date |

## Website visits (`data/web_visits.csv` -> `raw_web_visits` -> `clean_web`)
| Source field | Clean field | Rule |
|---|---|---|
| visit_id | visit_id (int) | cast to integer |
| email | email | trim, lowercase, empty -> NULL |
| phone | phone | digits only, last 10, empty -> NULL |
| page | page | unchanged |
| visited_at | visited_at (date) | cast to date |
| form_submitted | form_submitted (int) | 1 = submitted a form |

## Call tracking (`data/call_tracking.csv` -> `raw_call_tracking` -> `clean_calls`)
| Source field | Clean field | Rule |
|---|---|---|
| call_id | call_id (int) | cast to integer |
| phone | phone | digits only, last 10, empty -> NULL |
| duration_sec | duration_sec (int) | cast to integer |
| called_at | called_at (date) | cast to date |
| campaign | campaign | unchanged |

## Matching rule across sources
Two records are the same person when the clean emails match, or the 10-digit phones match. The CRM is the anchor: duplicates collapse to the earliest record, and the lowest consent value wins (one "0" blocks contact).

## Hot lead rule
Consent = 1, status = `open`, and at least one of: submitted a form, a call of 180 seconds or more, or 2 or more web visits.

## Known gaps
- A person with a different email AND a different phone in each source will not match.
- Records with no email and no phone cannot be matched at all.

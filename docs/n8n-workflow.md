# n8n Workflow

Status: first version built and tested (Dec 1, 2026). The full pipeline below is still planned.

## Built: Lead Safe-to-Contact Check
File: `workflows/lead-safe-to-contact.json` (import it into n8n with Ctrl+V on the canvas).

1. **Manual trigger**: press Execute workflow to simulate a new lead arriving.
2. **Edit Fields**: writes one fake lead (`full_name`, `email`, `consent`). `consent` is a Number so the next step can compare it exactly.
3. **If**: both conditions must pass (AND): `consent` equals 1, and `email` is not empty.
   - **true**: safe to contact.
   - **false**: not safe, or missing data. Goes to review, not silently dropped.

Tested with three fake leads:

| Lead | consent | email | Result |
|------|---------|-------|--------|
| Alex Sample | 1 | present | true |
| Sam Example | 0 | present | false (no consent) |
| Jo Placeholder | 1 | blank | false (no email) |

Not built yet: the true and false branches are not connected to anything.

## Still planned
1. **Trigger**: a schedule (for example every 15 minutes).
2. **Read**: nodes read the three CSV sheets (CRM leads, web visits, call tracking).
3. **Check**: reject rows where both email and phone are empty. Rejected rows go to a "bad rows" sheet, not the database.
4. **Load**: a Postgres node inserts rows into `raw_crm_leads`, `raw_web_visits`, `raw_call_tracking`.
5. **Query**: run `SELECT * FROM hot_leads`.
6. **Alert**: post each new hot lead to a Zapier webhook (see `zapier-alert.md`).

## Rules
- Credentials live in n8n's credential store, never in this repo.
- Test with the synthetic files in `data/` only.
- Log every failure in `docs/problem-log.md`.

# n8n Workflow Plan

Status: planned, not built yet. Nothing here has been run in n8n.

## Flow
1. **Trigger**: manual at first, then a schedule (for example every 15 minutes).
2. **Read**: three nodes read the CSV sheets (CRM leads, web visits, call tracking).
3. **Check**: an IF node per source rejects rows where both email and phone are empty. Rejected rows go to a "bad rows" sheet, not the database.
4. **Load**: a Postgres node inserts rows into `raw_crm_leads`, `raw_web_visits`, `raw_call_tracking`. Raw tables stay TEXT, so dirty data does not fail the load.
5. **Query**: a Postgres node runs `SELECT * FROM hot_leads`.
6. **Write**: hot leads are written to a `hot_leads_sent` table with a timestamp so the same lead is not alerted twice.
7. **Alert**: an HTTP Request node posts each new hot lead to the Zapier webhook (see `zapier-alert.md`).

## Rules
- Credentials live in n8n's credential store, never in this repo.
- Test with the synthetic files in `data/` only.
- Log every failure in `docs/problem-log.md`.

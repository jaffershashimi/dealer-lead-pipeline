# Zapier Alert

Status: first version built and tested (Dec 1, 2026). Connecting it to n8n is still planned.

## Built: Hot Lead Email Alert (practice)
1. **Trigger**: Google Sheets, "New Spreadsheet Row" on a sheet named `hot_leads`. It fires once per new row. Existing rows do not fire again.
2. **Action**: Gmail, "Send Email" to my own address. The subject and body use fields from the trigger (first name, last name, phone, vehicle interest, web visits, calls).

Why a two-step Zap on Google Sheets: the Zapier free plan allows a trigger plus one action, and webhook steps are a premium feature on that plan. Sheets and Gmail are standard apps.

Sheet columns: `first_name, last_name, phone, vehicle_interest, web_visits, calls`. Row 1 holds the column names, which Zapier uses as field names.

## Tested
- Added a fake lead row (Kim Testcase). One email arrived in about two minutes.
- Zap run history showed one run, for Kim only. The earlier Alex emails were from the Test step during setup, not from a live run.
- Fixed the subject line spacing so the name reads "Alex Sample", not "AlexSample".

## Not built yet
- n8n writing hot leads into the sheet automatically. Today the rows are added by hand.
- A webhook trigger, which would need a paid Zapier plan.

## Rules
- Fake data only. Alerts go to my own inbox, never to a real salesperson.
- No private links or keys in this repo.

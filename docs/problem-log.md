# Problem Log

One entry per problem: what broke, what I tried, what fixed it, what I learned.

| Date | What broke | What fixed it | What I learned |
|------|------------|---------------|----------------|
| Dec 1, 2026 | Said the `/users` API page started with `{` (one record). It starts with `[` (a list of records). | Pasted the first lines of the page and saw `[` then `{`. | `[` means a list of records and `{` means one record. A workflow treats them differently: many rows versus one row. |
| Dec 1, 2026 | Miscounted how deep `company.name` sits in the JSON (said 4 boxes, it is 2). | Used the rule: number of dots in the path plus 1. | Paths like `address.geo.lat` are how n8n finds a value, so depth has to be right. |
| Dec 1, 2026 | Thought a workflow should add data when an API returns `{}` for a missing record. | Corrected: a workflow should skip, log, or alert, and never invent data. | Handle empty responses on purpose so the workflow does not crash or create bad records. |
| Dec 1, 2026 | Setup script failed with "table already exists" because it ran twice. | Added DROP TABLE IF EXISTS at the top so the script can be re-run safely. | Scripts should be safe to run more than once. |
| Dec 1, 2026 | Read consent = 0 as "opted in." It means the person did not opt in. | Re-ran SELECT on the consent column and matched each value to a person. | Consent flags are a compliance issue. Check what 0 and 1 mean before filtering. |
| Dec 1, 2026 | Mixed up sale_id 11 (Alex's sale) with lead_id 1 (Alex's lead). | Looked at both tables side by side. The JOIN matches on cleaned email, not on ID numbers. | IDs in different tables mean different things. Match on a shared, cleaned field. |
| Dec 1, 2026 | The duplicate query returned nothing because one email had capital letters and extra spaces. | Wrapped the email in LOWER(TRIM(email)) before grouping. | Clean data before comparing it, or duplicates stay hidden. |
| Dec 1, 2026 | In n8n, a lead with consent = 0 went to the true branch. | Clicked Execute step inside the Edit Fields panel to refresh its output, then ran the workflow again. Sam then went to false. | New values must be executed before downstream nodes see them. Check a node's Output before trusting a result. |
| Dec 1, 2026 | Zapier test email subject read "AlexSample" with no spaces. | Added a space after the colon and between the first and last name fields, then re-tested. | When inserting merge fields, the spaces between them are your job. |
| Dec 1, 2026 | Planned a webhook trigger, but webhooks are a premium Zapier feature on the free plan. | Redesigned as a Google Sheets new-row trigger plus a Gmail action, which uses standard apps. | Check plan limits before designing around a feature. |
| Dec 1, 2026 | Saw extra emails for a lead and thought the Zap re-sent it. | Checked Zap run history: one run, for the new row only. The extra emails came from the Test step during setup. | A test run and a live run are different. Check run history to see what really fired. |

# Problem Log

One entry per problem: what broke, what I tried, what fixed it, what I learned.

| Date | What broke | What fixed it | What I learned |
|------|------------|---------------|----------------|
| Dec 1, 2026 | Said the `/users` API page started with `{` (one record). It starts with `[` (a list of records). | Pasted the first lines of the page and saw `[` then `{`. | `[` means a list of records and `{` means one record. A workflow treats them differently: many rows versus one row. |
| Dec 1, 2026 | Miscounted how deep `company.name` sits in the JSON (said 4 boxes, it is 2). | Used the rule: number of dots in the path plus 1. | Paths like `address.geo.lat` are how n8n finds a value, so depth has to be right. |
| Dec 1, 2026 | Thought a workflow should add data when an API returns `{}` for a missing record. | Corrected: a workflow should skip, log, or alert, and never invent data. | Handle empty responses on purpose so the workflow does not crash or create bad records. |

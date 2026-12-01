# Prompts for Claude Chat

Paste one prompt at a time into Claude chat. Use synthetic data from `data/` only. Never paste real customer data, credentials, API keys or employer material.

When you finish a milestone, come back to the Claude Code session and report it (see `docs/progress.md`).

## 1. API and JSON basics (10 points)
```
I am a beginner learning APIs and JSON for a practice project. Explain in plain language what an API and a JSON object are. Then give me a small hands-on exercise: call a free public API that needs no key, read the JSON response, and pull out three fields. Check my work step by step. Tell me when I have it right.
```

## 2. SQL basics (20 points)
```
I am learning SQL with a practice database. I have a leads table and a sales table. Teach me GROUP BY, finding duplicates after cleaning emails with LOWER and TRIM, JOIN, and a consent filter. Give me one exercise at a time, wait for my answer, then correct me. Start easy. Do not give answers until I try.
```

## 3. n8n workflow (30 points)
```
I am building my first n8n workflow for a practice project with synthetic data. Walk me through it one step at a time: read a CSV file, check each row (reject rows with no email and no phone), and load the good rows into a Postgres table. Ask me what I see on screen after each step. If something breaks, help me diagnose it before moving on.
```

## 4. Zapier alert (15 points)
```
I have an n8n workflow that finds hot leads. Help me set up a Zapier zap that catches a webhook and sends an email. Walk me through it step by step, then show me how to send a test payload from n8n to the zap. Use fake data only and send the test email to myself.
```

## 5. Field mapping document (15 points)
```
Here is my draft field mapping for three data sources (CRM leads, website visits, call tracking). [paste docs/field-mapping.md] Review it like a data integration lead. What is unclear, what is missing, and what could break when real data arrives? Ask me questions before suggesting changes.
```

## 6. Problem log (10 points)
```
Help me write a good problem log entry. Here is what broke: [describe]. Here is what I tried: [describe]. Here is what fixed it: [describe]. Turn it into one short table row with these columns: Date | What broke | What fixed it | What I learned. Keep it plain and honest.
```

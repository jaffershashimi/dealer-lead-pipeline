# Dealer Lead Pipeline

A practice project that mirrors a dealership data integration: pull customer data from separate systems, clean it, match the same person across systems, query it with SQL, and alert a salesperson.

Status: in progress, started Nov 30, 2026. Built hands-on with AI guidance (Claude). All data is synthetic. No real customer data, credentials, or employer material is used anywhere in this repo.

## Goal
Three fake sources (CRM leads, website visits, call tracking) with duplicate records, mixed phone formats, and missing emails. Clean them, match people across sources, filter by consent, and flag hot leads for a salesperson.

## Planned flow
Fake data (3 sheets) -> n8n workflow (read, check, load) -> Postgres tables and cleaning views -> SQL questions -> n8n writes hot leads -> Zapier email alert

## Progress
Meter: 0% (see docs/progress.md). Due Dec 1, 2026, night.

- [ ] API and JSON basics
- [ ] SQL basics (GROUP BY, duplicates, JOIN, consent filter)
- [ ] n8n workflow
- [ ] Zapier alert
- [ ] Field mapping document
- [ ] Problem log kept as I go

## Repo layout
- data/ : synthetic CSVs for the three sources
- sql/ : practice queries, schema, cleaning views, matching and hot-lead queries
- docs/field-mapping.md : how each source field maps to the clean views
- docs/n8n-workflow.md and docs/zapier-alert.md : planned workflow and alert (not built yet)
- docs/problem-log.md : what broke and how I fixed it
- docs/progress.md : weighted progress meter
- docs/claude-chat-prompts.md : prompts to use in Claude chat for each milestone

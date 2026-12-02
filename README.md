# Dealer Lead Pipeline

A practice project that mirrors a dealership data integration: pull customer data from separate systems, clean it, match the same person across systems, query it with SQL, and alert a salesperson.

Status: in progress, started Nov 30, 2026. Built hands-on with AI guidance (Claude). All data is synthetic. No real customer data, credentials, or employer material is used anywhere in this repo.

## Goal
Three fake sources (CRM leads, website visits, call tracking) with duplicate records, mixed phone formats, and missing emails. Clean them, match people across sources, filter by consent, and flag hot leads for a salesperson.

## Planned flow
Fake data (3 sheets) -> n8n workflow (read, check, load) -> Postgres tables and cleaning views -> SQL questions -> n8n writes hot leads -> Zapier email alert

## Diagrams
What is built and what is planned:

![Pipeline overview](images/1-pipeline-overview.svg)

The n8n decision workflow and its three test leads:

![n8n workflow](images/2-n8n-workflow.svg)

The Zapier alert:

![Zapier alert](images/3-zapier-alert.svg)

## Progress
- [x] API and JSON basics
- [x] SQL basics (GROUP BY, duplicates, JOIN, consent filter)
- [x] n8n workflow, first version (consent and email check on a test lead). Reading the CSVs and loading rows are still to come
- [x] Zapier alert, first version (new row in a sheet sends an email to me). Connecting it to n8n is still to come
- [ ] Field mapping document
- [ ] Problem log kept as I go

## About the SQL
`sql/01_basics.sql` is the beginner practice set. The SQL in `02_schema.sql` through `04_match_and_hot_leads.sql` was drafted with Claude. I am working through it step by step and have not yet run it end to end.

## Repo layout
- data/ : synthetic CSVs for the three sources
- sql/ : practice queries, schema, cleaning views, matching and hot-lead queries
- docs/field-mapping.md : how each source field maps to the clean views
- images/ : diagrams of what is built
- workflows/ : exported n8n workflow (importable JSON)
- docs/n8n-workflow.md : what is built and what is still planned
- docs/zapier-alert.md : the Zap that is built, how it was tested, and what is still planned
- docs/problem-log.md : what broke and how I fixed it

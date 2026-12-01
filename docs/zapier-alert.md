# Zapier Alert Plan

Status: planned, not built yet. Nothing here has been run in Zapier.

## Zap
1. **Trigger**: Webhooks by Zapier, "Catch Hook". Zapier gives a unique URL. Keep that URL private and out of this repo.
2. **Action**: Email by Zapier, "Send Outbound Email" to the salesperson.

## Payload n8n sends
```json
{
  "crm_id": 1,
  "full_name": "Alex Sample",
  "email": "alex@example.invalid",
  "phone": "5550100101",
  "web_visits": 2,
  "submitted_form": 1,
  "longest_call_sec": 240
}
```

## Email template
Subject: `Hot lead: {{full_name}}`
Body: `{{full_name}} has {{web_visits}} web visits, form submitted: {{submitted_form}}, longest call: {{longest_call_sec}} seconds. Contact: {{email}} / {{phone}}.`

## Test plan
Use the synthetic payload above and send to a test inbox, never a real salesperson, until the flow is checked.

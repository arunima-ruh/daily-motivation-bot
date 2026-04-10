# 04 — Triggers

## Conversational Triggers

✅ **Enabled**

The agent responds to direct messages and questions:
- "Show my recent quotes"
- "What was yesterday's quote?"
- "Show all wisdom quotes"

## Scheduled Triggers

| ID | Description | Schedule | Timezone | Workflow |
|----|-------------|----------|----------|----------|
| `daily-quote` | Daily motivational quote delivery | `0 4 * * *` | Asia/Kolkata | `workflows/main.yaml` |

**Human-readable schedule:** Every day at 10:00 AM IST (4:00 AM UTC)

## Heartbeat Monitors

❌ **Not configured**

No periodic health checks or monitoring enabled.

## Webhook Triggers

❌ **Not configured**

No external webhooks configured.

## Trigger Summary

- **Conversational:** Yes
- **Scheduled:** 1
- **Heartbeat:** 0
- **Webhook:** 0

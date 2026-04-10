# 06 — Workflow

## Workflow Diagram

```
┌─────────────────────────────────────────────────────────────────┐
│                    Daily Quote Workflow                          │
│                                                                  │
│  ┌────────────────┐                                             │
│  │  10:00 AM IST  │ ← [Cron Trigger]                            │
│  │  (Daily)       │                                              │
│  └────────┬───────┘                                              │
│           │                                                       │
│           ▼                                                       │
│  ┌─────────────────────┐                                         │
│  │ Provision Schema    │ ← [Auto]                                │
│  │ (data-writer)       │                                         │
│  └──────────┬──────────┘                                         │
│             │                                                     │
│             ▼                                                     │
│  ┌─────────────────────┐                                         │
│  │ Fetch Quote         │ ← [Auto]                                │
│  │ (quote-fetcher)     │                                         │
│  │ - WebSearch         │                                         │
│  │ - Parse & Store     │                                         │
│  └──────────┬──────────┘                                         │
│             │                                                     │
│             ▼                                                     │
│  ┌─────────────────────┐                                         │
│  │ Send to Telegram    │ ← [Auto]                                │
│  │ (telegram-sender)   │                                         │
│  │ - Format message    │                                         │
│  │ - Deliver via bot   │                                         │
│  └──────────┬──────────┘                                         │
│             │                                                     │
│             ▼                                                     │
│        ┌────────┐                                                │
│        │  Done  │                                                 │
│        └────────┘                                                 │
│                                                                  │
│  On-Demand (via chat):                                           │
│  ┌─────────────────────┐                                         │
│  │ User asks question  │                                         │
│  └──────────┬──────────┘                                         │
│             │                                                     │
│             ▼                                                     │
│  ┌─────────────────────┐                                         │
│  │ Query History       │ ← [Auto]                                │
│  │ (result-query)      │                                         │
│  │ - Read database     │                                         │
│  │ - Format results    │                                         │
│  └──────────┬──────────┘                                         │
│             │                                                     │
│             ▼                                                     │
│  ┌─────────────────────┐                                         │
│  │ Reply to user       │                                         │
│  └─────────────────────┘                                         │
└─────────────────────────────────────────────────────────────────┘
```

## Exception Handling

| Failure Point | Action | Fallback |
|---------------|--------|----------|
| Database unreachable | Log warning, continue | Quote still delivers (no history tracking) |
| WebSearch fails | Retry with broader query | Use fallback quote list |
| Telegram delivery fails | Retry once after 5 minutes | Log error, skip |

## Workflow Summary

- **Phases:** 3 (Provision → Fetch → Deliver)
- **Total Steps:** 3
- **Auto Steps:** 3
- **HiTL Steps:** 0
- **Approval Gates:** 0

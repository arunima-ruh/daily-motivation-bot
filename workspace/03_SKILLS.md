# 03 — Skills

## Skill Inventory

| Skill ID | Name | Mode | Risk | Invocable |
|----------|------|------|------|-----------|
| `data-writer` | Data Writer | Auto | Low | No |
| `quote-fetcher` | Quote Fetcher | Auto | Low | No |
| `telegram-sender` | Telegram Sender | Auto | Low | No |
| `result-query` | Result Query | Auto | Low | **Yes** |

## Execution Modes

### Auto (4 skills)

Skills that run automatically without human approval:
- `data-writer` — Database operations with safety guards
- `quote-fetcher` — Web search for quotes
- `telegram-sender` — Telegram message delivery
- `result-query` — User-invocable queries for quote history

### HiTL (0 skills)

No skills require human-in-the-loop approval.

## User-Invocable Skills

### result-query

**Purpose:** Query stored quote history

**User can ask:**
- "Show my recent quotes"
- "What was yesterday's quote?"
- "Show all wisdom quotes"

**Mode:** Auto (no approval needed)

## Skill Dependencies

```
data-writer
  └── quote-fetcher
       └── telegram-sender

result-query (standalone, user-invocable)
```

## Skill Summary

- **Total Skills:** 4
- **Auto Skills:** 4
- **HiTL Skills:** 0
- **User-Invocable:** 1

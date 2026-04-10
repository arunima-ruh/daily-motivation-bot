# 02 — Rules

## Custom Agent Rules

| # | Rule | Severity | Category |
|---|------|----------|----------|
| 1 | Always provision database schema before first write | ERROR | Data Safety |
| 2 | Never repeat quotes within 30 days | WARN | Content Quality |
| 3 | Always include author attribution | ERROR | Content Quality |
| 4 | Format Telegram messages with emoji and markdown | WARN | UX |
| 5 | Rotate categories by day of week | INFO | Content Variety |

## Inherited Organization Rules

| # | Rule | Severity | Category | From |
|---|------|----------|----------|------|
| 1 | Never expose raw stack traces to users | ERROR | Security | Org Default |
| 2 | All database writes through data_writer.py | ERROR | Data Safety | Org Default |
| 3 | No destructive SQL operations (DROP, DELETE, TRUNCATE) | ERROR | Data Safety | Org Default |

## Rule Summary

- **Custom Rules:** 5
- **Inherited Rules:** 3
- **Total Rules:** 8

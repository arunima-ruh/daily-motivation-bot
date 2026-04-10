---
name: data-writer
version: 1.0.0
description: "Writes and queries agent results via scripts/data_writer.py."
user-invocable: false
metadata:
  openclaw:
    always: true
    requires:
      bins: [python3]
      env: [PG_CONNECTION_STRING, ORG_ID, AGENT_ID]
---

# Data Writer

Handles all database operations with safety guards. Never call raw SQL — always use this skill.

## Provision (first run only)

```bash
python3 {baseDir}/scripts/data_writer.py provision
```

## Write to result_daily_quotes

```bash
python3 {baseDir}/scripts/data_writer.py write \
  --table result_daily_quotes \
  --conflict "sent_date" \
  --run-id "${RUN_ID}" \
  --records '[{"sent_date": "2026-04-10", "quote_text": "Believe you can...", "author": "Theodore Roosevelt", "category": "motivation"}]'
```

## Query result_daily_quotes

```bash
python3 {baseDir}/scripts/data_writer.py query \
  --table result_daily_quotes \
  --limit 10 \
  --order-by "computed_at DESC"
```

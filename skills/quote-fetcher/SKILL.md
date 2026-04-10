---
name: quote-fetcher
version: 1.0.0
description: "Searches the web for fresh motivational quotes using WebSearch, rotating through different categories daily"
user-invocable: false
metadata:
  openclaw:
    requires:
      bins: [bash, python3]
      env: []
---

# Quote Fetcher

Fetches a fresh motivational quote by searching the web. Rotates categories for variety.

## I/O Contract

- **Input:** None (self-contained)
- **Output:** `/tmp/quote-fetcher_${RUN_ID}.json`

```json
{
  "quote_text": "The only way to do great work is to love what you do.",
  "author": "Steve Jobs",
  "category": "success",
  "source_url": "https://example.com/quotes"
}
```

## Execution

```bash
{baseDir}/scripts/run.sh
```

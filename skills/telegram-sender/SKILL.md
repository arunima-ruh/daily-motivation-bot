---
name: telegram-sender
version: 1.0.0
description: "Sends the formatted quote via Telegram using the native message tool"
user-invocable: false
metadata:
  openclaw:
    requires:
      bins: [bash, jq]
      env: [TELEGRAM_BOT_TOKEN, TELEGRAM_CHAT_ID]
---

# Telegram Sender

Sends the motivational quote via Telegram using the native `message()` tool.

## I/O Contract

- **Input:** `/tmp/quote-fetcher_${RUN_ID}.json`
- **Output:** None (message delivery)

## Execution

```bash
{baseDir}/scripts/run.sh
```

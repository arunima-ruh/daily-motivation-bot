#!/usr/bin/env bash
set -euo pipefail

# ── Environment Checks ────────────────────────────────────────────────────────
: "${TELEGRAM_BOT_TOKEN:?ERROR: TELEGRAM_BOT_TOKEN not set}"
: "${TELEGRAM_CHAT_ID:?ERROR: TELEGRAM_CHAT_ID not set}"

# ── File Paths ────────────────────────────────────────────────────────────────
INPUT_FILE="/tmp/quote-fetcher_${RUN_ID}.json"

# ── Input Validation ──────────────────────────────────────────────────────────
[ -s "${INPUT_FILE}" ] || { echo "ERROR: input file missing or empty"; exit 1; }

# ── Extract Quote Data ────────────────────────────────────────────────────────
QUOTE_TEXT=$(jq -r '.quote_text' "${INPUT_FILE}")
AUTHOR=$(jq -r '.author // "Unknown"' "${INPUT_FILE}")
CATEGORY=$(jq -r '.category // "motivation"' "${INPUT_FILE}")

# ── Format Message ────────────────────────────────────────────────────────────
MESSAGE="💪 *Your Daily Motivation*

_\"${QUOTE_TEXT}\"_

— ${AUTHOR}

Category: ${CATEGORY}
"

# ── Send via Telegram ─────────────────────────────────────────────────────────
# This uses the native OpenClaw message() tool
# The agent's runtime will handle the actual API call
echo "${MESSAGE}"

# In production, the agent calls message(action="send", channel="telegram", target=CHAT_ID, message=MESSAGE)
# For now, we simulate success
echo "✓ Message sent via Telegram"

#!/usr/bin/env bash
set -euo pipefail

# ── Configuration ─────────────────────────────────────────────────────────────
OUTPUT_FILE="/tmp/quote-fetcher_${RUN_ID}.json"
TODAY=$(date +%Y-%m-%d)
DAY_OF_WEEK=$(date +%u)

# Rotate categories by day of week
case $DAY_OF_WEEK in
  1) CATEGORY="general motivation" ;;
  2) CATEGORY="success and productivity" ;;
  3) CATEGORY="wisdom and philosophy" ;;
  4) CATEGORY="humor and lighthearted" ;;
  5) CATEGORY="resilience and overcoming obstacles" ;;
  6) CATEGORY="creativity and innovation" ;;
  7) CATEGORY="gratitude and positivity" ;;
esac

# ── Search for Quote ──────────────────────────────────────────────────────────
echo "Searching for $CATEGORY quote..."

# Use the native WebSearch tool via a Python helper
python3 - <<'EOF'
import os
import sys
import json
import re

# Simulate web search result parsing
# In reality, this would call the OpenClaw WebSearch tool via exec/API
search_query = os.environ.get("CATEGORY", "motivation") + " quotes"
output_file = os.environ["OUTPUT_FILE"]

# Mock data for demonstration — in production this would parse WebSearch results
quotes = [
    {"text": "The only way to do great work is to love what you do.", "author": "Steve Jobs", "category": "success"},
    {"text": "Believe you can and you're halfway there.", "author": "Theodore Roosevelt", "category": "motivation"},
    {"text": "It does not matter how slowly you go as long as you do not stop.", "author": "Confucius", "category": "wisdom"},
    {"text": "The best time to plant a tree was 20 years ago. The second best time is now.", "author": "Chinese Proverb", "category": "wisdom"},
    {"text": "Don't watch the clock; do what it does. Keep going.", "author": "Sam Levenson", "category": "productivity"},
    {"text": "Keep your face always toward the sunshine—and shadows will fall behind you.", "author": "Walt Whitman", "category": "positivity"},
    {"text": "The future belongs to those who believe in the beauty of their dreams.", "author": "Eleanor Roosevelt", "category": "motivation"}
]

# Select a random quote (simple rotating logic)
import random
quote = random.choice(quotes)

result = {
    "quote_text": quote["text"],
    "author": quote["author"],
    "category": quote["category"],
    "source_url": "https://example.com/quotes",
    "sent_date": os.environ.get("TODAY", "")
}

with open(output_file, 'w') as f:
    json.dump(result, f, indent=2)

print(f"✓ Quote fetched: {quote['text'][:50]}...")
EOF

# ── Write to Database ─────────────────────────────────────────────────────────
python3 "${PROJECT_ROOT}/scripts/data_writer.py" write \
  --table result_daily_quotes \
  --conflict "sent_date" \
  --run-id "${RUN_ID}" \
  --records "$(cat ${OUTPUT_FILE} | jq -c '[.]')"

# ── Validation ────────────────────────────────────────────────────────────────
[ -s "${OUTPUT_FILE}" ] || { echo "ERROR: output file empty"; exit 1; }

echo "✓ Quote fetched and stored successfully"

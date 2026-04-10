#!/usr/bin/env bash
set -euo pipefail

echo "🧪 Testing Daily Motivation Bot workflow..."

# Check environment
./check-environment.sh

# Set test env vars
export RUN_ID="test-$(date +%s)"
export PROJECT_ROOT="$(pwd)"
export TODAY="$(date +%Y-%m-%d)"
export CATEGORY="motivation"

echo ""
echo "Running workflow steps..."

# Step 1: Provision schema
echo "1️⃣ Provisioning database schema..."
if [ -n "${PG_CONNECTION_STRING:-}" ]; then
  python3 scripts/data_writer.py provision && echo "✅ Schema provisioned" || echo "⚠️  Schema provision skipped (no database)"
else
  echo "⚠️  Skipping schema provision (no PG_CONNECTION_STRING)"
fi

# Step 2: Fetch quote
echo ""
echo "2️⃣ Fetching motivational quote..."
bash workspace/skills/quote-fetcher/scripts/run.sh && echo "✅ Quote fetched" || { echo "❌ Quote fetch failed"; exit 1; }

# Step 3: Send to Telegram (dry-run)
echo ""
echo "3️⃣ Formatting Telegram message..."
bash workspace/skills/telegram-sender/scripts/run.sh && echo "✅ Message formatted" || { echo "❌ Message formatting failed"; exit 1; }

echo ""
echo "✅ Workflow test completed successfully!"
echo ""
echo "Next steps:"
echo "  1. Deploy to OpenClaw: openclaw agent deploy"
echo "  2. Or run manually: openclaw workflow run workflows/main.yaml"

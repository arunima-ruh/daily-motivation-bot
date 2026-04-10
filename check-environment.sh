#!/usr/bin/env bash
set -euo pipefail

echo "🔍 Checking environment for Daily Motivation Bot..."

ERRORS=0

# Required environment variables
if [ -z "${TELEGRAM_BOT_TOKEN:-}" ]; then
  echo "❌ TELEGRAM_BOT_TOKEN not set"
  ERRORS=$((ERRORS + 1))
else
  echo "✅ TELEGRAM_BOT_TOKEN set"
fi

if [ -z "${TELEGRAM_CHAT_ID:-}" ]; then
  echo "❌ TELEGRAM_CHAT_ID not set"
  ERRORS=$((ERRORS + 1))
else
  echo "✅ TELEGRAM_CHAT_ID set"
fi

if [ -z "${TZ:-}" ]; then
  echo "⚠️  TZ not set (will use system default)"
else
  echo "✅ TZ set to ${TZ}"
fi

# Optional database variables
if [ -n "${PG_CONNECTION_STRING:-}" ]; then
  echo "✅ PG_CONNECTION_STRING set (database tracking enabled)"
else
  echo "⚠️  PG_CONNECTION_STRING not set (agent will work without quote history)"
fi

# Check Python
if ! command -v python3 &> /dev/null; then
  echo "❌ python3 not found"
  ERRORS=$((ERRORS + 1))
else
  echo "✅ python3 found: $(python3 --version)"
fi

# Check dependencies
if python3 -c "import psycopg2" 2>/dev/null; then
  echo "✅ psycopg2-binary installed"
else
  echo "⚠️  psycopg2-binary not installed (run ./install-dependencies.sh)"
fi

if python3 -c "import yaml" 2>/dev/null; then
  echo "✅ pyyaml installed"
else
  echo "⚠️  pyyaml not installed (run ./install-dependencies.sh)"
fi

echo ""
if [ $ERRORS -eq 0 ]; then
  echo "✅ Environment check passed! Ready to run."
  exit 0
else
  echo "❌ Environment check failed with $ERRORS error(s)."
  echo "See .env.example for required configuration."
  exit 1
fi

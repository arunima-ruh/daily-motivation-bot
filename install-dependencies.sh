#!/usr/bin/env bash
set -euo pipefail

echo "📦 Installing dependencies for Daily Motivation Bot..."

if ! command -v python3 &> /dev/null; then
  echo "❌ python3 not found. Please install Python 3.8+ first."
  exit 1
fi

echo "Installing Python dependencies..."
pip3 install -r requirements.txt

echo "✅ Dependencies installed successfully!"

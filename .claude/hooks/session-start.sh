#!/bin/bash
set -euo pipefail

# Only run in remote (web) environments
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

echo "==> Installing system dependencies..."
apt-get update -qq
apt-get install -y -qq \
  tesseract-ocr \
  libgl1 \
  libglib2.0-0 \
  libsm6 \
  libxrender1 \
  libxext6

echo "==> Installing Python dependencies..."
pip install --quiet -r "$CLAUDE_PROJECT_DIR/requirements.txt"

echo "==> Setup complete!"

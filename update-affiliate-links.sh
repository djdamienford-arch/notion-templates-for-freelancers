#!/bin/bash
# ============================================================
# Update Gumroad Affiliate Links
# ============================================================
# This script replaces all 'XXXXX' placeholders in index.html
# with your real Gumroad affiliate ID.
#
# Usage:
#   ./update-affiliate-links.sh YOUR_GUMROAD_AFFILIATE_ID
#
# Example:
#   ./update-affiliate-links.sh AbCdEf123
# ============================================================

set -euo pipefail

if [ $# -ne 1 ]; then
  echo "Usage: $0 YOUR_GUMROAD_AFFILIATE_ID"
  echo ""
  echo "Example: $0 AbCdEf123"
  echo ""
  echo "Your affiliate ID is the string after 'https://gumroad.com/a/'"
  echo "in your Gumroad affiliate links."
  exit 1
fi

AFFILIATE_ID="$1"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
INDEX_FILE="$SCRIPT_DIR/index.html"

if [ ! -f "$INDEX_FILE" ]; then
  echo "ERROR: index.html not found at $INDEX_FILE"
  exit 1
fi

# Count placeholders before replacement
PLACEHOLDER_COUNT=$(grep -c 'XXXXX' "$INDEX_FILE" || true)

if [ "$PLACEHOLDER_COUNT" -eq 0 ]; then
  echo "No 'XXXXX' placeholders found in index.html. Links may already be updated."
  exit 0
fi

# Replace all XXXXX with the real affiliate ID
sed -i '' "s/XXXXX/$AFFILIATE_ID/g" "$INDEX_FILE"

echo "✅ Updated $PLACEHOLDER_COUNT affiliate links in index.html"
echo "   Affiliate ID: $AFFILIATE_ID"
echo ""
echo "Next steps:"
echo "   1. Commit and push the changes:"
echo "      cd $SCRIPT_DIR"
echo "      git add index.html"
echo "      git commit -m \"Update affiliate links with real ID\""
echo "      git push"
echo ""
echo "   2. GitHub Pages will auto-deploy at:"
echo "      https://djdamienford-arch.github.io/notion-templates-for-freelancers/"

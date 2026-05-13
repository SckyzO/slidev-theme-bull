#!/usr/bin/env bash
set -euo pipefail

SLIDES="${SLIDES_FILE:-slides.md}"
OUTPUT="/workspace/output"
BASENAME=$(basename "$SLIDES" .md)

mkdir -p "$OUTPUT"

echo "━━━ Export PDF : $SLIDES ━━━"
npx slidev export "$SLIDES" \
  --format pdf \
  --output "$OUTPUT/${BASENAME}.pdf" \
  --timeout 60000

echo "━━━ Export PPTX : $SLIDES ━━━"
npx slidev export "$SLIDES" \
  --format pptx \
  --output "$OUTPUT/${BASENAME}.pptx" \
  --timeout 60000

echo ""
echo "✓  PDF  → $OUTPUT/${BASENAME}.pdf"
echo "✓  PPTX → $OUTPUT/${BASENAME}.pptx"

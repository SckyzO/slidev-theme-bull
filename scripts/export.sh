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

echo "━━━ Conversion PPTX via LibreOffice ━━━"
libreoffice --headless \
  --convert-to pptx:"Impress MS PowerPoint 2007 XML" \
  "$OUTPUT/${BASENAME}.pdf" \
  --outdir "$OUTPUT/"

echo ""
echo "✓  PDF  → $OUTPUT/${BASENAME}.pdf"
echo "✓  PPTX → $OUTPUT/${BASENAME}.pptx"

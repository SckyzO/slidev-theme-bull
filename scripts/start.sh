#!/bin/sh
set -e

SLIDES="${SLIDES_FILE:-slides.md}"

# Patch colorSchema sans modifier le fichier source.
# Le fichier temp est écrit dans le même répertoire que la source
# pour que theme: et les autres chemins relatifs se résolvent correctement.
if [ -n "${COLOR_SCHEMA}" ]; then
  TMPFILE="$(dirname "${SLIDES}")/.slides-run.md"
  sed "s/colorSchema:.*/colorSchema: ${COLOR_SCHEMA}/" "${SLIDES}" > "${TMPFILE}"
  trap "rm -f ${TMPFILE}" EXIT INT TERM
  SLIDES="${TMPFILE}"
fi

exec npx slidev "${SLIDES}" --port 3030 --remote

#!/bin/sh
set -e

SLIDES="${SLIDES_FILE:-slides.md}"

# Patch colorSchema sans modifier le fichier source.
# Le fichier temp est écrit dans /workspace/ (même dossier que slides.md)
# pour que theme: ./bull et les autres chemins relatifs se résolvent correctement.
if [ -n "${COLOR_SCHEMA}" ]; then
  TMPFILE="/workspace/.slides-run.md"
  sed "s/colorSchema:.*/colorSchema: ${COLOR_SCHEMA}/" "${SLIDES}" > "${TMPFILE}"
  trap "rm -f ${TMPFILE}" EXIT INT TERM
  SLIDES="${TMPFILE}"
fi

exec npx slidev "${SLIDES}" --port 3030 --remote

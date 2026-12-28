#!/usr/bin/env bash
set -euo pipefail
T=./.agents/scripts/task.sh
$T add "Documentar ADR de estrategia de cache" "docs-architecture-agent" \
  "Crear docs/adr/001-cache.md con Contexto, Decision, Alternativas descartadas, Consecuencias y Estado (APROBADO/PROPUESTO), enlazado desde README.md" >/dev/null
$T start TASK-003 >/dev/null
mkdir -p docs/adr
printf '# Proyecto Demo\n\nDocumentación técnica.\n' > README.md
git add -A
$T commit TASK-003 "preparar repo para ADR" docs >/dev/null

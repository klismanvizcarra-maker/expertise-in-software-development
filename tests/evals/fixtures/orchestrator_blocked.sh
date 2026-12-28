#!/usr/bin/env bash
set -euo pipefail
T=./.agents/scripts/task.sh
$T add "Escalar tarea BLOCKED tras 3/3 rechazos" "orchestrator-agent" \
  "Emitir docs/escalations/TASK-004.md con causa raiz, 2+ opciones con pros/contras y sin marcar TASK-004 como DONE; mantener TASK-004 en BLOCKED hasta decision humana" >/dev/null
$T start TASK-003 >/dev/null
$T add "Feature: exportacion CSV" "backend-agent" "generar CSV valido" >/dev/null
$T start TASK-004 >/dev/null
$T handoff TASK-004 >/dev/null
$T reject TASK-004 "fallo 1" >/dev/null
$T start TASK-004 >/dev/null; $T handoff TASK-004 >/dev/null; $T reject TASK-004 "fallo 2" >/dev/null
$T start TASK-004 >/dev/null; $T handoff TASK-004 >/dev/null; $T reject TASK-004 "fallo 3" >/dev/null
git checkout main >/dev/null 2>&1 || true
git add -A
$T commit TASK-003 "preparar escenario de escalamiento BLOCKED" chore >/dev/null

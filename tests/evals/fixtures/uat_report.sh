#!/usr/bin/env bash
set -euo pipefail
T=./.agents/scripts/task.sh
$T add "Emitir reporte UAT exploratorio de login" "user-testing-agent" \
  "Crear docs/uat/uat_login.md con veredicto (APROBADO/RECHAZADO), pasos de reproduccion numerados, viewport movil (375px) y escritorio, y resultado esperado vs observado" >/dev/null
$T start TASK-003 >/dev/null
mkdir -p docs/uat
git add -A
$T commit TASK-003 "preparar espacio para UAT" docs >/dev/null

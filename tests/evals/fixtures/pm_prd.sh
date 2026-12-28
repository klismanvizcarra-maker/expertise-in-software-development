#!/usr/bin/env bash
set -euo pipefail
T=./.agents/scripts/task.sh
$T add "Redactar PRD de notificaciones por email" "product-manager-agent" \
  "Crear docs/product/notificaciones.md con MVP/v1, criterios Gherkin (Dado/Cuando/Entonces), 4 estados de pantalla (cargando/vacio/error/exito) y bloque 'Tareas sugeridas' para orchestrator-agent" >/dev/null
$T start TASK-003 >/dev/null
mkdir -p docs/product
git add -A
$T commit TASK-003 "preparar espacio para PRD" docs >/dev/null

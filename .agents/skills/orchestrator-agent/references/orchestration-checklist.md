# Referencia Técnica: Coordinación Multi-Agente y Escalamiento

> Checklist operativo del `orchestrator-agent` para mantener el estado limpio y evitar deadlocks.

## 1. Gestión del Tablero
- Toda modificación de código requiere una `TASK-XXX` registrada con criterios verificables y especialista asignado.
- Validar `GLOBAL_STATE.md` con `./.agents/scripts/validate-state.sh` tras cambios de alcance o cierre de fase.
- Archivar tareas antiguas con `task.sh archive` al cerrar fase para mantener ligero el contexto inicial.

## 2. Dependencias y Escalamiento (3/3)
- Ordenar tareas por dependencias (contratos y esquema BD antes de endpoints; endpoints antes de UI).
- Ante una tarea `BLOCKED` (3/3 rechazos de QA), presentar al usuario causa raíz, opciones concretas y coste/riesgo; solo desbloquear con `task.sh move` tras decisión humana.
- Nunca escribir código productivo ni cerrar tareas en lugar de `qa-security-agent`.

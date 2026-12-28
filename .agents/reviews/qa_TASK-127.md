# Revisión de QA: TASK-127

- **Tarea**: TASK-127 (Mejorar cerebro: ampliar brain lint, reglas declarativas y detección de ámbitos muertos)
- **Revisor**: qa-security-agent
- **Fecha**: 2026-12-27
- **Veredicto**: APROBADO

## Verificaciones Realizadas

1. **Reglas declarativas (`.agents/brain/lint_rules.json`)**:
   - JSON válido (`python3 -m json.tool`) con reglas `LL-024`, `LL-021` (con `unless_file_contains` evitando falsos positivos en `resilience_checks.mjs`) y `LL-004`.
   - `./.agents/scripts/task.sh brain lint`: **0 violaciones**.
2. **Detección de ámbitos muertos en `brain doctor`**:
   - Verifica globs de lecciones `ACTIVO` contra `git ls-files` y emite `AVISO` si no casan con ningún archivo.
   - `./.agents/scripts/task.sh brain doctor`: **Cerebro sano**.
3. **Ranking por reincidencia en `brain search`**:
   - `task.sh brain search eval` prioriza `LL-017` (`x3`) y `LL-013` (`x1`) al inicio de los resultados.
4. **Tests**:
   - Añadido test de reglas declarativas de `brain lint` en `tests/test-scripts.sh`.

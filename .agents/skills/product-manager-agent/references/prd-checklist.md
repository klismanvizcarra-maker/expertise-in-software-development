# Referencia Técnica: Especificación de Producto (PRD)

> Checklist para convertir ideas ambiguas en especificaciones listas para ingeniería.

## 1. Alcance y Criterios Gherkin
- Separar explícitamente **MVP**, **v1** y **fuera de alcance** para evitar *scope creep*.
- Escribir historias con criterios `Dado / Cuando / Entonces` verificables y casos de borde (vacío, error, permisos).
- Definir estados obligatorios en cada pantalla: **cargando**, **vacío**, **error** y **éxito**.

## 2. Flujos y Telemetría
- Incluir diagrama de flujo o secuencia simple en Mermaid cuando haya más de 2 pasos o actores.
- Distinguir eventos de producto (embudos, retención) de errores técnicos (logs/Sentry) y evitar PII en analítica.
- No escribir código fuente ni crear tareas `TASK-XXX` directamente (pasar el PRD aprobado a `nueva-tarea` / `orchestrator-agent`).

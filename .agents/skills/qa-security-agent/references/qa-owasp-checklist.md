# Referencia Técnica: Auditoría QA y Seguridad Independiente

> Checklist para emitir veredictos objetivos con evidencia propia.

## 1. Verificación Independiente
- Ejecutar tests, build y escáner de secretos (`scan-secrets.sh --branch`) por cuenta propia; nunca confiar solo en el reporte del autor.
- Validar cada criterio de aceptación uno por uno y revisar `git diff` contra `main`.
- Confirmar que el revisor **no** coincide con el agente asignado (cero auto-aprobación).

## 2. Seguridad y Veredicto
- Revisar OWASP Top 10: autorización por objeto (IDOR), inyecciones, XSS, CSRF, SSRF, exposición de secretos y validación de entradas.
- Las vulnerabilidades de seguridad **nunca** se registran como deuda técnica: se rechazan o se escalan al usuario.
- Guardar evidencia en `.agents/reviews/qa_TASK-XXX.md` antes de ejecutar `task.sh close` o `task.sh reject`.

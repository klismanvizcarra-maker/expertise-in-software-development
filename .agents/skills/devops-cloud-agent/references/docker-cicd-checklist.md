# Referencia Técnica: CI/CD, Docker y Rollback

> Patrones de endurecimiento para contenedores, pipelines y despliegues seguros.

## 1. Dockerfile Multi-etapa

- Separar etapa de `builder` y etapa final mínima (`slim` o `alpine`).
- Ejecutar siempre con usuario no-root (`USER appuser`).
- Definir `HEALTHCHECK` contra `/healthz` o el endpoint de liveness del servicio.
- Usar `COPY --chown=...` y fijar versiones de imagen base (evitar `:latest` en producción).

## 2. Graceful Shutdown y Observabilidad

- Manejar `SIGTERM` y `SIGINT` para dejar de aceptar tráfico nuevo y cerrar pools de BD/colas antes de salir.
- Separar `/healthz` (proceso vivo) de `/readyz` (dependencias listas: BD, caché, colas).
- No exponer secretos en `ENV` ni `ARG` que queden en capas de imagen.

## 3. Pipeline y Rollback

- Fijar GitHub Actions por SHA de commit inmutable.
- Documentar comando exacto de rollback (tag/digest anterior o migración reversible).
- Verificar con prueba de humo post-despliegue antes de dar por cerrado el release.

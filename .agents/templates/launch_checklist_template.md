# Playbook de Lanzamiento Comercial (`launch-checklist.md`)

> Copiar a `docs/launch-checklist.md` y verificar cada punto **antes** de abrir el producto al público o cobrar al primer usuario.

## 1. Infraestructura, Dominio y Seguridad
- [ ] Dominio propio apuntando al servicio con HTTPS/TLS válido y redirección HTTP → HTTPS.
- [ ] Cabeceras de seguridad activas (`HSTS`, `X-Content-Type-Options`, `Content-Security-Policy` / `frame-ancestors`).
- [ ] Variables de entorno de producción verificadas; cero secretos en Git o en el bundle cliente.
- [ ] `task.sh doctor` y `scan-secrets.sh` en verde sobre el commit del release.

## 2. Base de Datos y Resiliencia
- [ ] Backups automáticos habilitados y **al menos una restauración probada** en un entorno temporal.
- [ ] Migraciones reversibles o compatibles (Expand/Contract) aplicadas sin pérdida de datos.
- [ ] Endpoints `/healthz` y `/readyz` monitorizados con alerta de caída y runbook de rollback.

## 3. Pagos y Correos Transaccionales
- [ ] Webhooks de Stripe/pasarela configurados en modo producción con verificación de firma e idempotencia.
- [ ] Prueba real (compra + cancelación/reembolso) verificada de extremo a extremo.
- [ ] Dominio de correo con **SPF**, **DKIM** y **DMARC** configurados; emails de bienvenida/recuperación entregándose fuera de spam.

## 4. Legal, Privacidad y Soporte
- [ ] Términos de uso, política de privacidad y aviso de cookies publicados en `docs/legal/` y enlazados en el footer.
- [ ] Flujo de exportación/borrado de cuenta (derecho al olvido) probado.
- [ ] Canal visible de soporte para usuarios y contacto de emergencias documentado.

## 5. Rollback y Día 1
- [ ] Tag de versión anterior identificado y comando exacto de rollback documentado en `README.md` o runbook.
- [ ] Prueba de humo post-despliegue ejecutada (`task.sh verify-ui <url>` o smoke test equivalente).

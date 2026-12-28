# Referencia Técnica: Auditoría de Licencias y Privacidad

> Checklist rápido para revisar dependencias OSS, PII y requisitos GDPR/CCPA/HIPAA.

## 1. Licencias Open Source
- Revisar dependencias directas y transitivas con herramientas de SCA/licencias antes del release.
- Identificar licencias copyleft fuertes (`GPL`, `AGPL`, `SSPL`) y escalar al usuario antes de distribuir.
- Mantener archivo de atribuciones (`THIRD_PARTY_NOTICES.md` o similar) actualizado.

## 2. Datos Personales (PII) y Privacidad
- Minimizar campos recolectados; redactar PII (`email`, `dni`, `teléfono`, tokens) en logs y trazas de error.
- Documentar base legal, retención y flujo verificable de exportación/borrado (derecho al olvido).
- Bloquear scripts de analítica/cookies no esenciales hasta obtener consentimiento explícito cuando aplique GDPR.

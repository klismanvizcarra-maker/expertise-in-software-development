# Referencia Técnica: Controles DevSecOps en CI/CD

> Checklist de seguridad en pipelines, dependencias, imágenes y supply chain.

## 1. Análisis Automatizado (SAST / SCA / Secretos)

- Ejecutar escaneo de secretos en pre-commit y PRs (bloquear ante credenciales expuestas).
- Integrar SCA (`trivy fs`, `npm audit --audit-level=high` o `pip-audit`) fallando el pipeline ante CVEs críticos sin mitigación documentada.
- Ejecutar SAST (Semgrep, CodeQL o equivalente) con reglas estrictas para el stack.

## 2. Imágenes y Supply Chain

- Escanear la imagen final (`trivy image --severity HIGH,CRITICAL --exit-code 1`).
- Generar SBOM (CycloneDX o SPDX) como artefacto del release.
- Firmar artefactos/imágenes en producción (ej. Cosign) y fijar GitHub Actions por SHA.

## 3. Excepciones y Gobierno

- Las vulnerabilidades reales **no** se registran como deuda técnica: se corrigen o se escalan al usuario.
- Toda excepción temporal por falso positivo requiere justificación, responsable y fecha de expiración.

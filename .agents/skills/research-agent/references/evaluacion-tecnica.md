# Evaluación Técnica de Proveedores, APIs y Librerías

> Guía de `research-agent` para comparar opciones técnicas (pagos, mapas, auth, LLMs, colas, hosting, SDKs) sin sesgo de marketing.

## 1. Matriz de Evaluación Técnica

| Criterio | Qué verificar | Fuente ideal (Nivel A) |
| :--- | :--- | :--- |
| **Cobertura regional** | Países, monedas, métodos locales y residencia de datos (ej. LATAM, EU/GDPR) | Documentación oficial / términos |
| **Precios por volumen** | Coste mensual estimado a escala **1×** (MVP) y **10×** (crecimiento), incluidos costes ocultos (egress, asientos, overages) | Página oficial de pricing |
| **Límites y cuotas** | Rate limits, tamaño de payload, SLA publicado y comportamiento ante picos | Docs de API / página de SLA |
| **Vendor lock-in y salida** | Estándares abiertos, portabilidad de datos, coste de migración y licencia (OSS vs comercial) | Términos / licencia / repo oficial |
| **DX y compatibilidad** | SDK oficial en el stack del proyecto, mantenibilidad (commits/releases recientes) y curva de adopción | Repo oficial / changelog |
| **Seguridad y cumplimiento** | Certificaciones (SOC 2, ISO 27001, PCI-DSS), webhooks firmados y controles de acceso | Trust center / docs de seguridad |

## 2. Reglas de Comparación
- Usar **escenario idéntico** para todas las opciones (ej. "50k peticiones/mes, 1 región, 3 desarrolladores") al comparar costes.
- Si una cifra de pricing tiene más de 6 meses o no especifica región/moneda, marcarla `[verificar vigencia]`.
- Resumir la recomendación como: **opción recomendada**, **alternativa** y **criterio de cambio** (qué evento obligaría a migrar).

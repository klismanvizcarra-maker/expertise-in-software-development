# Referencia Técnica: Pipelines ETL/ELT y Calidad de Datos

> Checklist para capas medallion, dbt, idempotencia y observabilidad de datos.

## 1. Arquitectura Medallion

- **Bronze (Raw)**: inmutable, particionado por fecha de ingesta y con metadatos de origen (`_ingested_at`, `_source`).
- **Silver (Staging/Clean)**: tipado estricto, deduplicado y con reglas de limpieza documentadas.
- **Gold (Marts)**: modelos dimensionales o agregados listos para consumo analítico con SLA definido.

## 2. Idempotencia y Backfills

- Toda carga incremental debe poder re-ejecutarse sin duplicar filas (`MERGE`/upsert por clave natural o reemplazo de partición).
- Soportar ventana de backfill parametrizable por fecha (`start_date`, `end_date`).
- Manejar esquemas cambiantes (evolución compatible o cuarentena de registros inválidos).

## 3. Calidad y Linaje

- Definir tests de `not_null`, `unique`, `accepted_values` y `relationships` en modelos clave.
- Alertar sobre frescura (freshness) y caídas anómalas de volumen.
- Documentar fuentes y dependencias en dbt/catálogo y mantener credenciales en variables de entorno.

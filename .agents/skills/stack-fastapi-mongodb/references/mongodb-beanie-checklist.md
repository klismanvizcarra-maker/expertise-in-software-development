# Referencia Técnica: FastAPI + MongoDB (Motor / Beanie)

> Checklist y patrones rápidos para evitar errores frecuentes al modelar, indexar y probar APIs con Motor y Beanie.

## 1. Lifespan e Inicialización de Beanie

- Crear el cliente `AsyncIOMotorClient` en el `lifespan` de FastAPI y cerrarlo al salir (`client.close()`).
- Llamar a `await init_beanie(database=client[settings.mongo_db], document_models=[...])` **antes** de aceptar tráfico HTTP.
- Si se desactivan `/docs` o `/openapi.json` en producción, usar `openapi_url=None` y `redoc_url=None` en `FastAPI(...)`.

## 2. Modelado de Documentos e Índices

- Declarar índices explícitos en `class Settings: indexes = [...]` (únicos, compuestos y TTL).
- Usar `PydanticObjectId` en rutas/DTOs de salida o serializar explícitamente con `str(doc.id)` para evitar `TypeError: ObjectId is not JSON serializable`.
- Guardar timestamps con `datetime.now(timezone.utc)` y comparar con tolerancia de milisegundos (BSON trunca microsegundos).
- Evitar embeddings sin límite: si un array puede crecer indefinidamente, extraerlo a una colección aparte con referencia.

## 3. Pruebas y Transacciones

- Usar `pytest-asyncio` con una base de datos efímera por test o limpieza explícita de colecciones en fixture.
- Las transacciones multi-documento (`start_session()`) requieren replica set (`--replSet rs0` en Docker Compose).
- Validar errores de unicidad (`DuplicateKeyError`) y mapearlos a HTTP `409 Conflict`.

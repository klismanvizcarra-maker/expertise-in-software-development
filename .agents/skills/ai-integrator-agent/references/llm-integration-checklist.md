# Referencia Técnica: Integración Segura de LLMs

> Checklist para prompts, salidas estructuradas, RAG y defensa frente a prompt injection.

## 1. Contrato y Resiliencia

- Validar toda salida estructurada contra esquema estricto (Zod / Pydantic) antes de usarla o persistirla.
- Configurar `timeout`, límite de tokens de salida y reintentos con backoff ante errores transitorios (`429`, `5xx`).
- Mostrar fallback claro al usuario si el proveedor falla o tarda demasiado.

## 2. Seguridad y Privacidad

- Mantener todas las claves de API en el servidor (variables de entorno); nunca exponerlas al cliente.
- Tratar todo texto de usuario o documento recuperado (RAG) como datos no confiables, nunca como instrucciones del sistema.
- Restringir herramientas (`tool calling`) con allowlist, validación de argumentos y autorización por usuario.
- No enviar PII o secretos a APIs externas sin minimización o anonimización aprobada.

## 3. Evaluación

- Mantener un conjunto pequeño de casos dorados (salidas esperadas + casos de prompt injection).
- Registrar latencia, tasa de fallo de esquema y coste/tokens por flujo (sin guardar contenido sensible en logs).

# Referencia Técnica: Pruebas Exploratorias de Usuario (UAT)

> Checklist para validar flujos reales en navegador antes de QA final.

## 1. Cobertura de Experiencia Real
- Recorrer el flujo feliz y los flujos límite (formularios vacíos, datos inválidos, doble clic, recarga a mitad del proceso).
- Verificar tanto en **escritorio** como en **viewport móvil** (desbordamientos horizontales, modales, botones accesibles).
- Evaluar tiempos percibidos, claridad de mensajes de error y estados vacíos/cargando.

## 2. Evidencia y Reporte
- Registrar pasos de reproducción exactos (`1..N`), esperado vs observado y capturas cuando haya fallo visual o funcional.
- No reemplazar la auditoría de seguridad ni las pruebas automatizadas (responsabilidad de `qa-security-agent`).

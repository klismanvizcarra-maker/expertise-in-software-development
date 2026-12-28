# Patrones UI/UX por Tipo de Pantalla

> Reglas prácticas para evitar errores típicos en los 4 flujos más comunes de producto.

## 1. Dashboard SaaS
- **Above the fold**: título claro, 3–4 KPIs máximos con `tabular-nums` (valor, variación, periodo) y 1 acción primaria.
- **Navegación estable**: sidebar colapsable en móvil a drawer; marcar ruta activa con contraste y `aria-current="page"`.
- **Estados**: skeleton con altura fija para evitar CLS cuando cargan gráficos o tablas; estado vacío con CTA guiado.

## 2. Checkout y Pagos
- **Fricción mínima**: resumen de pedido visible (sticky en desktop), subtotal/impuestos/total desglosados antes del botón final.
- **Claridad del botón**: indicar importe exacto (ej. `"Pagar €49.00"`) y estado `loading` que impida doble envío.
- **Confianza**: mostrar error recuperable junto al campo afectado, sin borrar datos ya introducidos; política de cancelación visible.

## 3. Formularios Largos / Wizards
- **Agrupación lógica**: pasos o secciones claras con indicador de progreso (`Paso 2 de 4`).
- **Validación progresiva**: validar `onBlur` (no en cada tecla al inicio) con mensaje accionable + icono junto al campo.
- **Persistencia**: conservar valores ante errores de red y advertir antes de salir con cambios sin guardar.

## 4. Tablas Densas de Datos
- **Alineación**: texto a la izquierda, números/moneda a la derecha con `tabular-nums`, estados como badges cortos (icono + texto).
- **Móvil (`375 px`)**: nunca romper el layout general; usar scroll horizontal contenido o vista de tarjetas compactas.
- **Operación**: encabezado sticky, filtros combinables con botón `"Limpiar filtros"`, paginación explícita y acciones de fila accesibles por teclado.

# Patrones de Calidad Visual y UX (Anti-Slop)

> Referencia práctica de `ui-ux-agent` para elevar el acabado visual y la usabilidad antes de entregar a `frontend-agent`.

## 1. Dirección Visual y Jerarquía
- **Evitar apariencia genérica**: nada de degradados neón/púrpura por defecto ni tarjetas anidadas con bordes y sombras pesadas en todos lados.
- **Un punto focal por vista**: una acción primaria clara (`--primary`), acciones secundarias en contorno o texto y acciones destructivas solo en `--danger`.
- **Escala tipográfica nítida**: máximo 2 familias (títulos/UI + mono para código/IDs); usar `font-variant-numeric: tabular-nums` en cifras, precios, KPIs y tablas.
- **Ritmo espacial consistente**: usar exclusivamente múltiplos de la escala de tokens (ej. 4 / 8 / 12 / 16 / 24 / 32 / 48 px) y buen aire entre secciones.

## 2. Matriz de Estados Obligatorios
| Elemento | Estados mínimos |
| :--- | :--- |
| **Botón / Link / Control** | `default`, `hover`, `:focus-visible`, `active`, `disabled`, `loading` (manteniendo ancho estable) |
| **Input / Formulario** | `default`, `focus-visible`, `error` (mensaje + icono, no solo borde rojo), `disabled`, `read-only` |
| **Pantalla / Sección** | `cargando` (skeleton con dimensiones reales, CLS < 0.1), `vacío` (con acción siguiente), `error` (con reintento), `éxito` |

## 3. Verificación Visual Real (Antes del Handoff)
- Inspeccionar en **claro y oscuro** y en **375 px / 768 px / 1280 px** (sin scroll horizontal ni textos truncados sin tooltip).
- Confirmar contraste real **≥ 4.5:1** en texto normal y **≥ 3:1** en texto grande e iconos/controles.
- Comprobar superficies oscuras en pizarra/carbón (ej. `#0f172a`, `#1e293b`), nunca negro puro (`#000000`).
- Confirmar soporte de `@media (prefers-reduced-motion: reduce)` en transiciones no esenciales.

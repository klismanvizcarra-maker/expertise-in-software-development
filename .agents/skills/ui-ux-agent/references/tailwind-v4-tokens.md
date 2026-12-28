# Receta Tailwind v4 `@theme` + Tema Oscuro

> Puente exacto entre `.agents/templates/tokens_template.css` y Tailwind CSS v4 (Next.js 15, React + Vite, Nuxt 3).

## 1. En `app/globals.css` (o `src/index.css`)

```css
@import "tailwindcss";

@theme inline {
  --color-bg-primary: var(--bg-primary);
  --color-bg-secondary: var(--bg-secondary);
  --color-bg-tertiary: var(--bg-tertiary);
  --color-surface: var(--bg-surface);
  --color-surface-hover: var(--bg-surface-hover);

  --color-text-primary: var(--text-primary);
  --color-text-secondary: var(--text-secondary);
  --color-text-tertiary: var(--text-tertiary);

  --color-border-light: var(--border-light);
  --color-border-medium: var(--border-medium);
  --color-border-focus: var(--border-focus);

  --color-primary: var(--primary);
  --color-primary-hover: var(--primary-hover);
  --color-primary-light: var(--primary-light);
  --color-success: var(--success);
  --color-warning: var(--warning);
  --color-danger: var(--danger);
  --color-info: var(--info);

  --font-sans: var(--font-sans);
  --font-mono: var(--font-mono);
}
```

## 2. Reglas de uso
- Importar primero `tokens.css` (con `:root` y `[data-theme="dark"]` / `body.dark-theme`) y luego mapear en `@theme inline`.
- Usar clases semánticas (`bg-bg-primary`, `text-text-primary`, `border-border-light`, `bg-primary`, `text-danger`) en lugar de paletas literales (`bg-slate-900`, `text-indigo-600`).
- Mantener `:focus-visible` y `@media (prefers-reduced-motion: reduce)` en la hoja base para cubrir toda la app.
- Usar `@custom-variant dark (&:where([data-theme="dark"], [data-theme="dark"] *));` si se combinan utilidades `dark:` con cambio manual de tema.

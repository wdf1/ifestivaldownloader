# Frontend — Contratos y Especificaciones

> Especificaciones de la capa de presentación.
> Todo componente nuevo se documenta aquí antes de implementarse.

---

## Índice

| Archivo | Descripción |
|---------|-------------|
| `pantallas.md` | Listado de pantallas, rutas y roles que las acceden |
| `componentes.md` | Catálogo de componentes y sus props esperadas |
| `design_tokens.md` | Colores, tipografías, espaciados (Design System) |
| `streaming.md` | Especificación de streaming / SSE (si aplica) |

---

## Convenciones

- Naming de componentes: `PascalCase.tsx`
- Selectores de Cypress: siempre `data-testid` (ver PBD-04)
- Rutas protegidas: validar sesión y rol antes de renderizar
- Estado global: React Context en `src/lib/auth.ts`
- Nunca lógica de negocio en componentes (ver PCC-05)
# Base de Datos — Diseño y DDL

> Diseño del modelo de datos del proyecto.
> Los DDL de referencia viven aquí. Las migraciones ejecutables viven en `/db/migrations/`.

---

## Índice

| Archivo | Descripción |
|---------|-------------|
| `erd.md` | Diagrama entidad-relación |
| `indices.md` | Índices, constraints y justificaciones |
| `tablas/<nombre>.sql` | DDL de referencia por tabla |

---

## Convenciones

- Una tabla = un archivo SQL en `tablas/`.
- Naming de tablas: `snake_case` en plural (ej. `usuarios`, `siniestros`).
- Toda tabla tiene: `id SERIAL PRIMARY KEY`, `created_at TIMESTAMP DEFAULT NOW()`.
- Borrado lógico: campo `active BOOLEAN DEFAULT TRUE`. Nunca borrado físico.
- Migraciones ejecutables: `/db/migrations/NNN_descripcion.sql`.

## Usuario de DB

- **Nombre**: `appusr`
- **Permisos**: SELECT, INSERT, UPDATE, DELETE — solo sobre tablas del proyecto.
- **Nunca**: SUPERUSER, CREATEDB, acceso a tablas de sistema.
- Ver PSE-06 en `docs/politicas-sdd.md`.
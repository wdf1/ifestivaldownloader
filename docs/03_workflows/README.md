# Workflows n8n — Diseño

> El diseño funcional de cada workflow vive aquí.
> Los JSON exportados (ejecutables) viven en `/n8n/workflows/`.
> Nunca construir un workflow en n8n sin diseño aprobado (PWF-02).

---

## Índice

| Archivo de diseño | Workflow n8n | JSON exportado | Estado |
|-------------------|-------------|----------------|--------|
| `<nombre>_design.md` | <nombre en n8n> | `n8n/workflows/<nombre>_v1.json` | ⬜ pendiente |

---

## Convenciones

- Naming de archivos de diseño: `<dominio>_<accion>_design.md`
- Naming de JSON exportados: `<dominio>_<accion>_v<N>.json`
- Toda modificación incompatible genera nueva versión (`_v2.json`), nunca sobreescribe.

## Template de archivo de diseño

Crear `<nombre>_design.md` con esta estructura:

```markdown
# Workflow: <Nombre>
**Versión**: v1
**Env var**: N8N_WEBHOOK_<NOMBRE>

## Propósito
Qué hace este workflow y por qué existe.

## Inputs (request body)
| Campo | Tipo | Requerido | Descripción |
|-------|------|-----------|-------------|

## Outputs (response body)
| Campo | Tipo | Descripción |
|-------|------|-------------|

## Lógica principal
Descripción paso a paso del flujo interno.

## Edge cases
| Situación | Comportamiento |
|-----------|---------------|

## Tablas DB afectadas
- `<tabla>`: SELECT / INSERT / UPDATE / DELETE
```
# Contratos — Agentes y Webhooks

> Los contratos son la fuente de verdad para la implementación.
> Ningún agente IA ni desarrollador implementa sin contrato aprobado (PCV-03).

---

## Índice

### Contratos de agentes IA

| Archivo | Agente | Estado |
|---------|--------|--------|
| `agente_<nombre>.json` | <descripción> | ⬜ pendiente |

### Contratos de webhooks n8n

| Archivo | Webhook | Env var | Estado |
|---------|---------|---------|--------|
| `webhook_usuarios_login.json` | Login de usuarios | `N8N_WEBHOOK_USUARIOS_LOGIN` | ⬜ pendiente |
| `webhook_<nombre>.json` | <descripción> | `N8N_WEBHOOK_<NOMBRE>` | ⬜ pendiente |

---

## Convenciones de naming

- Agentes: `agente_<nombre_en_snake_case>.json`
- Webhooks: `webhook_<dominio>_<accion>.json`

## Cómo crear un contrato nuevo

1. Copiar el template del SKILL-02 (`docs/skills/SKILL-02-project-sdd.md`).
2. Completar todos los campos requeridos.
3. Revisión y aprobación del arquitecto.
4. Agregar al índice de este README.
5. Registrar en `CHANGELOG.md`.
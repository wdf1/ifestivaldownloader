# Arquitectura del Sistema

**Estado**: ⬜ pendiente | 🔄 en progreso | ✅ aprobado
**Última actualización**: YYYY-MM-DD

---

## Diagrama de componentes

> Describir los bloques principales del sistema y sus relaciones.
> Puede ser texto estructurado, ASCII art o referencia a imagen en `/public/`.

```
[Cliente Next.js]
    │ encryptedFetch (AES-256-GCM)
    ▼
[API Routes — Next.js]  ← proxy seguro + validación JWT
    │
    ▼
[n8n Workflows]  ← lógica de negocio
    │
    ▼
[PostgreSQL]
```

## Stack tecnológico aplicado

> Referencia al blueprint base con adaptaciones específicas del proyecto.
> Ver `docs/project_master_blueprint.md` para el stack completo.

| Capa | Tecnología | Adaptación del proyecto |
|------|-----------|------------------------|
| Frontend | Next.js 16+ | <adaptación si aplica> |
| API Layer | Next.js API Routes | <adaptación si aplica> |
| Workflow Engine | n8n self-hosted | <adaptación si aplica> |
| Base de datos | PostgreSQL 15+ | <adaptación si aplica> |

## Principios arquitectónicos aplicados

- Zero-Trust API
- Stateless Frontend
- Separation of Concerns
- <otros específicos del proyecto>

## Decisiones arquitectónicas

> Referencias a ADRs que afectan esta arquitectura.

- ADR-001: Stack tecnológico base
- ADR-002: BDD con Gherkin en español
- <ADR-NNN>: <decisión>
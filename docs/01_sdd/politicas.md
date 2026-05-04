# Políticas del Sistema — <Nombre del Proyecto>

**Estado**: ⬜ pendiente | 🔄 en progreso | ✅ aprobado
**Última actualización**: YYYY-MM-DD

---

> Este archivo define las políticas específicas del proyecto.
> Las políticas globales de ProjectBase están en `docs/politicas-sdd.md`.

---

## Seguridad

- **Autenticación**: JWT + HttpOnly cookies (ver PSE-03)
- **Autorización**: RBAC con roles definidos en `src/constants/roles.ts`
- **Encriptación**: AES-256-GCM para payloads sensibles (ver PSE-02)
- **Roles del proyecto**: <listar roles específicos>

## Datos sensibles

| Dato | Clasificación | Tratamiento |
|------|--------------|-------------|
| <campo> | Sensible / Público | Encriptado / Hasheado / Texto plano |

## Agentes IA — restricciones específicas del proyecto

- <qué pueden hacer los agentes en este proyecto>
- <qué requiere aprobación humana obligatoria>

## Operaciones irreversibles

> Acciones que requieren confirmación explícita del usuario antes de ejecutarse.

- <operación>: requiere confirmación con <mecanismo>
- Eliminación lógica de registros: `active = false` (nunca borrado físico)

## Política de reintentos y fallback

- Si n8n no responde en <N> segundos → <comportamiento>
- Si DB no responde → <comportamiento>
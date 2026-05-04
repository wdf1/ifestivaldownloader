# Flujos del Sistema

**Estado**: ⬜ pendiente | 🔄 en progreso | ✅ aprobado
**Última actualización**: YYYY-MM-DD

---

> Cada flujo debe cubrir el happy path y los edge cases principales.
> Un flujo sin manejo de error no está completo (ver invariante SKILL-02).

---

## Flujo: <Nombre del Flujo>

**Trigger**: qué inicia este flujo (acción del usuario, evento del sistema, webhook)
**Actor principal**: quién lo ejecuta (rol de usuario o agente IA)

### Happy path

1. <Paso 1>
2. <Paso 2>
3. <Paso N>

### Edge cases

| Situación | Comportamiento esperado |
|-----------|------------------------|
| <qué falla o condición límite> | <qué debe pasar> |
| <otro caso> | <comportamiento> |

**Componentes involucrados**: `<componente>`, `<webhook n8n>`, `<tabla DB>`
**Escenario BDD asociado**: `docs/07_tests/bdd/<dominio>/<flujo>.feature`

---

<!-- Duplicar el bloque anterior por cada flujo adicional -->
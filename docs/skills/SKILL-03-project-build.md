---
name: project-build
description: Guía a desarrolladores y agentes IA en la implementación de features, generación de código, creación de workflows n8n, migraciones de base de datos y mantenimiento del CHANGELOG. Activar cuando el SDD esté aprobado y se comience a implementar, cuando se trabaje en src/, n8n/, db/, o .github/workflows/, cuando un agente IA genere código o artefactos, cuando se cree o modifique un workflow n8n, cuando se agregue una migración, o ante preguntas como "¿cómo implemento esta feature?", "¿qué hace el agente antes de escribir código?", "¿cómo registro este cambio?".
---

# SKILL-03 — Implementación (Desarrolladores + Agentes IA)

Este skill guía la implementación de features sobre la base de un SDD aprobado. Aplica tanto a desarrolladores humanos como a agentes IA (Gemini, Claude, ChatGPT) operando en Antigravity.

**Prerequisito obligatorio**: `docs/01_sdd/` completo y aprobado. Si no lo está → detener e ir a SKILL-02.

---

## Reglas de oro de la implementación

1. **Leer el contrato antes de escribir código.** Cada feature tiene un contrato en `docs/02_contracts/`. Si no existe → crearlo primero (SKILL-02), no improvisar.
2. **Una tarea, un branch.** `feature/<nombre-descriptivo>` desde `main`.
3. **CHANGELOG antes del merge.** Toda feature mergeada a `main` tiene su entrada en `CHANGELOG.md`.
4. **Los agentes IA anuncian sus cambios.** Todo artefacto generado por un agente se identifica con el prefijo `agent(<nombre>):` en el commit.
5. **Nunca commitear secrets.** `.env.local`, credenciales, tokens → solo en `.env.example` como placeholder.
6. **Migraciones son irreversibles en producción.** Todo `db/migrations/` se nombra con prefijo numérico y se documenta en `docs/05_database/`.

---

## Flujo de trabajo por feature

```
1. Leer tarea en docs/09_backlog/
        ↓
2. Verificar contrato en docs/02_contracts/
        ↓
3. Crear branch: git checkout -b feature/<nombre>
        ↓
4. Implementar (src/, n8n/, db/ según corresponda)
        ↓
5. Tests locales: npm run test
        ↓
6. Actualizar CHANGELOG.md (sección Unreleased)
        ↓
7. Pull Request → revisión → merge a main
        ↓
8. Si hubo decisión técnica nueva → ADR en docs/08_adr/
```

---

## Convenciones de implementación

### Código fuente (`src/`)

| Elemento | Convención |
|----------|-----------|
| Componentes | `PascalCase.tsx` — ej. `LoginScreen.tsx` |
| Utils / helpers | `camelCase.ts` — ej. `internalPost.ts` |
| API Routes | `/api/<recurso>/<acción>` — siempre POST |
| Variables de entorno | `UPPER_SNAKE_CASE` |
| Commits | `type(scope): descripción` — ej. `feat(auth): add JWT validation` |

### Workflows n8n (`n8n/workflows/`)

- Exportar desde n8n como JSON antes de commitear.
- Naming: `<dominio>_<accion>_v<N>.json` — ej. `usuarios_login_v1.json`
- El diseño funcional del workflow va en `docs/03_workflows/<nombre>_design.md`, no en el JSON.
- Las credenciales van en `n8n/credentials/<nombre>_template.json` **sin valores reales**.

### Migraciones (`db/migrations/`)

- Naming: `NNN_descripcion_snake_case.sql` — ej. `001_init_usuarios.sql`
- Cada migración tiene comentario de cabecera:
```sql
-- Migration: 001_init_usuarios
-- Date: YYYY-MM-DD
-- Author: <nombre o agent(nombre)>
-- Description: Crea tabla usuarios con campos base
```
- Si la migración afecta un índice o constraint, documentar en `docs/05_database/indices.md`.

---

## Reglas para agentes IA

Los agentes operan bajo estas reglas sin excepción:

### Qué puede hacer un agente

| Puede | Requiere aprobación humana |
|-------|---------------------------|
| Generar código alineado al contrato aprobado | Modificar un contrato existente |
| Crear archivos nuevos en `src/`, `n8n/`, `db/` | Borrar archivos existentes |
| Escribir en `CHANGELOG.md` (sección Unreleased) | Hacer releases o versionar |
| Proponer ADRs para revisión | Aprobar sus propios ADRs |
| Crear prompts en `docs/04_prompts/` | Modificar `docs/00_contexto/` o `docs/01_sdd/` |
| Exportar workflows n8n a `n8n/workflows/` | Modificar migraciones ya aplicadas en producción |

### Convención de commits de agentes

```bash
agent(claude): generate LoginScreen from contract auth_login_v1
agent(gemini): create n8n workflow usuarios_crear_v1
agent(chatgpt): draft migration 002_add_roles_table
```

### Checklist del agente antes de generar código

- [ ] ¿Leí el contrato correspondiente en `docs/02_contracts/`?
- [ ] ¿El código respeta los invariantes de `docs/01_sdd/politicas.md`?
- [ ] ¿El output está alineado al esquema definido en el contrato?
- [ ] ¿Actualicé `CHANGELOG.md` sección Unreleased?
- [ ] ¿Usé el commit format `agent(<nombre>):`?
- [ ] ¿Hay alguna decisión técnica que amerite un ADR?

---

## Mantenimiento del CHANGELOG

El CHANGELOG es la memoria operativa del proyecto. Su mantenimiento es obligatorio.

### Formato

```markdown
# Changelog

## [Unreleased]
### Added
- <Feature nueva>
### Changed
- <Modificación a algo existente>
### Fixed
- <Corrección de bug>
### Removed
- <Algo eliminado>

## [0.1.0] - YYYY-MM-DD
### Added
- Estructura inicial del repositorio desde ProjectBase template.
- Contexto del proyecto completado y aprobado.
- SDD v1 generado y aprobado.
```

### Reglas del CHANGELOG

- **Agentes IA** escriben en `Unreleased`. **Humanos** hacen el release y versionan.
- Las entradas describen **qué cambia para quien usa el sistema**, no cómo se implementó.
- Si la entrada referencia un ADR, incluir el número: `- Migración a PostgreSQL 15 (ver ADR-003).`
- Al hacer release: mover `Unreleased` a `[X.Y.Z] - YYYY-MM-DD` y crear nueva sección `Unreleased` vacía.

### Versionado semántico

| Tipo de cambio | Versión |
|----------------|---------|
| Breaking change o nueva fase mayor | `X+1.0.0` |
| Feature nueva sin romper compatibilidad | `X.Y+1.0` |
| Bug fix, ajuste menor, refactor | `X.Y.Z+1` |

---

## Setup del entorno de desarrollo

```bash
# 1. Clonar el repo
git clone <url-del-proyecto>
cd <nombre-del-proyecto>

# 2. Variables de entorno
cp .env.example .env.local
# Completar .env.local con valores reales (nunca commitear)

# 3. Instalar dependencias
npm install

# 4. Verificar salud
npm run dev
curl http://localhost:3000/api/health
# Esperado: { "ok": true }

# 5. Correr tests
npm run test
```

---

## Checklist de completitud de una fase

Antes de cerrar una fase del backlog:

- [ ] Todas las tareas de `docs/09_backlog/fase_<N>/tareas.md` completadas
- [ ] Tests pasando (`npm run test && npm run test:e2e`)
- [ ] CHANGELOG.md actualizado y versionado
- [ ] ADRs creados para decisiones tomadas durante la fase
- [ ] `.env.example` actualizado con nuevas variables
- [ ] Workflows n8n exportados a `n8n/workflows/`
- [ ] Migraciones documentadas en `docs/05_database/`
- [ ] Tag de versión en Git: `git tag v<X.Y.Z>`
- [ ] Mover fase a `docs/09_backlog/done/`

---

## Lo que este skill no hace

- No modifica `docs/00_contexto/` ni `docs/01_sdd/` (dominio del BA y el arquitecto).
- No aprueba contratos ni ADRs (requiere revisión humana).
- No ejecuta migraciones en producción directamente.
- No hace releases del CHANGELOG (eso es responsabilidad humana).
- No genera código sin contrato aprobado.

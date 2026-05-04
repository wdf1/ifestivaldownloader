# ProjectBase — Plantilla de Proyecto Estructurada

> *Framework de inicio para proyectos con arquitectura segura, workflows n8n e integración de agentes IA.*
> *Toda actualización relevante debe quedar registrada en `CHANGELOG.md`.*

---

## Principio Rector

**Un proyecto bien documentado antes de ser implementado es un proyecto que puede ser construido, auditado y evolucionado por cualquier agente o persona que llegue después.**

Este repositorio es una plantilla viva. No es solo código: es el contrato entre el negocio, la tecnología y los agentes IA que colaboran en la construcción. Cada carpeta tiene un propósito, cada archivo tiene un dueño, y cada decisión tiene su registro.

### Las tres reglas que nunca se rompen

1. **El contexto va primero.** Nada se implementa sin que `docs/00_contexto/` esté completo y aprobado.
2. **Las decisiones se registran.** Toda decisión arquitectónica relevante genera un ADR en `docs/08_adr/`. Toda modificación significativa genera una entrada en `CHANGELOG.md`.
3. **Los agentes no improvisan.** Los agentes IA operan sobre contratos definidos en `docs/02_contracts/`. Si el contrato no existe, no se implementa.

---

## ¿Qué es este repositorio?

Una **plantilla de proyecto** que provee:

- Estructura de carpetas estandarizada (`docs/` + código fuente)
- Blueprint tecnológico predefinido (Next.js + n8n + PostgreSQL + AES-256-GCM)
- Ciclo de vida documentado: desde el relevamiento del BA hasta el deploy
- Convenciones para agentes IA (Gemini, Claude, ChatGPT vía Antigravity)
- CHANGELOG como columna vertebral de trazabilidad

Cada nuevo proyecto **clona esta plantilla** y arranca desde aquí.

---

## Estructura del Repositorio

```
repo-root/
├── docs/                    # Documentación estructurada (ver project_folder_structure.md)
│   ├── 00_contexto/         # BA: nombre, alcance, objetivos, stakeholders
│   ├── 01_sdd/              # Arquitecto: especificaciones del sistema
│   ├── 02_contracts/        # Arquitecto: contratos de agentes y webhooks
│   ├── 03_workflows/        # Arquitecto/Dev: diseño de workflows n8n
│   ├── 04_prompts/          # Arquitecto: prompts base y reutilizables
│   ├── 05_database/         # Dev: DDL, ERD, índices
│   ├── 06_frontend/         # Dev: pantallas, componentes, design tokens
│   ├── 07_tests/            # QA/Dev: escenarios de validación
│   ├── 08_adr/              # Arquitecto: Architecture Decision Records
│   ├── 09_backlog/          # BA/Arquitecto: fases y planificación
│   └── 10_ejemplos/         # Artefactos de referencia reutilizables entre proyectos
├── src/                     # Código fuente Next.js
├── n8n/                     # Workflows n8n exportados (JSON)
├── db/                      # Migraciones y seeds PostgreSQL
├── public/                  # Assets estáticos
├── .github/workflows/       # CI/CD GitHub Actions
├── .env.example             # Variables de entorno requeridas (sin valores)
├── CHANGELOG.md             # ← Historial obligatorio de cambios
└── README.md                # Este archivo
```

---

## Roles y Responsabilidades

### Business Analyst (BA)

El BA es el **punto de entrada** de todo proyecto. Su trabajo habilita todo lo demás.

**Entregables obligatorios antes de que el equipo técnico arranque:**

| Archivo | Descripción |
|---------|-------------|
| `docs/00_contexto/proyecto.md` | Nombre del proyecto, propósito, problema que resuelve |
| `docs/00_contexto/alcance.md` | Qué está dentro y qué está explícitamente fuera |
| `docs/00_contexto/objetivos.md` | Objetivos de negocio, métricas de éxito |
| `docs/00_contexto/stakeholders.md` | Roles, responsables, nivel de involucramiento |
| `docs/00_contexto/decisiones.md` | Log de decisiones tomadas durante el refinamiento |
| `docs/09_backlog/fases.md` | Propuesta de fases del proyecto (puede ser borrador) |

**El BA no necesita saber programar**, pero sí debe:
- Ser preciso en la descripción del dominio de negocio.
- Definir los roles de usuario y sus permisos de forma explícita.
- Identificar las integraciones externas requeridas.
- Validar el SDD generado por el arquitecto antes de que se implemente.

---

### Arquitecto / Ingeniero del Proyecto

El arquitecto toma el contexto del BA y produce las definiciones técnicas.

**Secuencia de trabajo:**

```
1. Revisar y aprobar docs/00_contexto/
        ↓
2. Generar docs/01_sdd/              (SDD completo)
        ↓
3. Generar docs/02_contracts/        (contratos de agentes y webhooks)
        ↓
4. Completar docs/03_workflows/      (diseño de workflows n8n)
        ↓
5. Completar docs/05_database/       (DDL y modelo de datos)
        ↓
6. Completar docs/06_frontend/       (contratos de UI)
        ↓
7. Aprobar docs/09_backlog/fases.md  (planificación técnica)
        ↓
8. Registrar decisiones en docs/08_adr/
```

**Reglas del arquitecto:**
- Cada decisión que cambie el stack, la arquitectura o los contratos **genera un ADR**.
- Ningún contrato de agente se considera válido sin su archivo en `docs/02_contracts/`.
- El arquitecto es responsable de mantener `CHANGELOG.md` actualizado en cada fase.

---

### Desarrolladores

Los desarrolladores implementan sobre definiciones aprobadas. **No implementan sin SDD.**

**Flujo de trabajo por feature:**

```
1. Tomar tarea del backlog (docs/09_backlog/)
2. Verificar contrato/SDD correspondiente en docs/01_sdd/ y docs/02_contracts/
3. Implementar en branch feature/<nombre>
4. Actualizar CHANGELOG.md (sección Unreleased)
5. Pull Request → revisión → merge a main
6. Si hay decisión técnica nueva → crear ADR en docs/08_adr/
```

**Reglas del desarrollador:**
- Los JSON de n8n exportados van en `n8n/workflows/`, nunca en `docs/`.
- Las migraciones van en `db/migrations/` con prefijo numérico (`001_`, `002_`...).
- El archivo `.env.example` se actualiza con cada nueva variable de entorno.
- **Nunca commitear `.env.local` ni credenciales reales.**

---

## Agentes IA (Antigravity — Gemini, Claude, ChatGPT)

Los agentes IA son colaboradores de primera clase en este proyecto. Operan bajo las siguientes reglas:

### Principios de operación

1. **Contexto primero.** Antes de generar cualquier artefacto, el agente debe leer `docs/00_contexto/` y `docs/01_sdd/` completos.
2. **Contratos como fuente de verdad.** Los agentes generan código, prompts o workflows **alineados a los contratos** de `docs/02_contracts/`. Si el contrato no cubre el caso, el agente debe señalarlo en vez de improvisar.
3. **Trazabilidad obligatoria.** Toda generación de artefacto relevante (componente, workflow, migración, prompt) debe quedar registrada en `CHANGELOG.md` bajo la sección `Unreleased`.
4. **Un agente, una responsabilidad.** Cada agente tiene un contrato en `docs/02_contracts/agente_<nombre>.json` que define su scope, inputs esperados, outputs y restricciones.

### Qué puede hacer un agente

| Puede | No puede |
|-------|----------|
| Generar código siguiendo contratos aprobados | Modificar contratos sin aprobación del arquitecto |
| Proponer ADRs para revisión humana | Aprobar sus propios ADRs |
| Actualizar `CHANGELOG.md` (sección Unreleased) | Hacer releases o modificar versiones en CHANGELOG |
| Crear archivos en `docs/04_prompts/` | Modificar `docs/00_contexto/` sin intervención del BA |
| Exportar workflows n8n a `n8n/workflows/` | Modificar migraciones ya aplicadas en producción |

### Convención de commits generados por agentes

```
agent(<nombre-agente>): <descripción breve>

# Ejemplos:
agent(claude): generate LoginScreen component from contract
agent(gemini): create n8n webhook contract for usuarios_login
agent(chatgpt): draft SDD flujos section from context
```

---

## CHANGELOG — Columna Vertebral del Proyecto

El `CHANGELOG.md` es **obligatorio y no opcional**. Es la memoria operativa del proyecto.

### Formato

Seguimos [Keep a Changelog](https://keepachangelog.com/es/1.0.0/) con versionado semántico.

```markdown
# Changelog

## [Unreleased]
### Added
- ...
### Changed
- ...
### Fixed
- ...

## [0.1.0] - YYYY-MM-DD
### Added
- Estructura inicial del repositorio desde ProjectBase template.
```

### Reglas del CHANGELOG

- **Toda feature mergeada** a `main` tiene entrada en CHANGELOG antes del merge.
- **Toda decisión arquitectónica** referencia el ADR correspondiente.
- **Los agentes IA** escriben en `Unreleased`; los humanos hacen el release y versionan.
- Las entradas son **orientadas al lector**, no al implementador: describir *qué cambia* para quien usa el sistema, no *cómo se implementó*.

---

## Cómo Arrancar un Proyecto Nuevo

### Paso 1 — Clonar la plantilla

```bash
git clone <url-de-este-repo> <nombre-del-proyecto>
cd <nombre-del-proyecto>
rm -rf .git
git init
git remote add origin <url-del-nuevo-repo>
```

### Paso 2 — BA completa el contexto

Completar los archivos en `docs/00_contexto/` antes de cualquier otra actividad técnica:

```bash
docs/00_contexto/proyecto.md       # ¿Qué es? ¿Para quién?
docs/00_contexto/alcance.md        # ¿Qué entra y qué no?
docs/00_contexto/objetivos.md      # ¿Cómo medimos el éxito?
docs/00_contexto/stakeholders.md   # ¿Quiénes están involucrados?
```

Cuando el contexto esté completo → notificar al arquitecto para revisión.

### Paso 3 — Arquitecto genera el SDD

Con el contexto aprobado, el arquitecto (asistido por agentes IA) genera:

```bash
docs/01_sdd/arquitectura.md
docs/01_sdd/agentes.md
docs/01_sdd/flujos.md
docs/01_sdd/politicas.md
```

### Paso 4 — Definir contratos y planificación

```bash
docs/02_contracts/          # Un JSON por agente y por webhook
docs/09_backlog/fases.md    # Fases acordadas con el BA
```

### Paso 5 — Setup técnico

```bash
cp .env.example .env.local
npm install
npm run dev
```

Verificar que `GET /api/health` responde `{ ok: true }`.

### Paso 6 — Primer entrada en CHANGELOG

```markdown
## [Unreleased]
### Added
- Proyecto inicializado desde ProjectBase template.
- Contexto del proyecto completado por BA.
- SDD v1 generado y aprobado.
```

### Paso 7 — Implementar por fases

Seguir el backlog en `docs/09_backlog/`. Cada fase termina con:
- Tests pasando (`npm run test`)
- CHANGELOG actualizado
- ADR creado si hubo decisión arquitectónica
- Tag de versión en Git (`git tag v0.x.0`)

---

## Variables de Entorno Requeridas

Ver `.env.example` para la lista completa. Las mínimas para arrancar:

```bash
# n8n
N8N_BASE_URL=                        # URL base de la instancia n8n
N8N_WEBHOOK_USUARIOS_LOGIN=          # Webhook de autenticación
N8N_WEBHOOK_USUARIOS_CREATE=         # Webhook de creación de usuarios

# Seguridad
JWT_SECRET=                          # Secret para firma de JWT (mín. 32 chars)
SESSION_COOKIE_NAME=                 # Nombre de la cookie de sesión

# Base de datos (acceso desde n8n)
DB_HOST=
DB_PORT=5432
DB_NAME=
DB_USER=
DB_PASSWORD=
```

---

## Documentos de Referencia

| Documento | Descripción |
|-----------|-------------|
| `docs/project_master_blueprint.md` | Stack, seguridad, patrones y UI |
| `docs/project_folder_structure.md` | Detalle completo de cada carpeta |
| `CHANGELOG.md` | Historial de cambios del proyecto |

---

*ProjectBase — construido para durar, documentado para escalar, trazable por diseño.*

# Estructura de Carpetas — Plantilla de Proyecto
> *Documento de referencia para la inicialización de cualquier nuevo proyecto basado en el Master Blueprint.*

---

## Visión General

El repositorio se divide en dos grandes áreas:

- **`docs/`** — toda la documentación estructurada del proyecto (contexto, SDD, contratos, workflows, etc.). Es el área de trabajo del BA y del equipo técnico durante el ciclo de refinamiento.
- **Código fuente** — carpetas estándar para el stack (Next.js, n8n, DB), que se completan una vez que el SDD y el blueprint están aprobados.

---

## Estructura Completa del Repositorio

```
repo-root/
│
├── docs/                          # Documentación estructurada del proyecto
│   ├── 00_contexto/               # Memoria de decisiones y rumbo del proyecto
│   ├── 01_sdd/                    # Especificaciones SDD
│   ├── 02_contracts/              # Contratos JSON y reglas de cada agente
│   ├── 03_workflows/              # Diseño de workflows n8n
│   ├── 04_prompts/                # Prompts base, abstractos y reutilizables
│   ├── 05_database/               # DDL PostgreSQL (memoria, ontología, perfilado)
│   ├── 06_frontend/               # Contratos de front, streaming y dashboard
│   ├── 07_tests/                  # Escenarios de validación SDD
│   ├── 08_adr/                    # Architecture Decision Records
│   ├── 09_backlog/                # Plan de implementación por fases
│   └── 10_Ejemplos/               # Archivos de ejemplo que servirán como guía para la creación de nuevos proyectos de ser necesarios
│
├── src/                           # Código fuente Next.js (App Router)
│   ├── app/
│   │   ├── api/                   # API Routes (auth, recursos, health, metrics)
│   │   └── (dashboard)/           # Rutas protegidas
│   ├── components/                # UI — Atoms, Molecules, Organisms
│   ├── constants/                 # roles.ts, configuración global
│   ├── lib/                       # Core logic (crypto, auth, fetch)
│   ├── styles/                    # CSS global y Design Tokens
│   ├── types/                     # Definiciones TypeScript
│   └── utils/                     # Helpers (formatters, validators, etc.)
│
├── n8n/                           # Workflows n8n exportados
│   ├── workflows/                 # JSON exportados desde n8n
│   └── credentials/               # Plantillas de credenciales (sin valores reales)
│
├── db/                            # Base de datos
│   ├── migrations/                # Migraciones versionadas (001_init.sql, etc.)
│   ├── seeds/                     # Datos iniciales / fixtures
│   └── schemas/                   # DDL por entidad (referencia, no ejecutables directos)
│
├── public/                        # Assets estáticos (logos, imágenes)
├── .github/
│   └── workflows/                 # GitHub Actions CI/CD
├── .env.example                   # Plantilla de variables de entorno (sin valores reales)
├── .gitignore
├── next.config.js
├── package.json
├── CHANGELOG.md                   # Historial de cambios por versión/fase
└── README.md                      # Punto de entrada: qué es el proyecto y cómo arrancarlo
```

---

## Detalle de `docs/`

### `00_contexto/`
Memoria viva del proyecto. El BA la completa durante el refinamiento inicial.

```
00_contexto/
├── proyecto.md          # Nombre, propósito, audiencia objetivo, antecedentes
├── alcance.md           # Qué está dentro y qué está fuera del scope
├── objetivos.md         # Objetivos de negocio y técnicos (con KPIs si aplica)
├── stakeholders.md      # Roles involucrados y sus responsabilidades
└── decisiones.md        # Log de decisiones tomadas durante el refinamiento
```

### `01_sdd/`
Especificaciones del sistema. Se completan después de aprobar el contexto.

```
01_sdd/
├── README.md            # Índice del SDD y estado de cada sección
├── arquitectura.md      # Diagrama y descripción de la arquitectura
├── agentes.md           # Definición de agentes IA y sus responsabilidades
├── flujos.md            # Flujos principales del sistema (happy path + edge cases)
└── politicas.md         # Políticas SDD: invariantes, contratos, restricciones
```

### `02_contracts/`
Contratos formales entre componentes, agentes y servicios externos.

```
02_contracts/
├── README.md            # Índice y convenciones de contratos
├── agente_<nombre>.json # Un archivo por agente IA
└── webhook_<nombre>.json # Un archivo por webhook n8n expuesto
```

### `03_workflows/`
Documentación y exportaciones de los workflows n8n.

```
03_workflows/
├── README.md            # Índice: qué hace cada workflow, dependencias
├── <nombre>_design.md   # Descripción funcional del workflow (inputs, outputs, lógica)
└── <nombre>_flow.png    # Captura / diagrama del workflow (opcional)
```
> Los JSON ejecutables viven en `/n8n/workflows/`, no aquí.

### `04_prompts/`
Biblioteca de prompts reutilizables.

```
04_prompts/
├── README.md            # Convenciones de naming y versionado de prompts
├── system/              # System prompts base por tipo de agente
├── abstract/            # Prompts abstractos parametrizables
└── examples/            # Ejemplos de uso con inputs/outputs esperados
```

### `05_database/`
Diseño y DDL de la base de datos.

```
05_database/
├── README.md            # Descripción del modelo de datos
├── erd.md               # Entidad-relación (texto o imagen)
├── tablas/              # Un .sql por tabla con CREATE TABLE + comentarios
└── indices.md           # Índices, constraints y justificaciones de performance
```
> Las migraciones ejecutables viven en `/db/migrations/`.

### `06_frontend/`
Contratos y especificaciones de la capa de presentación.

```
06_frontend/
├── README.md            # Índice de pantallas y componentes clave
├── pantallas.md         # Listado de pantallas, rutas y roles que las acceden
├── componentes.md       # Catálogo de componentes y sus props esperadas
├── streaming.md         # Especificación de streaming / SSE si aplica
└── design_tokens.md     # Colores, tipografías, espaciados (Design System base)
```

### `07_tests/`
Escenarios de validación definidos antes de implementar.

```
07_tests/
├── README.md            # Estrategia de testing del proyecto
├── unit/                # Casos de prueba unitarios (descripciones, no código)
├── integration/         # Escenarios de integración (n8n ↔ DB ↔ API)
└── e2e/                 # Flujos end-to-end críticos (login, CRUD, happy path)
```

### `08_adr/`
Architecture Decision Records — una decisión, un archivo.

```
08_adr/
├── README.md            # Índice de ADRs y su estado (proposed/accepted/deprecated)
├── ADR-001_<titulo>.md  # Decisión inicial de arquitectura
└── ADR-00N_<titulo>.md  # Decisiones subsecuentes
```

**Formato de cada ADR:**
```markdown
# ADR-00N: Título
**Estado**: proposed | accepted | deprecated
**Fecha**: YYYY-MM-DD
**Contexto**: Por qué se tomó esta decisión.
**Decisión**: Qué se decidió.
**Consecuencias**: Qué implica hacia adelante.
```

### `09_backlog/`
Planificación por fases, trazable con el CHANGELOG.

```
09_backlog/
├── README.md            # Resumen de fases y estado actual
├── fases.md             # Definición de fases (Fase 0: Setup, Fase 1: MVP, etc.)
├── fase_<N>/            # Una carpeta por fase con sus tareas
│   ├── tareas.md        # Lista de tareas con criterios de aceptación
│   └── dependencias.md  # Qué necesita estar listo antes
└── done/                # Fases completadas (archivo histórico)
```

---

## Ciclo de Vida del Proyecto

```
1. BA completa docs/00_contexto/     →  Refinamiento y aprobación
2. Se genera docs/01_sdd/            →  Revisión técnica
3. Se completan docs/02..06/         →  Contratos, workflows, DB, front
4. Se crea docs/09_backlog/fases.md  →  Planificación aprobada
5. Implementación por fases          →  Trazas en CHANGELOG.md
6. Cada decisión arquitectónica      →  ADR en docs/08_adr/
```

---

## Convenciones Generales

| Elemento | Convención |
|----------|-----------|
| **Nombres de archivos** | `snake_case.md` para docs, `PascalCase.tsx` para componentes |
| **Versión de migraciones** | `NNN_descripcion.sql` — ej. `001_init_usuarios.sql` |
| **ADRs** | `ADR-NNN_titulo-con-guiones.md` |
| **Workflows n8n** | `<dominio>_<accion>_v<N>.json` — ej. `usuarios_login_v1.json` |
| **Variables de entorno** | Siempre documentar en `.env.example` con descripción en comentario |
| **CHANGELOG** | Formato [Keep a Changelog](https://keepachangelog.com) — secciones: `Added`, `Changed`, `Fixed`, `Removed` |

---

*Esta estructura es la plantilla base. Cada proyecto puede agregar subcarpetas específicas, pero nunca eliminar las raíces `00`–`09` para mantener consistencia entre proyectos.*

# Changelog

> Formato: [Keep a Changelog](https://keepachangelog.com/es/1.0.0/)
> Versionado: [Semantic Versioning](https://semver.org/lang/es/)
>
> **Reglas de uso:**
> - `[Unreleased]` → cambios en curso. Agentes IA y desarrolladores escriben aquí.
> - `[X.Y.Z]` → releases cerrados. Solo humanos versionan. Las entradas versionadas son inmutables.
> - Cada entrada describe **qué cambia para quien usa el sistema**, no cómo se implementó.
> - Si la entrada referencia un ADR, incluir el número: `(ver ADR-NNN)`.
> - Commits de agentes llevan atribución: `[agent:claude]`, `[agent:gemini]`, `[agent:chatgpt]`.

---

## [Unreleased]

---

## [0.4.1] - 2025-04-24

### Added
- `docs/10_ejemplos/` — repositorio de artefactos de referencia reutilizables entre proyectos: contratos, workflows n8n, componentes React, features BDD, pantallas y prompts. Con README, reglas de uso e índice.
- `setup.sh` actualizado: crea `docs/10_ejemplos/` y todas sus subcarpetas.

---

## [0.4.0] - 2025-04-24

### Added
- Esqueletos con contenido base para todos los archivos de `docs/00_contexto/`: `proyecto.md`, `alcance.md`, `objetivos.md`, `stakeholders.md`, `decisiones.md`.
- Esqueletos con contenido base para todos los archivos de `docs/01_sdd/`: `README.md`, `arquitectura.md`, `agentes.md`, `flujos.md`, `politicas.md`.
- `README.md` con índice y convenciones para: `docs/02_contracts/`, `docs/03_workflows/`, `docs/04_prompts/`, `docs/05_database/`, `docs/06_frontend/`, `docs/07_tests/`, `docs/09_backlog/`.
- `docs/09_backlog/fases.md` con template de Fase 0 (Setup) y Fase 1 (Autenticación).
- Carpetas Cypress creadas en `setup.sh`: `cypress/e2e/`, `cypress/support/step_definitions/`, `cypress/fixtures/usuarios/`.

### Fixed
- `docs/politicas-sdd.md` — sección 8 (PBD — Políticas de BDD) faltante agregada. Secciones renumeradas correctamente (1-10). Versión actualizada a v0.3.0.
- `docs/skills/SKILL-00-project-base.md` — SKILL-05 agregado al mapa de skills, al mapa de roles y al ciclo de vida. Diagnóstico rápido actualizado con paso BDD.
- `setup.sh` — carpeta `docs/07_tests/bdd/` agregada. Carpetas Cypress agregadas. Próximos pasos actualizados con SKILL-05.
- `.gitignore` — `cypress.env.json` agregado para proteger credenciales de test.

---

## [0.3.0] - 2025-04-24

### Added
- `docs/skills/SKILL-05-project-bdd.md` — skill completo de BDD para BA e ingeniero, con tres niveles de escritura, checklist, flujo integrado con SDD y reglas de cobertura mínima.
- `docs/07_tests/bdd-guia.md` — guía práctica BDD con ejemplos reales en español para BA (sin tecnicismos) e ingeniero (step definitions, fixtures, selectores).
- `docs/07_tests/feature-template.feature` — template Gherkin en español con instrucciones para los tres niveles de escritura.
- `cypress.config.ts` — configuración de Cypress con Gherkin en español, reintentos en CI y variables de entorno de test.
- `docs/08_adr/ADR-002_bdd-gherkin-espanol.md` — decisión formal de adopción de BDD con 5 alternativas evaluadas.
- Sección `PBD` (Políticas de BDD) en `docs/politicas-sdd.md` con 7 políticas.
- `docs/08_adr/README.md` actualizado con ADR-002.

### Changed
- Stack de testing extendido: Cypress ahora incluye `@badeball/cypress-cucumber-preprocessor` para soporte Gherkin en español.

---

## [0.2.0] - 2025-04-24

### Added
- `.env.example` completo con todas las variables requeridas documentadas: seguridad, n8n, DB, CORS, rate limiting, monitoreo e integraciones opcionales (SMTP, Twilio, S3).
- `docs/politicas-sdd.md` — políticas normativas del SDD organizadas en bloques (PCV, PSE, PAI, PTR, PCC, PWF).
- `docs/08_adr/README.md` — índice de ADRs con tabla de estado.
- `docs/08_adr/ADR-001_stack-tecnologico-base.md` — decisión de stack aceptada: Next.js 16+, n8n, PostgreSQL, AES-256-GCM, JWT, PM2.
- `setup.sh` — script de inicialización idempotente para Mac.

---

## [0.1.0] - 2025-04-24

### Added
- Estructura inicial del repositorio desde plantilla **ProjectBase**.
- `README.md` raíz con principio rector, roles, ciclo de vida y guía de arranque.
- `docs/project_master_blueprint.md` — stack tecnológico, seguridad E2E, patrones de diseño y guías UI/UX.
- `docs/project_folder_structure.md` — estructura completa de carpetas `docs/00` a `docs/09`.
- `docs/skills/SKILL-00-project-base.md` — skill maestro de enrutamiento y diagnóstico de estado.
- `docs/skills/SKILL-01-project-context.md` — skill del BA para definición y refinamiento del contexto.
- `docs/skills/SKILL-02-project-sdd.md` — skill del arquitecto para generación de SDD, contratos y ADRs.
- `docs/skills/SKILL-03-project-build.md` — skill de implementación para desarrolladores y agentes IA.
- `docs/skills/SKILL-04-project-changelog.md` — skill transversal para mantenimiento de CHANGELOG y ADRs.
- Carpetas base del stack: `src/`, `n8n/`, `db/`, `public/`, `.github/workflows/`.

---

*ProjectBase — trazable por diseño desde el primer commit.*

---
name: project-base
description: Skill maestro de ProjectBase. Activar como punto de entrada cuando no está claro qué skill usar, cuando alguien nuevo llega al proyecto y no sabe por dónde empezar, cuando se quiera conocer el estado actual del proyecto, cuando se pregunte "¿qué skill activo?", "¿por dónde arranco?", "¿en qué fase estamos?", "¿quién hace qué?". Este skill enruta al skill correcto según el rol y el estado del proyecto. También activar si hay contradicción entre skills o si ningún skill específico cubre la situación.
---

# SKILL-00 — ProjectBase Master (Enrutamiento y Estado)

Skill de entrada para cualquier proyecto basado en la plantilla **ProjectBase**. Su única función es orientar: al rol correcto, al skill correcto y al documento correcto según el estado actual del proyecto.

---

## Mapa de skills

| Skill | Archivo | Responsable | Cuándo usarlo |
|-------|---------|-------------|---------------|
| **SKILL-00** | `SKILL-00-project-base.md` | Todos | Punto de entrada, orientación, diagnóstico de estado |
| **SKILL-01** | `SKILL-01-project-context.md` | BA | Definir y refinar el contexto del proyecto |
| **SKILL-02** | `SKILL-02-project-sdd.md` | Arquitecto | Generar SDD, contratos de agentes, ADRs |
| **SKILL-03** | `SKILL-03-project-build.md` | Dev + Agentes IA | Implementar features, workflows n8n, migraciones |
| **SKILL-04** | `SKILL-04-project-changelog.md` | Todos | Registrar cambios en CHANGELOG, crear ADRs |
| **SKILL-05** | `SKILL-05-project-bdd.md` | BA + Ingeniero | Escribir, validar y ejecutar escenarios BDD en español |

Todos los skills viven en `docs/skills/`.

---

## Diagnóstico rápido: ¿en qué estado está el proyecto?

Responder estas preguntas en orden para saber qué skill activar:

```
¿docs/00_contexto/proyecto.md existe y está en estado "aprobado"?
├── NO  → Activar SKILL-01 (BA debe completar el contexto)
└── SÍ  ↓

¿docs/01_sdd/ está completo y aprobado?
├── NO  → Activar SKILL-02 (Arquitecto debe generar el SDD)
└── SÍ  ↓

¿Hay tareas pendientes en docs/09_backlog/?
├── SÍ  → Activar SKILL-03 (implementar la próxima tarea)
└── NO  ↓

¿Hay features implementadas sin escenario BDD aprobado?
├── SÍ  → Activar SKILL-05 (escribir el .feature faltante)
└── NO  ↓

¿CHANGELOG.md tiene entradas sin versionar en [Unreleased]?
├── SÍ  → Activar SKILL-04 (hacer el release)
└── NO  → El proyecto está al día. Ver backlog de la próxima fase.
```

---

## Mapa de roles

| Rol | Skills que usa | No usa |
|-----|---------------|--------|
| **BA** | SKILL-00, SKILL-01, SKILL-04, SKILL-05 (valida .feature) | SKILL-02, SKILL-03 |
| **Arquitecto** | SKILL-00, SKILL-02, SKILL-04 | — (puede consultar todos) |
| **Desarrollador** | SKILL-00, SKILL-03, SKILL-04, SKILL-05 (implementa steps) | SKILL-01 |
| **Agente IA** | SKILL-00, SKILL-03, SKILL-04, SKILL-05 (genera .feature) | SKILL-01 (no modifica contexto) |

---

## Ciclo de vida completo

```
┌──────────────────────────────────────────────────────────────┐
│                    CICLO DE VIDA ProjectBase                  │
├──────────────────────────────────────────────────────────────┤
│                                                              │
│  [BA]         SKILL-01: Completar docs/00_contexto/          │
│                    ↓ contexto aprobado                       │
│  [Arquitecto] SKILL-02: Generar docs/01_sdd/                 │
│                         + docs/02_contracts/                 │
│                         + docs/08_adr/ (ADR-001)             │
│                    ↓ SDD aprobado                            │
│  [Arquitecto] SKILL-02: Definir docs/09_backlog/fases        │
│                    ↓ fases aprobadas                         │
│  [BA+Agente]  SKILL-05: Escribir .feature por funcionalidad  │
│                    ↓ .feature aprobado por BA                │
│  [Dev/Agente] SKILL-03: Implementar feature + steps BDD      │
│                    ↓ feature lista + tests BDD pasan         │
│  [Todos]      SKILL-04: Actualizar CHANGELOG                 │
│                    ↓ fase completa                           │
│  [Arquitecto] SKILL-04: Hacer release + tag Git              │
│                    ↓ siguiente fase                          │
│               Volver a SKILL-05 → SKILL-03                   │
│                                                              │
└──────────────────────────────────────────────────────────────┘
```

---

## Documentos de referencia del proyecto

| Documento | Ubicación | Quién lo mantiene |
|-----------|-----------|------------------|
| Stack y seguridad | `docs/project_master_blueprint.md` | Arquitecto |
| Estructura de carpetas | `docs/project_folder_structure.md` | Arquitecto |
| Políticas SDD y BDD | `docs/politicas-sdd.md` | Arquitecto |
| Contexto del proyecto | `docs/00_contexto/` | BA |
| SDD y políticas | `docs/01_sdd/` | Arquitecto |
| Contratos de agentes | `docs/02_contracts/` | Arquitecto |
| Diseño de workflows | `docs/03_workflows/` | Arquitecto / Dev |
| Prompts reutilizables | `docs/04_prompts/` | Arquitecto / Agentes |
| DDL y modelo de datos | `docs/05_database/` | Dev |
| Contratos de frontend | `docs/06_frontend/` | Dev |
| Escenarios BDD | `docs/07_tests/bdd/` | BA + Ingeniero |
| ADRs | `docs/08_adr/` | Arquitecto |
| Backlog por fases | `docs/09_backlog/` | BA / Arquitecto |
| Historial de cambios | `CHANGELOG.md` | Todos |

---

## Invariantes globales (aplican a todos los skills y roles)

1. **El contexto manda.** Si hay contradicción entre el código y `docs/00_contexto/`, el contexto tiene razón.
2. **El SDD es el contrato técnico.** Si hay contradicción entre el código y `docs/01_sdd/`, hay un bug o un ADR pendiente.
3. **CHANGELOG es obligatorio.** Sin entrada en CHANGELOG, el cambio no existe formalmente.
4. **Los agentes no improvisan.** Si no hay contrato → crear contrato primero, luego implementar.
5. **Las decisiones se documentan.** Toda decisión arquitectónica relevante tiene ADR.
6. **BDD en español.** Todo `.feature` usa keywords Gherkin en español y tiene aprobación del BA.

---

## Resolución de conflictos entre skills

Si dos skills parecen contradecirse:

1. El documento fuente (`docs/`) prevalece sobre el skill.
2. SKILL-02 (SDD) prevalece sobre SKILL-03 (Build) en cuestiones arquitectónicas.
3. SKILL-01 (Contexto) prevalece sobre SKILL-02 (SDD) en cuestiones de negocio.
4. SKILL-05 (BDD) prevalece sobre cualquier otra convención de testing.
5. SKILL-04 (CHANGELOG) no contradice a nadie: solo registra.
6. Si la contradicción persiste → crear ADR documentando el conflicto y la resolución.

---

## Lo que este skill no hace

- No ejecuta ninguna tarea directamente (delega a SKILL-01 a SKILL-05).
- No modifica documentos del proyecto.
- No toma decisiones técnicas o de negocio.
- No reemplaza la comunicación entre BA, arquitecto y desarrolladores.
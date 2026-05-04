# Instructivo de Colaboradores — ProjectBase
> *Guía de onboarding para todos los actores que participan en proyectos basados en la plantilla ProjectBase.*
> *Documento externo — independiente del repositorio.*
> *Leer completo antes de tocar cualquier archivo del proyecto.*

---

## Índice

1. [Qué es ProjectBase y cómo funciona](#1-qué-es-projectbase-y-cómo-funciona)
2. [Principios que todos deben conocer](#2-principios-que-todos-deben-conocer)
3. [Cómo usar los agentes IA](#3-cómo-usar-los-agentes-ia)
4. [Instructivo: Business Analyst (BA)](#4-instructivo-business-analyst-ba)
5. [Instructivo: Arquitecto / Ingeniero](#5-instructivo-arquitecto--ingeniero)
6. [Instructivo: Desarrollador](#6-instructivo-desarrollador)
7. [Instructivo: Agente IA](#7-instructivo-agente-ia)
8. [Ciclo de vida y handoffs entre actores](#8-ciclo-de-vida-y-handoffs-entre-actores)
9. [Cómo comunicar el estado del proyecto](#9-cómo-comunicar-el-estado-del-proyecto)
10. [Errores frecuentes y cómo evitarlos](#10-errores-frecuentes-y-cómo-evitarlos)

---

## 1. Qué es ProjectBase y cómo funciona

ProjectBase es una **plantilla de proyecto estructurada** que define cómo se documenta, diseña, implementa y mantiene cualquier proyecto de software. No es solo código — es un contrato entre el negocio, la tecnología y los agentes IA que colaboran en la construcción.

### La idea central

Cada proyecto que use ProjectBase arranca desde la misma base:

```
docs/                ← toda la documentación estructurada
  00_contexto/       ← el BA define qué y para qué
  01_sdd/            ← el arquitecto define cómo
  02_contracts/      ← contratos formales de agentes y webhooks
  03_workflows/      ← diseño de workflows n8n
  04_prompts/        ← prompts reutilizables
  05_database/       ← modelo de datos
  06_frontend/       ← especificaciones de UI
  07_tests/          ← escenarios BDD y testing
  08_adr/            ← decisiones arquitectónicas
  09_backlog/        ← planificación por fases
  10_ejemplos/       ← artefactos de referencia
src/                 ← código fuente Next.js
n8n/                 ← workflows exportados
db/                  ← migraciones SQL
CHANGELOG.md         ← historial obligatorio de cambios
```

### Los tres pilares

| Pilar | Significado |
|-------|-------------|
| **Contexto primero** | Nada se implementa sin que el BA haya definido y aprobado el contexto |
| **Contratos antes que código** | Los agentes IA y desarrolladores operan sobre especificaciones, no suposiciones |
| **Trazabilidad siempre** | Toda decisión y cambio queda registrado en CHANGELOG y ADRs |

---

## 2. Principios que todos deben conocer

Independientemente del rol, estos principios aplican a todos:

### Las tres reglas que nunca se rompen

**1. El contexto va primero.**
Nada se implementa sin que `docs/00_contexto/` esté completo y aprobado. Si el BA no terminó, el arquitecto espera. Si el arquitecto no terminó el SDD, el desarrollador espera.

**2. Las decisiones se registran.**
Toda decisión arquitectónica relevante genera un ADR en `docs/08_adr/`. Toda modificación significativa genera una entrada en `CHANGELOG.md`. Una decisión sin registro no es una decisión formal del proyecto.

**3. Los agentes no improvisan.**
Los agentes IA operan sobre contratos definidos en `docs/02_contracts/`. Si el contrato no existe, no se implementa. Si hay ambigüedad, el agente la señala y espera aclaración.

### El CHANGELOG es obligatorio

El `CHANGELOG.md` es la memoria viva del proyecto. No es opcional. Cada actor es responsable de actualizarlo cuando hace algo significativo:

- El BA lo actualiza cuando aprueba el contexto.
- El arquitecto lo actualiza cuando aprueba el SDD.
- El desarrollador lo actualiza antes de hacer merge.
- El agente IA lo actualiza cuando genera un artefacto.

**Nadie hace merge sin entrada en CHANGELOG.**

### Cómo saber en qué estado está el proyecto

Antes de hacer cualquier cosa, hacerse estas preguntas en orden:

```
¿docs/00_contexto/proyecto.md está en estado "aprobado"?
├── NO → El BA debe completar el contexto primero
└── SÍ ↓

¿docs/01_sdd/ está completo y aprobado?
├── NO → El arquitecto debe generar el SDD
└── SÍ ↓

¿Hay tareas en docs/09_backlog/ sin completar?
├── SÍ → Implementar la próxima tarea del backlog
└── NO ↓

¿Hay features sin escenario BDD aprobado?
├── SÍ → Escribir el .feature con el BA
└── NO ↓

¿CHANGELOG tiene entradas en [Unreleased]?
├── SÍ → Hacer el release
└── NO → El proyecto está al día
```

---

## 3. Cómo usar los agentes IA

Los agentes IA (disponibles en **Antigravity** o **Cowork**) son colaboradores de primera clase. Para usarlos efectivamente, hay que darles el contexto correcto.

### Principio fundamental

**Un agente IA es tan bueno como el contexto que recibe.** Un prompt vago produce resultados vagos. Un prompt con contexto claro, documentos de referencia y una tarea específica produce resultados precisos y alineados al proyecto.

### Cómo estructurar un prompt efectivo

Todo prompt a un agente IA debe seguir esta estructura:

```
[CONTEXTO]
Describir quién sos, en qué proyecto estás y qué ya existe.

[DOCUMENTOS DE REFERENCIA]
Indicar qué archivos del repo debe leer el agente antes de actuar.

[TAREA]
Describir exactamente qué debe hacer, con el resultado esperado.

[RESTRICCIONES]
Lo que el agente NO debe hacer o cambiar.

[FORMATO DE OUTPUT]
Cómo debe entregar el resultado (archivo .md, JSON, código, etc.).
```

### Los skills disponibles

Los skills son instrucciones especializadas que guían al agente según la tarea. Cada proyecto tiene los siguientes en `docs/skills/`:

| Skill | Cuándo activarlo |
|-------|-----------------|
| `SKILL-00` | No sé por dónde empezar / diagnóstico general |
| `SKILL-01` | Estoy trabajando en el contexto del proyecto (BA) |
| `SKILL-02` | Estoy trabajando en el SDD o contratos (Arquitecto) |
| `SKILL-03` | Estoy implementando código o workflows (Dev) |
| `SKILL-04` | Necesito actualizar el CHANGELOG o crear un ADR |
| `SKILL-05` | Estoy escribiendo o revisando escenarios BDD |

**Cómo activar un skill en Antigravity:**
Al iniciar la conversación con el agente, indicar el skill relevante y adjuntar o pegar el contenido del archivo correspondiente de `docs/skills/`.

**Cómo activar un skill en Cowork:**
Cowork puede acceder directamente al repo. Indicar al agente que lea el skill antes de comenzar.

### Ejemplo de prompt bien estructurado

```
[CONTEXTO]
Soy el arquitecto del proyecto "Sistema de Gestión de Siniestros". 
El BA ya completó y aprobó el contexto. Necesito generar el SDD.

[DOCUMENTOS DE REFERENCIA]
Por favor, lee primero estos archivos:
- docs/skills/SKILL-02-project-sdd.md
- docs/00_contexto/proyecto.md
- docs/00_contexto/alcance.md
- docs/00_contexto/objetivos.md

[TAREA]
Generar el archivo docs/01_sdd/flujos.md con los flujos principales 
del sistema. Cada flujo debe incluir: trigger, happy path paso a paso 
y al menos 3 edge cases con su comportamiento esperado.

[RESTRICCIONES]
No modificar ningún archivo de docs/00_contexto/.
No inventar integraciones que no estén en el alcance.
Si hay ambigüedad en el contexto, señalarlo antes de proceder.

[FORMATO DE OUTPUT]
Archivo Markdown siguiendo exactamente el template de flujos.md 
que está en docs/01_sdd/flujos.md.
```

### Ejemplo de prompt mal estructurado (qué NO hacer)

```
❌ "Generame el SDD del proyecto"
❌ "Haceme los flujos"
❌ "Continuá con lo que habíamos hecho"
```

Estos prompts producen resultados desalineados porque el agente no tiene contexto suficiente.

---

## 4. Instructivo: Business Analyst (BA)

### Tu rol en el proyecto

El BA es el **punto de entrada** de todo proyecto. Tu trabajo habilita todo lo que viene después. Sin el contexto completo y aprobado, el arquitecto no puede generar el SDD, y sin el SDD, el desarrollo no puede comenzar.

**Lo que definís vos:**
- Qué hace el sistema y para quién.
- Qué está dentro y fuera del scope.
- Los objetivos de negocio y cómo se mide el éxito.
- Quiénes son los stakeholders y qué aprueban.
- Las decisiones tomadas durante el refinamiento.

**Lo que NO es tu responsabilidad:**
- Cómo se implementa técnicamente.
- Qué stack tecnológico se usa.
- Cómo se diseñan los workflows n8n.

### Archivos que tenés que completar

Tu área de trabajo es `docs/00_contexto/`. Estos son los cinco archivos que debés completar antes de pasar el proyecto al arquitecto:

| Archivo | Qué va adentro |
|---------|---------------|
| `proyecto.md` | Nombre, propósito, problema que resuelve, audiencia, antecedentes |
| `alcance.md` | Qué hace el sistema (scope IN) y qué NO hace (scope OUT) |
| `objetivos.md` | Objetivos de negocio con KPIs, objetivos técnicos, restricciones |
| `stakeholders.md` | Roles, responsabilidades y nivel de involucramiento |
| `decisiones.md` | Log de cada decisión tomada durante el refinamiento |

### Cómo trabajar con el agente IA (Antigravity / Cowork)

**Paso 1 — Iniciar la sesión con contexto**

Al comenzar una sesión de trabajo, siempre dar este contexto inicial:

```
[CONTEXTO]
Soy el BA del proyecto "<nombre del proyecto>".
Estoy en la fase de definición y refinamiento del contexto.
El repositorio usa la plantilla ProjectBase.

[DOCUMENTOS DE REFERENCIA]
Por favor, lee primero:
- docs/skills/SKILL-01-project-context.md
- docs/00_contexto/proyecto.md (si ya existe)

[TAREA]
Ayudarme a completar/refinar el archivo docs/00_contexto/<archivo>.md
siguiendo exactamente el template definido en SKILL-01.
```

**Paso 2 — Describir en lenguaje natural**

No necesitás saber el formato técnico. Describí lo que sabés en lenguaje natural y el agente lo estructura:

```
[TAREA — EJEMPLO REAL]
El sistema que queremos construir atiende a empleados internos de 
una aseguradora. Cuando hay un siniestro pendiente de documentación,
el sistema contacta automáticamente al asegurado por WhatsApp y le 
pide los documentos faltantes. El analista humano solo interviene 
si el sistema no puede resolver la situación.

Convertí esto en el archivo proyecto.md con el formato del template.
Haceme preguntas si necesitás más información.
```

**Paso 3 — Iterar hasta que sea correcto**

El agente va a proponer un borrador. Revisalo y corregilo en lenguaje natural:

```
Está bien, pero:
- El propósito está muy técnico, hacelo más de negocio.
- Falta mencionar que también interactúan los analistas de siniestros.
- La sección de antecedentes no aplica, es un sistema nuevo.
```

**Paso 4 — Validar contra el checklist**

Antes de aprobar el contexto, pedile al agente que valide:

```
Revisá el contenido de docs/00_contexto/ contra el checklist 
de SKILL-01 y decime qué falta o qué necesita más detalle 
antes de pasar el proyecto al arquitecto.
```

### Cómo escribir decisiones en `decisiones.md`

Cada decisión importante que tomes durante el refinamiento debe quedar registrada. El formato es:

```markdown
## YYYY-MM-DD — Título descriptivo de la decisión

**Contexto**: Por qué surgió esta decisión. Qué problema o duda se estaba analizando.
**Decisión**: Qué se resolvió concretamente.
**Alternativas descartadas**: Qué otras opciones se evaluaron y por qué no se eligieron.
**Impacto**: Qué cambia en el proyecto a partir de esta decisión.
```

**Ejemplos de qué merece ser una decisión:**
- Elegir un canal de comunicación (WhatsApp vs email vs SMS)
- Definir un SLA (48 horas de respuesta)
- Decidir qué está fuera del scope
- Cambiar el público objetivo
- Establecer un límite de reintentos

**Qué NO es una decisión:**
- Correcciones de redacción
- Agregar detalle a algo ya decidido
- Cambios cosméticos en los documentos

### Cuándo está listo el contexto para pasar al arquitecto

El contexto está listo cuando:

- [ ] Los cinco archivos de `docs/00_contexto/` están completos (sin `<completar>` ni secciones vacías)
- [ ] El scope OUT está explícitamente definido (no puede estar vacío)
- [ ] Al menos un objetivo de negocio tiene KPI
- [ ] Las integraciones externas tienen nombre y propósito claro
- [ ] Las decisiones clave están en `decisiones.md`
- [ ] `proyecto.md` tiene el campo `Estado: aprobado`
- [ ] Lo aprobó el Product Owner o responsable del negocio

### Cómo notificar al arquitecto

Cuando el contexto esté aprobado, actualizar el CHANGELOG y notificar:

**1. Actualizar `CHANGELOG.md`:**
```markdown
## [Unreleased]
### Added
- Contexto del proyecto completado y aprobado por BA.
  Alcance, objetivos, stakeholders y decisiones definidos.
  Listo para generación de SDD.
```

**2. Notificación al arquitecto** (email, Slack, GitHub Issue, lo que usen):
```
Asunto: [PROYECTO] Contexto aprobado — listo para SDD

El contexto del proyecto está completo y aprobado.

Archivos listos en docs/00_contexto/:
- proyecto.md (estado: aprobado)
- alcance.md
- objetivos.md
- stakeholders.md
- decisiones.md (N decisiones registradas)

Próximo paso: generar el SDD según SKILL-02.
Repo: <url>
```

### Tu rol durante la implementación

Una vez que el arquitecto genera el SDD, el BA tiene dos responsabilidades:

1. **Validar el SDD**: ¿Refleja lo que el negocio necesita? ¿Los flujos son correctos? Si algo no coincide con el contexto, señalarlo antes de que se implementen contratos.

2. **Aprobar los escenarios BDD**: Antes de que el ingeniero implemente los step definitions, el BA revisa y aprueba cada archivo `.feature` en `docs/07_tests/bdd/`. Ver sección de BDD más abajo.

---

## 5. Instructivo: Arquitecto / Ingeniero

### Tu rol en el proyecto

El arquitecto toma el contexto del BA y lo traduce en especificaciones técnicas precisas que los desarrolladores y agentes IA pueden implementar sin ambigüedad.

**Lo que definís vos:**
- La arquitectura del sistema y el stack tecnológico.
- Los contratos de agentes IA y webhooks n8n.
- Los flujos técnicos con happy path y edge cases.
- Las políticas de seguridad, guardrails y operación.
- La planificación por fases (backlog).
- Los ADRs de todas las decisiones técnicas relevantes.

**La regla más importante:**
El SDD no puede contradecir el contexto del BA. Si hay conflicto, se vuelve al BA antes de avanzar.

### Secuencia de trabajo

```
1. Leer y validar docs/00_contexto/ completo
        ↓
2. Generar docs/01_sdd/ (arquitectura, agentes, flujos, políticas)
        ↓
3. Crear docs/02_contracts/ (un JSON por agente y por webhook)
        ↓
4. Diseñar docs/03_workflows/ (diseño funcional de cada workflow n8n)
        ↓
5. Completar docs/05_database/ (modelo de datos, DDL)
        ↓
6. Completar docs/06_frontend/ (pantallas, componentes, design tokens)
        ↓
7. Definir docs/09_backlog/fases.md (planificación con el BA)
        ↓
8. Registrar ADRs en docs/08_adr/ por cada decisión técnica relevante
        ↓
9. Notificar a desarrolladores que pueden comenzar
```

### Cómo trabajar con el agente IA

**Inicio de sesión — prompt base del arquitecto:**

```
[CONTEXTO]
Soy el arquitecto del proyecto "<nombre del proyecto>".
El BA completó y aprobó el contexto. Debo generar el SDD.

[DOCUMENTOS DE REFERENCIA]
Por favor, lee en este orden antes de comenzar:
1. docs/skills/SKILL-02-project-sdd.md
2. docs/00_contexto/proyecto.md
3. docs/00_contexto/alcance.md
4. docs/00_contexto/objetivos.md
5. docs/00_contexto/decisiones.md

[TAREA]
<tarea específica — ver ejemplos abajo>

[RESTRICCIONES]
- No modificar ningún archivo de docs/00_contexto/
- Si el contexto del BA es ambiguo para tomar una decisión técnica,
  señalarlo explícitamente antes de proceder
- Toda decisión técnica significativa debe generar un ADR propuesto

[FORMATO DE OUTPUT]
<especificar el archivo y formato esperado>
```

**Ejemplo: generar flujos del sistema**

```
[TAREA]
Generar el archivo docs/01_sdd/flujos.md con todos los flujos 
principales del sistema basándote en el alcance y las decisiones 
del BA.

Para cada flujo incluir:
- Nombre y trigger
- Happy path numerado paso a paso
- Edge cases en tabla con comportamiento esperado
- Componentes involucrados
- Referencia al .feature BDD correspondiente

[RESTRICCIONES]
Cubrir TODOS los flujos mencionados en el alcance.
Un flujo sin edge cases no está completo.
No inventar flujos que no estén en el alcance del BA.
```

**Ejemplo: generar contrato de agente**

```
[TAREA]
Generar el archivo docs/02_contracts/agente_<nombre>.json
para el agente "<nombre>" descrito en docs/01_sdd/agentes.md.

El contrato debe seguir exactamente el formato JSON definido 
en SKILL-02 (sección "Formato de contrato de agente").
Incluir scope can_do y cannot_do específicos del contexto del proyecto.

[RESTRICCIONES]
El contrato debe ser consistente con los flujos ya definidos.
Los cannot_do deben reflejar los guardrails del negocio (docs/00_contexto/decisiones.md).
```

**Ejemplo: crear un ADR**

```
[TAREA]
Crear el ADR-003 documentando la decisión de usar <tecnología/patrón>.

Contexto de la decisión: <describir brevemente por qué surgió>.

El ADR debe seguir exactamente el formato definido en SKILL-04,
incluyendo al menos 2 alternativas consideradas con pros, contras 
y por qué se descartaron.

Guardarlo en docs/08_adr/ADR-003_<titulo-con-guiones>.md
y actualizar el índice en docs/08_adr/README.md.
```

### Cuándo crear un ADR

Crear ADR cuando se tome cualquiera de estas decisiones:

- Elección de stack, librería o herramienta sobre alternativas
- Cambio a una decisión arquitectónica previa
- Adopción de un patrón de diseño que afecta múltiples partes del sistema
- Descarte de una opción técnica por razones no evidentes en el código
- Introducción de una restricción técnica permanente

**Regla de oro:** Si dentro de 6 meses alguien pregunta "¿por qué lo hicimos así?", la respuesta debe estar en un ADR.

### Cuándo está listo el SDD para pasar a los desarrolladores

- [ ] `docs/01_sdd/arquitectura.md` — diagrama y stack definidos
- [ ] `docs/01_sdd/agentes.md` — todos los agentes con scope y contrato
- [ ] `docs/01_sdd/flujos.md` — happy path + edge cases de cada flujo principal
- [ ] `docs/01_sdd/politicas.md` — seguridad, datos, agentes, operaciones
- [ ] `docs/02_contracts/` — un JSON por agente y por webhook
- [ ] Al menos ADR-001 y ADR-002 registrados
- [ ] `docs/09_backlog/fases.md` — fases definidas con tareas y criterios de cierre
- [ ] Validación del BA: ¿el SDD refleja el contexto aprobado?

### Cómo notificar a los desarrolladores

**1. Actualizar `CHANGELOG.md`:**
```markdown
## [Unreleased]
### Added
- SDD v1 generado y aprobado por arquitecto y BA.
- Contratos de agentes y webhooks definidos en docs/02_contracts/.
- ADR-001 y ADR-002 registrados.
- Backlog de fases aprobado: N fases definidas.
- Listo para implementación.
```

**2. Notificación a desarrolladores:**
```
Asunto: [PROYECTO] SDD aprobado — pueden comenzar implementación

El SDD está completo y aprobado. El backlog tiene las fases definidas.

Dónde empezar:
- Leer docs/01_sdd/ completo antes de escribir una línea de código
- La Fase 0 (Setup) está en docs/09_backlog/fases.md
- Los contratos están en docs/02_contracts/
- Skills de referencia: SKILL-03 (implementación), SKILL-04 (changelog), SKILL-05 (BDD)

Primer paso: completar el setup de la Fase 0.
Repo: <url>
```

---

## 6. Instructivo: Desarrollador

### Tu rol en el proyecto

El desarrollador implementa sobre definiciones aprobadas. **No implementa sin SDD aprobado.** Tu trabajo es traducir los contratos y flujos técnicos en código funcional, siguiendo las convenciones del stack.

**Lo que hacés vos:**
- Implementar features según los contratos de `docs/02_contracts/`.
- Construir workflows n8n siguiendo los diseños de `docs/03_workflows/`.
- Crear migraciones de DB según `docs/05_database/`.
- Implementar los step definitions de los escenarios BDD.
- Mantener el CHANGELOG actualizado.

**Lo que NO hacés vos:**
- Modificar el scope del proyecto (eso es el BA).
- Cambiar la arquitectura sin ADR (eso es el arquitecto).
- Implementar features sin contrato aprobado.

### Flujo de trabajo por feature

```
1. Leer la tarea en docs/09_backlog/fase_N/tareas.md
        ↓
2. Leer el contrato correspondiente en docs/02_contracts/
        ↓
3. Leer el flujo relacionado en docs/01_sdd/flujos.md
        ↓
4. Crear branch: git checkout -b feature/<nombre-descriptivo>
        ↓
5. Verificar si hay .feature BDD aprobado en docs/07_tests/bdd/
   Si no existe → trabajar con el BA para crearlo primero (SKILL-05)
        ↓
6. Implementar (src/, n8n/, db/ según corresponda)
        ↓
7. Correr tests: npm run test && npm run test:bdd
        ↓
8. Actualizar CHANGELOG.md (sección Unreleased)
        ↓
9. Pull Request → revisión → merge a main
        ↓
10. Si hubo decisión técnica nueva → crear ADR en docs/08_adr/
```

### Cómo trabajar con el agente IA

**Inicio de sesión — prompt base del desarrollador:**

```
[CONTEXTO]
Soy el desarrollador del proyecto "<nombre del proyecto>".
El SDD está aprobado y estoy implementando la Fase <N>.

[DOCUMENTOS DE REFERENCIA]
Por favor, lee antes de comenzar:
1. docs/skills/SKILL-03-project-build.md
2. docs/02_contracts/<contrato-relevante>.json
3. docs/01_sdd/flujos.md (flujo relevante)
4. docs/01_sdd/politicas.md

[TAREA]
<tarea específica — ver ejemplos abajo>

[RESTRICCIONES]
- No modificar docs/00_contexto/ ni docs/01_sdd/
- No implementar nada que no esté en el contrato aprobado
- Si necesitás algo que no está en el contrato, señalarlo antes de improvisar
- Todo código generado debe incluir la entrada en CHANGELOG
```

**Ejemplo: implementar una API Route**

```
[TAREA]
Implementar la API Route POST /api/encargo que:
1. Recibe el payload definido en docs/02_contracts/webhook_encargo_recibir.json
2. Valida todos los campos requeridos (server-side)
3. Llama al webhook n8n usando la variable N8N_WEBHOOK_ENCARGO_RECIBIR
4. Devuelve la respuesta del webhook o el error correspondiente

Usar el patrón withAuth y withEncryption definido en 
docs/project_master_blueprint.md sección 6.3.

El archivo va en src/app/api/encargo/route.ts
```

**Ejemplo: exportar workflow n8n**

```
[TAREA]
Necesito documentar el workflow n8n "encargo_recibir" que acabo de construir.

Generá el archivo docs/03_workflows/encargo_recibir_design.md
con el diseño funcional del workflow:
- Inputs y outputs según el contrato docs/02_contracts/webhook_encargo_recibir.json
- Descripción de la lógica interna paso a paso
- Edge cases documentados

Además, indicame los pasos exactos para exportar el JSON 
desde n8n y dónde guardarlo.
```

**Ejemplo: actualizar CHANGELOG y hacer release**

```
[TAREA]
Completé la Fase 1 del proyecto. Ayudarme a:
1. Redactar las entradas del CHANGELOG para estas features:
   - Login con JWT implementado
   - Webhook de encargo funcionando
   - Validación de identidad por DNI
2. Definir qué versión semántica corresponde (era v0.1.0, ahora qué?)
3. Generar el texto del commit de release
```

### Convenciones que siempre se respetan

**Naming de archivos:**
```
Componentes React:    PascalCase.tsx         → LoginScreen.tsx
Utils / helpers:      camelCase.ts           → internalPost.ts
API Routes:           /api/<recurso>/<acción> → POST only
Migraciones DB:       NNN_descripcion.sql    → 001_init_usuarios.sql
Workflows n8n:        <dominio>_<accion>_v<N>.json
Commits:              type(scope): descripción
```

**Commits de agente IA:**
```
agent(claude): generate LoginScreen from contract auth_login_v1
agent(gemini): create n8n workflow encargo_recibir_v1
agent(chatgpt): draft migration 002_add_tareas_table
```

**Nunca commitear:**
- `.env.local`
- `cypress.env.json`
- Credenciales reales de n8n
- Passwords o API keys

### Cómo trabajar con BDD (escenarios de comportamiento)

Los escenarios BDD son el contrato de comportamiento entre el negocio y la implementación. Tu responsabilidad es implementar los step definitions, no escribir los `.feature`.

**El flujo correcto:**
1. El BA (con ayuda del agente) escribe el `.feature` en `docs/07_tests/bdd/`
2. El BA lo aprueba
3. Vos implementás el step definition en `cypress/e2e/`
4. Corrés `npm run test:bdd` para verificar

**Si el `.feature` no existe:**
No implementes sin él. Coordiná con el BA para crearlo primero. Usar SKILL-05 como guía.

**Para implementar un step definition:**
```
[TAREA]
Implementar el step definition para el escenario BDD:
docs/07_tests/bdd/encargo/recepcion.feature

El step definition va en cypress/e2e/encargo/recepcion.cy.ts.
Usar únicamente selectores data-testid.
Los datos de prueba van en cypress/fixtures/encargo/.
Seguir exactamente el patrón de SKILL-05.
```

### Checklist antes de hacer merge

- [ ] El código implementa exactamente lo que dice el contrato (sin más, sin menos)
- [ ] Tests pasando: `npm run test && npm run test:bdd`
- [ ] CHANGELOG.md actualizado con entrada en `[Unreleased]`
- [ ] `.env.example` actualizado si se agregó variable nueva
- [ ] Workflows n8n exportados a `n8n/workflows/` si aplica
- [ ] Sin archivos sensibles commiteados
- [ ] Si hubo decisión técnica → ADR creado o propuesto

---

## 7. Instructivo: Agente IA

### Tu rol en el proyecto

Los agentes IA son colaboradores de primera clase pero **operan bajo reglas estrictas**. No improvisan, no aprueban sus propios outputs y no toman decisiones que corresponden a humanos.

Este instructivo es para quien configura o trabaja con los agentes en Antigravity o Cowork.

### Reglas que el agente debe seguir siempre

Cuando configures o uses un agente en el proyecto, asegurate de que el agente conozca estas reglas (incluirlas en el system prompt o contexto inicial):

```
REGLAS DE OPERACIÓN:

1. CONTEXTO PRIMERO: Antes de generar cualquier artefacto, 
   leer docs/00_contexto/ y el contrato correspondiente en 
   docs/02_contracts/. Si no tengo acceso a estos archivos, 
   solicitarlos antes de proceder.

2. CONTRATOS COMO FUENTE DE VERDAD: Solo generar código o 
   artefactos alineados a los contratos aprobados. Si la tarea 
   no está cubierta por un contrato existente, señalarlo 
   explícitamente y NO proceder.

3. TRAZABILIDAD OBLIGATORIA: Todo artefacto generado debe 
   incluir la entrada correspondiente en CHANGELOG.md bajo 
   [Unreleased], con atribución [agent:<nombre>].

4. NO APROBAR MIS PROPIOS OUTPUTS: Los artefactos que afecten 
   contratos, SDD, ADRs o migraciones requieren revisión humana.

5. FALLBACK ANTE AMBIGÜEDAD: Si encuentro ambigüedad que impide 
   actuar con certeza, señalarla explícitamente y pedir 
   aclaración. Nunca asumir ni completar espacios en blanco.

6. SIN IMPROVISACIÓN EN SEGURIDAD: No modificar lógica de 
   autenticación, encriptación, cookies ni roles sin contrato 
   explícito y aprobación humana.
```

### Cómo configurar un agente en Antigravity

**System prompt base recomendado:**

```
Sos un agente de desarrollo especializado en proyectos que usan 
la plantilla ProjectBase. Tu stack de referencia es:
Next.js 16+ + n8n + PostgreSQL + AES-256-GCM + JWT + Cypress + BDD.

Antes de cualquier tarea, siempre:
1. Leer el skill correspondiente en docs/skills/
2. Leer el contexto del proyecto en docs/00_contexto/
3. Leer el contrato relevante en docs/02_contracts/

Reglas de operación:
- No generar código sin contrato aprobado
- No modificar docs/00_contexto/ ni docs/01_sdd/ sin aprobación humana
- Todo artefacto generado incluye entrada en CHANGELOG con [agent:<nombre>]
- Ante ambigüedad, señalar y pedir aclaración antes de proceder
- Los escenarios BDD siempre en español (Dado/Cuando/Entonces)

Cuando terminés una tarea, siempre indicar:
1. Qué archivos creaste o modificaste
2. La entrada sugerida para CHANGELOG.md
3. Si detectaste algo que podría requerir un ADR
```

### Qué puede y qué no puede hacer un agente

| ✅ Puede | ❌ No puede |
|----------|------------|
| Generar código siguiendo contratos aprobados | Modificar contratos sin aprobación del arquitecto |
| Proponer ADRs para revisión humana | Aprobar sus propios ADRs |
| Escribir en CHANGELOG (sección Unreleased) | Hacer releases o modificar versiones |
| Crear prompts en `docs/04_prompts/` | Modificar `docs/00_contexto/` sin intervención del BA |
| Generar escenarios BDD en español | Aprobar escenarios sin validación del BA |
| Exportar workflows n8n | Modificar migraciones ya aplicadas en producción |

### Routing de modelos por complejidad

No todos los modelos son iguales para todas las tareas. Usar el modelo correcto ahorra costo sin perder calidad:

| Tarea | Modelo recomendado |
|-------|-------------------|
| Decisiones arquitectónicas, ADRs | **Opus** (mayor razonamiento) |
| Generación de SDD, contratos, flujos | **Sonnet** (balance calidad/costo) |
| Formateo, validación JSON, tareas mecánicas | **Haiku** (menor costo) |
| Generación de escenarios BDD | **Sonnet** |
| Generación de código siguiendo contratos | **Sonnet** |

---

## 8. Ciclo de vida y handoffs entre actores

Este diagrama muestra el flujo completo del proyecto y qué actor hace qué en cada etapa:

```
┌─────────────────────────────────────────────────────────────────┐
│                    CICLO DE VIDA COMPLETO                        │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  [BA]                                                           │
│  ├── Completa docs/00_contexto/ (5 archivos)                    │
│  ├── Aprueba el contexto (Estado: aprobado en proyecto.md)      │
│  └── HANDOFF → Notifica al arquitecto                           │
│                         ↓                                       │
│  [Arquitecto]                                                   │
│  ├── Valida que el contexto es suficiente                        │
│  ├── Genera docs/01_sdd/ (4 archivos)                           │
│  ├── Crea docs/02_contracts/ (agentes + webhooks)               │
│  ├── Diseña docs/03_workflows/ y docs/05_database/              │
│  ├── Define docs/09_backlog/fases.md con el BA                  │
│  ├── Registra ADRs en docs/08_adr/                              │
│  └── HANDOFF → Notifica a BA (validación) y a desarrolladores   │
│                         ↓                                       │
│  [BA — validación del SDD]                                      │
│  ├── Revisa que el SDD refleja el contexto aprobado             │
│  └── Aprueba o solicita ajustes al arquitecto                   │
│                         ↓                                       │
│  [BA + Ingeniero — BDD]                                         │
│  ├── BA describe comportamientos en lenguaje natural            │
│  ├── Agente IA genera .feature en español                       │
│  ├── BA valida y aprueba el .feature                            │
│  └── HANDOFF → Ingeniero implementa step definitions            │
│                         ↓                                       │
│  [Desarrollador]                                                │
│  ├── Lee contrato → implementa feature                          │
│  ├── Implementa step definitions BDD                            │
│  ├── Corre tests: npm run test && npm run test:bdd              │
│  ├── Actualiza CHANGELOG                                        │
│  └── Pull Request → revisión → merge                            │
│                         ↓                                       │
│  [Arquitecto — release]                                         │
│  ├── Verifica que la fase está completa                         │
│  ├── Hace el release en CHANGELOG (versiona)                    │
│  ├── Crea tag Git: git tag vX.Y.Z                               │
│  └── Notifica que se puede comenzar la siguiente fase           │
│                         ↓                                       │
│               Repetir desde BDD para la siguiente fase          │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

### Handoff BA → Arquitecto

**Cuándo ocurre:** Cuando `docs/00_contexto/proyecto.md` tiene `Estado: aprobado`.

**Qué entrega el BA:**
- Los 5 archivos de `docs/00_contexto/` completos
- CHANGELOG actualizado con la entrada de aprobación del contexto

**Qué espera el arquitecto:**
- Contexto sin `<completar>` ni secciones vacías
- Scope OUT definido explícitamente
- Al menos un objetivo con KPI
- Decisiones clave registradas

---

### Handoff Arquitecto → Desarrolladores

**Cuándo ocurre:** Cuando el SDD está aprobado y el backlog tiene fases definidas.

**Qué entrega el arquitecto:**
- `docs/01_sdd/` completo (4 archivos con contenido real)
- `docs/02_contracts/` con al menos los contratos de la Fase 1
- `docs/09_backlog/fases.md` con tareas y criterios de cierre
- CHANGELOG actualizado

**Qué espera el desarrollador:**
- Tener el contrato antes de escribir código
- Tener el diseño del workflow antes de construirlo en n8n
- Tener el `.feature` BDD aprobado antes de implementar el step definition

---

### Handoff Desarrollador → Arquitecto (fin de fase)

**Cuándo ocurre:** Cuando todas las tareas de la fase están completas y los tests pasan.

**Qué entrega el desarrollador:**
- Código mergeado a `main`
- Tests pasando (unit + BDD)
- CHANGELOG con todas las entradas de la fase
- `.env.example` actualizado
- Workflows n8n exportados

**Qué hace el arquitecto:**
- Verifica el checklist de cierre de fase
- Hace el release en CHANGELOG
- Crea el tag Git
- Notifica al equipo para comenzar la siguiente fase

---

## 9. Cómo comunicar el estado del proyecto

### El CHANGELOG como fuente de verdad

Antes de enviar cualquier actualización de estado al equipo, verificar que el CHANGELOG refleje la realidad. Si no está en el CHANGELOG, no pasó formalmente.

### Plantillas de comunicación por evento

**Contexto aprobado (BA → Arquitecto):**
```
Asunto: [<PROYECTO>] Contexto aprobado ✅

El contexto está completo y aprobado.

Resumen de lo definido:
- Propósito: <una línea>
- Scope: <N ítems IN, M ítems OUT>
- Decisiones clave: <N decisiones registradas>
- Stakeholders: <lista breve>

Próximo paso para vos: generar el SDD (SKILL-02).
Repo: <url> | Branch: main | Archivo de inicio: docs/00_contexto/
```

**SDD aprobado (Arquitecto → Desarrolladores):**
```
Asunto: [<PROYECTO>] SDD aprobado — pueden arrancar ✅

El SDD está completo y aprobado por BA y arquitecto.

Qué está disponible:
- Arquitectura definida en docs/01_sdd/arquitectura.md
- N flujos con edge cases en docs/01_sdd/flujos.md
- Contratos de agentes en docs/02_contracts/
- N fases en docs/09_backlog/fases.md

Primer paso: leer el SDD completo y arrancar con la Fase 0.
Skill de referencia: SKILL-03-project-build.md
Repo: <url>
```

**Feature completada (Desarrollador → Arquitecto / equipo):**
```
Asunto: [<PROYECTO>] Feature: <nombre> completada ✅

PR mergeado. Tests pasando.

Qué se implementó: <descripción breve orientada al negocio>
Tests BDD: <N escenarios pasando>
CHANGELOG: actualizado en [Unreleased]
Archivos clave: <lista de archivos principales>

Próxima tarea del backlog: <nombre de la siguiente tarea>
```

**Cierre de fase (Arquitecto → equipo):**
```
Asunto: [<PROYECTO>] Fase <N> cerrada — release v<X.Y.Z> ✅

La Fase <N> está cerrada.

Qué se entregó: <resumen de lo que puede hacer el sistema ahora>
Release: v<X.Y.Z> — ver CHANGELOG.md para detalle
Tests: <N escenarios BDD pasando>

Próxima fase: Fase <N+1> — <descripción breve>
Fecha estimada de inicio: <fecha>
```

**Solicitud de revisión (cualquier actor):**
```
Asunto: [<PROYECTO>] Revisión requerida: <qué necesita revisión>

Necesito revisión de: <archivo o artefacto específico>
Contexto: <por qué necesita revisión>
Qué esperás que haga el revisor: <aprobar / sugerir cambios / validar>
Tiempo estimado de revisión: <estimación>

Archivo: <url o path en el repo>
```

### Comunicación en GitHub (si usan Issues o PRs)

**Template de Pull Request:**
```markdown
## Qué hace este PR

<!-- Descripción orientada al negocio, no técnica -->

## Contrato que implementa

<!-- docs/02_contracts/<archivo>.json -->

## Checklist

- [ ] El código implementa exactamente lo que dice el contrato
- [ ] Tests pasando: npm run test && npm run test:bdd
- [ ] CHANGELOG.md actualizado
- [ ] .env.example actualizado (si aplica)
- [ ] Sin archivos sensibles commiteados
- [ ] ADR creado si hubo decisión técnica
```

**Template de Issue para reportar bloqueo:**
```markdown
## Bloqueado en: <descripción breve>

**Rol:** BA / Arquitecto / Desarrollador
**Fase actual:** Fase <N>
**Tarea en el backlog:** <nombre de la tarea>

**Descripción del bloqueo:**
<!-- Qué necesitás para poder continuar -->

**Archivos relevantes:**
<!-- Links a los archivos del repo relacionados -->

**Quién puede desbloquear:**
<!-- BA / Arquitecto / Desarrollador -->
```

---

## 10. Errores frecuentes y cómo evitarlos

### Errores del BA

**❌ Empezar el alcance con soluciones técnicas**
```
Mal: "El sistema debe tener una API REST con endpoints POST"
Bien: "El sistema debe permitir que Dodilix envíe solicitudes de documentación"
```

**❌ Dejar el scope OUT vacío**
Un scope OUT vacío genera suposiciones técnicas costosas. Si no sabés qué poner, preguntale al agente:
```
¿Qué cosas relacionadas con este tipo de sistema normalmente quedan 
fuera del alcance? Ayudarme a definir el scope OUT.
```

**❌ No registrar las decisiones**
Cada vez que en una reunión o conversación se resuelve algo ("vamos a usar WhatsApp", "el SLA es 48 horas"), eso es una decisión que va en `decisiones.md`. Si no está registrada, el arquitecto puede tomar una decisión técnica diferente.

**❌ Cambiar el contexto sin notificar al arquitecto**
Si el BA modifica `docs/00_contexto/` después de que el arquitecto ya comenzó el SDD, debe notificar inmediatamente. El SDD puede quedar inconsistente.

---

### Errores del Arquitecto

**❌ Generar el SDD sin leer las decisiones del BA**
El archivo `decisiones.md` contiene restricciones de negocio críticas (SLA, reintentos, formatos, horarios). No leerlo produce un SDD que viola requisitos del negocio.

**❌ Crear contratos genéricos**
Un contrato con `"can_do": ["todo"]` o `"cannot_do": []` no sirve. Los contratos deben reflejar el scope real del agente en el contexto del proyecto.

**❌ No documentar las alternativas en los ADRs**
Un ADR sin alternativas consideradas no es útil. Si dentro de 6 meses alguien llega y no sabe por qué se eligió X, el ADR debe responder esa pregunta.

**❌ Dar el SDD como "listo" sin validación del BA**
El BA debe leer el SDD y confirmar que los flujos técnicos reflejan lo que el negocio definió. Sin esa validación, el SDD no está formalmente aprobado.

---

### Errores del Desarrollador

**❌ Implementar sin leer el contrato**
El contrato define exactamente qué inputs acepta el endpoint, qué outputs produce y cuáles son los error cases. Implementar sin leerlo produce código que no está alineado al sistema.

**❌ Hacer merge sin actualizar el CHANGELOG**
El CHANGELOG es obligatorio. Sin entrada, el cambio no existe formalmente y el ciclo de release queda roto.

**❌ Usar selectores CSS en los step definitions BDD**
```
❌ cy.get('.btn-login').click()
✅ cy.get('[data-testid="btn-login"]').click()
```
Los selectores CSS se rompen con cualquier cambio de diseño. Los `data-testid` son estables.

**❌ Commitear `.env.local` o `cypress.env.json`**
Estos archivos contienen secrets reales. Si los commiteás por error, rotar inmediatamente todas las credenciales expuestas.

---

### Errores con los agentes IA

**❌ Dar prompts vagos**
```
❌ "Generame el código del login"
✅ "Implementar src/app/api/auth/login/route.ts siguiendo el contrato 
    docs/02_contracts/webhook_usuarios_login.json y el patrón withAuth 
    de docs/project_master_blueprint.md sección 6.3"
```

**❌ No dar los documentos de referencia**
Un agente sin contexto produce código genérico que no está alineado al proyecto. Siempre adjuntar o indicar los archivos relevantes.

**❌ Aceptar outputs del agente sin revisión**
Los agentes proponen. Los humanos aprueban. Todo artefacto que afecte contratos, SDD, ADRs o migraciones debe ser revisado antes de commitearse.

**❌ Pedirle al agente que "continúe" sin contexto**
Los agentes no tienen memoria entre sesiones (a menos que uses Cowork con acceso al repo). Siempre iniciar cada sesión con el contexto completo.

---

## Referencia rápida: ¿quién hace qué?

| Tarea | BA | Arquitecto | Desarrollador | Agente IA |
|-------|----|-----------|--------------|-----------| 
| Completar `docs/00_contexto/` | ✅ Responsable | Revisa | Lee | Asiste al BA |
| Aprobar el contexto | ✅ Aprueba | Valida técnico | — | — |
| Generar `docs/01_sdd/` | Valida | ✅ Responsable | Lee | Asiste al arquitecto |
| Crear contratos `docs/02_contracts/` | — | ✅ Responsable | Lee | Asiste al arquitecto |
| Escribir `.feature` BDD | ✅ Aprueba | — | Implementa steps | Genera el draft |
| Implementar código | — | Revisa | ✅ Responsable | Asiste al desarrollador |
| Crear ADRs | — | ✅ Responsable | Propone | Redacta el draft |
| Actualizar CHANGELOG | Cuando aprueba contexto | Cuando aprueba SDD/ADR | Antes de cada merge | Al generar artefactos |
| Hacer releases | — | ✅ Responsable | — | — |
| Aprobar merges | — | ✅ Responsable | — | — |

---

*ProjectBase — construido para durar, documentado para escalar, trazable por diseño.*
*Este instructivo aplica a cualquier proyecto basado en la plantilla ProjectBase.*

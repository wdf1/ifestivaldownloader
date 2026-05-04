# ADR-002: Adopción de BDD con Gherkin en Español
**Estado**: accepted
**Fecha**: 2025-04-24
**Autores**: Arquitecto del Proyecto
**Contexto del proyecto**: ProjectBase — Plantilla general para nuevos proyectos
**Relacionado con**: ADR-001 (Stack Tecnológico Base)

---

## Contexto

La plantilla ProjectBase opera con dos colaboradores principales: un BA que define el comportamiento esperado del sistema y un ingeniero que lo implementa. En equipos con nivel de madurez variable y BAs sin experiencia técnica profunda, existe un gap recurrente entre lo que el negocio define y lo que se implementa.

El SDD (ya adoptado) resuelve el contrato técnico entre componentes. Pero no resuelve el contrato de comportamiento entre el negocio y la implementación: qué debe ver el usuario, qué debe pasar cuando algo falla, qué roles pueden hacer qué. Sin un mecanismo formal para este contrato, las interpretaciones divergen y el retrabajo es inevitable.

Se necesita una práctica que:
- Sea comprensible por el BA sin conocimientos técnicos.
- Sea ejecutable por herramientas de testing sin ambigüedad.
- Sea generada y validada por agentes IA en Antigravity.
- No requiera alta disciplina de equipo para sostenerse.
- Funcione en español, el idioma del equipo.

---

## Decisión

Adoptar **BDD (Behavior-Driven Development) con Gherkin en español** como práctica estándar de especificación de comportamiento en ProjectBase, implementado con **Cypress + `@badeball/cypress-cucumber-preprocessor`**.

Los escenarios Gherkin se escriben en español usando las keywords nativas (`Dado / Cuando / Entonces / Y / Pero / Característica / Escenario / Esquema del escenario / Antecedentes / Ejemplos`).

Los archivos `.feature` viven en `docs/07_tests/bdd/` como especificación de negocio, y los step definitions en `cypress/e2e/` como implementación técnica.

Se adoptan tres niveles de escritura para acomodar distintos niveles de madurez del BA: generación por agente IA con validación del BA (Nivel 1), descripción en lenguaje natural convertida por agente IA (Nivel 2), y escritura directa por el BA (Nivel 3).

---

## Alternativas consideradas

### Opción A: TDD (Test-Driven Development) en vez de BDD
- **Pros**: feedback inmediato al desarrollador, cobertura de código alta, práctica conocida.
- **Contras**: opera a nivel de unidad de código, no de comportamiento de negocio. El BA no puede leer ni validar los tests unitarios. Requiere alta disciplina de ciclo rojo-verde-refactor que ralentiza el arranque. Con n8n manejando la lógica pesada, la capa Next.js es delgada y hay poco que cubrir con TDD.
- **Por qué se descartó**: no resuelve el gap BA-ingeniero. Agrega fricción sin el beneficio proporcional para este perfil de proyecto.

### Opción B: TDD + BDD (los dos juntos)
- **Pros**: cobertura completa en todos los niveles.
- **Contras**: doble overhead de proceso. En equipos con nivel de madurez bajo, sostener dos prácticas simultáneas es inviable. El costo de adopción supera el beneficio para proyectos de mediana escala.
- **Por qué se descartó**: el paradigma de ProjectBase es desarrollo ultra rápido y profesional. BDD solo cubre el gap más crítico (BA-ingeniero) con el menor overhead posible.

### Opción C: Cucumber.js standalone (sin Cypress)
- **Pros**: más liviano, corre en Node puro sin browser.
- **Contras**: Cypress ya está en el stack (ADR-001). Mantener dos frameworks de test agrega complejidad. Cypress con cucumber-preprocessor provee la misma funcionalidad Gherkin más la ejecución en navegador real, que es donde el usuario interactúa.
- **Por qué se descartó**: Cypress es la herramienta ya definida; extenderla es más simple que agregar una nueva.

### Opción D: Playwright con Gherkin
- **Pros**: moderno, rápido, multi-browser nativo.
- **Contras**: el equipo no tiene experiencia con Playwright. Cambiar la herramienta de e2e definida en ADR-001 requiere justificación adicional. La integración Gherkin en Playwright es menos madura que en Cypress.
- **Por qué se descartó**: consistencia de stack > preferencia tecnológica puntual. Si el proyecto escala y requiere multi-browser, evaluar en ADR posterior.

### Opción E: Solo documentación de escenarios (sin ejecución automatizada)
- **Pros**: cero overhead técnico, accesible para cualquier nivel.
- **Contras**: sin ejecución automatizada, los escenarios quedan desactualizados rápidamente. Una especificación que no se ejecuta es una especificación que miente. El valor real del BDD es que el contrato de negocio es verificable en cada deploy.
- **Por qué se descartó**: sin ejecución automatizada, BDD es solo documentación decorativa.

---

## Consecuencias

### Positivas
- El BA puede leer, validar y proponer escenarios en español sin conocimiento técnico.
- Los agentes IA generan escenarios Gherkin alineados al contexto del proyecto con alta precisión.
- Cada escenario que pasa es evidencia de que el sistema hace lo que el negocio pidió.
- El gap BA-ingeniero se formaliza y reduce: el `.feature` aprobado es el contrato de comportamiento.
- CI ejecuta los escenarios en cada push: regresiones detectadas automáticamente.
- Los tres niveles de escritura permiten adopción gradual sin forzar madurez que no existe.

### Negativas / Deuda técnica
- Requiere que los ingenieros mantengan `data-testid` en todos los elementos interactivos — disciplina adicional de código.
- Los step definitions pueden crecer y volverse difíciles de mantener si no se reutilizan correctamente. Mitigación: `cypress/support/step_definitions/common.ts` para steps compartidos.
- Si el BA cambia un escenario sin coordinar con el ingeniero, el CI falla hasta que se actualice el step definition. Esto es feature, no bug: hace visible la inconsistencia.
- Agregar `cypress-cucumber-preprocessor` introduce una dependencia adicional en el build. Riesgo bajo: la librería es madura y activamente mantenida.

### Restricciones permanentes derivadas de esta decisión
- **Todos los archivos `.feature` se escriben en español.** No se aceptan PRs con keywords en inglés.
- **Un `.feature` sin aprobación del BA no es un contrato válido.**
- **Los step definitions usan `data-testid` exclusivamente** como selectores. No se aceptan selectores por clase CSS o ID.

### ADRs relacionados
- Extiende: ADR-001 (agrega Cypress + cucumber-preprocessor al stack de testing).
- Si en el futuro se adopta TDD → crear ADR-NNN documentando la coexistencia con BDD.

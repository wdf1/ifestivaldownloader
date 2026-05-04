---
name: project-bdd
description: Guía al BA y al ingeniero en la escritura, validación y ejecución de escenarios BDD con Gherkin en español. Activar cuando se deban escribir o revisar archivos .feature, cuando el BA describa un comportamiento esperado del sistema en lenguaje natural, cuando se configure Cypress con cucumber-preprocessor, cuando se ejecuten tests BDD, cuando un agente IA deba generar escenarios Gherkin a partir del contexto o el SDD, o ante preguntas como "¿cómo escribo un escenario?", "¿el test BDD está bien?", "¿qué es Dado/Cuando/Entonces?". También activar si se detectan keywords en inglés mezcladas en archivos .feature.
---

# SKILL-05 — BDD con Gherkin en Español (BA + Ingeniero)

Este skill guía la escritura, validación y ejecución de escenarios de comportamiento usando **Gherkin en español**. Es el puente formal entre lo que el BA define en `docs/00_contexto/` y lo que el ingeniero implementa y testea.

Los archivos `.feature` viven en `docs/07_tests/bdd/` (especificación legible por el BA) y se ejecutan desde `cypress/e2e/` (implementación técnica). Ambos están sincronizados: un `.feature` sin step definitions no ejecuta; un step definition sin `.feature` no tiene contrato de negocio.

---

## Prerequisitos

- `docs/00_contexto/` aprobado (SKILL-01).
- Al menos un flujo definido en `docs/01_sdd/flujos.md` (SKILL-02).
- Cypress + `cypress-cucumber-preprocessor` instalado (ver sección Setup).

---

## Palabras clave Gherkin en español

| Keyword español | Equivalente inglés | Uso |
|----------------|-------------------|-----|
| `Característica` | `Feature` | Nombre de la funcionalidad |
| `Escenario` | `Scenario` | Caso de uso específico |
| `Esquema del escenario` | `Scenario Outline` | Escenario parametrizado |
| `Dado` | `Given` | Contexto inicial (estado del sistema) |
| `Cuando` | `When` | Acción que realiza el usuario |
| `Entonces` | `Then` | Resultado esperado verificable |
| `Y` | `And` | Continuación de Dado/Cuando/Entonces |
| `Pero` | `But` | Excepción o condición negativa |
| `Ejemplos` | `Examples` | Tabla de datos para Esquema del escenario |
| `Antecedentes` | `Background` | Pasos comunes a todos los escenarios |

**Regla absoluta**: nunca mezclar keywords en español e inglés en el mismo archivo `.feature`. El CI falla si detecta mezcla.

---

## Los tres niveles de escritura

### Nivel 1 — El agente genera, el BA valida
Para BAs sin experiencia en Gherkin o con poco tiempo.

**Flujo:**
1. El BA describe el comportamiento en lenguaje natural en `docs/00_contexto/` o en chat.
2. El agente IA lee el contexto y el flujo SDD correspondiente.
3. El agente genera el `.feature` completo en español.
4. El BA lee, valida y aprueba o pide ajustes en lenguaje natural.
5. El agente incorpora los ajustes.

**Prompt base para el agente:**
```
Leé docs/00_contexto/proyecto.md y docs/01_sdd/flujos.md.
Generá un archivo .feature en español para el flujo "<nombre del flujo>".
Usá únicamente keywords Gherkin en español (Dado/Cuando/Entonces/Y/Pero).
Incluí al menos: escenario happy path, un escenario de error y un escenario de borde.
Guardá en docs/07_tests/bdd/<nombre>.feature
```

### Nivel 2 — BA propone, agente convierte
Para BAs con algo de experiencia que pueden describir comportamientos estructurados.

**Flujo:**
1. El BA escribe en lenguaje libre: *"Cuando el usuario ingresa credenciales incorrectas tres veces, el sistema debe bloquear la cuenta por 15 minutos y mostrar un mensaje claro."*
2. El agente convierte a Gherkin en español.
3. El BA valida que el escenario refleja exactamente su intención.

### Nivel 3 — BA escribe directamente
Para BAs con experiencia en BDD. Usar el template en `docs/07_tests/feature-template.feature` como base.

---

## Estructura de archivos BDD

```
docs/07_tests/bdd/          ← Especificación (legible por BA, versionada)
  ├── auth/
  │   ├── login.feature
  │   └── logout.feature
  ├── usuarios/
  │   └── gestion-usuarios.feature
  └── <dominio>/
      └── <funcionalidad>.feature

cypress/
  ├── e2e/                  ← Step definitions (código, solo ingenieros)
  │   ├── auth/
  │   │   └── login.cy.ts
  │   └── usuarios/
  │       └── gestion-usuarios.cy.ts
  ├── support/
  │   ├── commands.ts       ← Comandos Cypress reutilizables
  │   └── step_definitions/ ← Step definitions compartidas
  │       └── common.ts
  └── fixtures/             ← Datos de prueba (JSON)
```

**Regla de naming**: el archivo `.feature` y su step definition tienen el mismo nombre. `login.feature` → `login.cy.ts`.

---

## Anatomía de un escenario bien escrito

```gherkin
# Característica: describe la funcionalidad de negocio, no la técnica
Característica: Autenticación de usuarios internos
  Como administrador del sistema
  Quiero poder iniciar sesión con mis credenciales
  Para acceder a las funcionalidades según mi rol

  # Antecedentes: pasos comunes a todos los escenarios de esta característica
  Antecedentes:
    Dado que el sistema está disponible
    Y existe el usuario "jperez" con rol "analista" en el sistema

  # Escenario happy path: el caso que siempre debe funcionar
  Escenario: Inicio de sesión exitoso con credenciales válidas
    Dado que estoy en la pantalla de inicio de sesión
    Cuando ingreso el usuario "jperez" y la contraseña correcta
    Entonces debo ver el dashboard con el saludo "Bienvenido, Juan Pérez"
    Y mi rol visible debe ser "Analista"

  # Escenario de error: qué pasa cuando algo sale mal
  Escenario: Inicio de sesión fallido con contraseña incorrecta
    Dado que estoy en la pantalla de inicio de sesión
    Cuando ingreso el usuario "jperez" y una contraseña incorrecta
    Entonces debo ver el mensaje "Credenciales inválidas"
    Y debo seguir en la pantalla de inicio de sesión

  # Escenario parametrizado: múltiples casos con la misma lógica
  Esquema del escenario: Validación de campos obligatorios
    Dado que estoy en la pantalla de inicio de sesión
    Cuando dejo el campo "<campo>" vacío e intento ingresar
    Entonces debo ver el mensaje de error "<mensaje>"

    Ejemplos:
      | campo      | mensaje                        |
      | usuario    | El usuario es obligatorio      |
      | contraseña | La contraseña es obligatoria   |
```

---

## Reglas de escritura de escenarios

### Lo que un buen escenario HACE

- Describe comportamiento observable por el usuario, no implementación técnica.
- Usa lenguaje del dominio de negocio: las palabras que usa el BA, no el ingeniero.
- Es independiente: no depende del orden de ejecución de otros escenarios.
- Tiene un único propósito: happy path, error específico o caso borde.
- El `Entonces` es siempre verificable y concreto.

### Lo que un buen escenario NO HACE

- ❌ `Cuando hago click en el botón con id="btn-login"` → describe HTML, no comportamiento.
- ❌ `Entonces la tabla usuarios tiene updated_at != null` → describe DB, no comportamiento.
- ❌ `Dado que ejecuté el migration 003` → implementación, no contexto de negocio.
- ❌ Escenarios que dependen de datos creados por otro escenario anterior.
- ❌ Más de una acción principal en un `Cuando`.

### Señales de que un escenario necesita revisión

- Tiene más de 7-8 pasos → dividirlo en dos escenarios.
- El `Entonces` dice "no hay errores" → demasiado vago, especificar qué se ve.
- Mezcla `Dado`/`Cuando`/`Entonces` con lógica técnica → reescribir en lenguaje de negocio.
- El BA no puede leerlo y entenderlo sin ayuda → reescribir.

---

## Cobertura mínima por funcionalidad

Cada funcionalidad implementada debe tener al menos:

| Tipo de escenario | Obligatorio |
|-------------------|-------------|
| Happy path completo | ✅ Siempre |
| Error de validación de input | ✅ Siempre |
| Acceso sin autenticación | ✅ Si la ruta es protegida |
| Acceso con rol incorrecto | ✅ Si hay RBAC |
| Caso borde relevante | ⚠️ Recomendado |
| Esquema parametrizado | ⚠️ Si hay múltiples variantes similares |

---

## Ejecutar los tests BDD

```bash
# Todos los escenarios BDD
npm run test:bdd

# Solo un archivo .feature específico
npm run test:bdd -- --spec "cypress/e2e/auth/login.cy.ts"

# Modo interactivo (Cypress UI)
npm run cypress:open

# En CI (headless)
npm run test:bdd:ci
```

---

## Checklist BDD por funcionalidad

- [ ] `.feature` escrito en español con keywords correctas
- [ ] Revisado y aprobado por el BA (Nivel 1 o 2) o escrito por el BA (Nivel 3)
- [ ] Cubre happy path + al menos un escenario de error
- [ ] Sin referencias a implementación técnica (HTML, DB, código)
- [ ] Step definitions implementadas en `cypress/e2e/`
- [ ] Tests ejecutan sin errores: `npm run test:bdd`
- [ ] Registrado en CHANGELOG.md sección Unreleased
- [ ] Archivo `.feature` commiteado en `docs/07_tests/bdd/`

---

## Flujo de trabajo integrado con SDD

```
docs/01_sdd/flujos.md        ← Define el flujo técnico
        ↓
docs/07_tests/bdd/*.feature  ← BDD traduce a comportamiento observable
        ↓
cypress/e2e/*.cy.ts           ← Ingeniero implementa los steps
        ↓
npm run test:bdd              ← Validación automatizada
        ↓
CHANGELOG.md                  ← Registro del escenario agregado
```

---

## Lo que este skill no hace

- No reemplaza al SDD: BDD describe comportamiento, SDD describe arquitectura.
- No reemplaza los tests unitarios si el proyecto los requiere.
- No aprueba `.feature` sin revisión del BA (Nivel 1 y 2 requieren validación).
- No modifica `docs/00_contexto/` ni `docs/01_sdd/`.
- No genera step definitions automáticamente sin contrato aprobado.

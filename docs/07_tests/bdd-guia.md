# Guía BDD — Comportamiento en Español
> *Guía práctica para el BA y el ingeniero. Sin tecnicismos innecesarios.*
> *Si sos BA y es tu primera vez con BDD, empezá por la sección "Para el BA".*
> *Si sos ingeniero, empezá por la sección "Para el ingeniero".*

---

## ¿Qué es BDD y por qué lo usamos?

BDD (Behavior-Driven Development) es una forma de describir cómo debe comportarse el sistema usando ejemplos concretos escritos en lenguaje de negocio. No es código. No es documentación técnica. Es la conversación entre el BA y el ingeniero capturada en un formato que ambos entienden **y que la máquina puede ejecutar**.

**El problema que resuelve:**
Sin BDD, el BA escribe requisitos en Word o Notion, el ingeniero los interpreta a su manera, y al final el sistema hace algo diferente a lo que el negocio esperaba. Con BDD, el escenario es el contrato: si el test pasa, el sistema hace lo que el negocio pidió.

**En este proyecto:** los escenarios se escriben en español usando palabras clave Gherkin (`Dado / Cuando / Entonces`) y se ejecutan automáticamente con Cypress.

---

## Para el BA

### Cómo describir un comportamiento

No necesitás saber programar. Solo tenés que pensar en ejemplos concretos:

**En vez de escribir:** *"El sistema debe validar las credenciales del usuario."*

**Escribí:** *"Cuando Juan ingresa su usuario y contraseña correctos y hace clic en Ingresar, el sistema lo lleva al dashboard y le muestra su nombre."*

La diferencia es que el segundo ejemplo es concreto, tiene un actor (Juan), una acción (ingresar credenciales) y un resultado verificable (llega al dashboard, ve su nombre).

### La estructura básica que siempre se repite

```
DADO QUE  →  así está el sistema antes de que pase algo
CUANDO    →  esto es lo que hace el usuario
ENTONCES  →  esto es lo que el usuario ve o puede hacer después
```

### Ejemplos en lenguaje natural que el agente puede convertir

El BA puede escribir así y el agente IA lo convierte a Gherkin:

> *"Cuando un usuario intenta ingresar con una contraseña incorrecta, el sistema le muestra un mensaje de error y no lo deja entrar. Si falla tres veces seguidas, le avisa que su cuenta fue bloqueada temporalmente."*

> *"Solo los administradores pueden crear nuevos usuarios. Si un analista intenta entrar a la pantalla de gestión de usuarios, el sistema lo redirige al dashboard con un mensaje que dice que no tiene permisos."*

> *"Cuando se crea un usuario nuevo, el sistema pide nombre, apellido, usuario, contraseña y rol. Si alguno de esos campos está vacío, el botón de guardar no hace nada y aparece un mensaje indicando cuál campo falta."*

### Lo que el BA valida en un `.feature` generado

Cuando el agente genera el escenario, el BA verifica:

- ¿El escenario describe lo que yo quise decir?
- ¿El resultado (`Entonces`) es lo que el usuario va a ver en pantalla?
- ¿Falta algún caso que se me ocurre ahora?
- ¿El lenguaje es claro para alguien que no conoce el sistema?

Si algo no está claro → describilo en lenguaje natural y el agente lo ajusta.

---

## Para el ingeniero

### Setup inicial

```bash
# Instalar dependencias BDD
npm install --save-dev cypress \
  @badeball/cypress-cucumber-preprocessor \
  @bahmutov/cypress-esbuild-preprocessor

# Verificar que Cypress levanta
npx cypress open
```

### Estructura de carpetas que debés respetar

```
docs/07_tests/bdd/          ← .feature files (especificación del BA)
cypress/
  ├── e2e/                  ← step definitions (.cy.ts)
  ├── support/
  │   ├── commands.ts
  │   └── step_definitions/
  │       └── common.ts     ← steps reutilizables entre features
  └── fixtures/             ← datos de prueba en JSON
```

### Cómo implementar un step definition

Dado este escenario en `docs/07_tests/bdd/auth/login.feature`:

```gherkin
Dado que estoy en la pantalla de inicio de sesión
Cuando ingreso el usuario "jperez" y la contraseña correcta
Entonces debo ver el dashboard con el saludo "Bienvenido, Juan Pérez"
```

La implementación en `cypress/e2e/auth/login.cy.ts`:

```typescript
import { Given, When, Then } from '@badeball/cypress-cucumber-preprocessor';

Given('que estoy en la pantalla de inicio de sesión', () => {
  cy.visit('/');
});

When('ingreso el usuario {string} y la contraseña correcta', (usuario: string) => {
  cy.get('[data-testid="input-usuario"]').type(usuario);
  cy.get('[data-testid="input-password"]').type(Cypress.env('TEST_PASSWORD'));
  cy.get('[data-testid="btn-ingresar"]').click();
});

Then('debo ver el dashboard con el saludo {string}', (saludo: string) => {
  cy.get('[data-testid="saludo-usuario"]').should('contain', saludo);
});
```

### Convención de `data-testid`

Los selectores de Cypress **siempre** usan `data-testid`, nunca clases CSS ni IDs. Esto desacopla los tests del diseño visual.

```tsx
// ✅ Correcto
<button data-testid="btn-ingresar">Ingresar</button>

// ❌ Incorrecto — frágil ante cambios de estilo
<button className="btn-primary">Ingresar</button>
```

### Steps reutilizables en `common.ts`

Steps que aplican a múltiples features van en `cypress/support/step_definitions/common.ts`:

```typescript
import { Given } from '@badeball/cypress-cucumber-preprocessor';

Given('que el sistema está disponible', () => {
  cy.visit('/api/health').its('body.ok').should('eq', true);
  cy.visit('/');
});

Given('que estoy autenticado como {string} con rol {string}',
  (usuario: string, rol: string) => {
    cy.fixture(`usuarios/${rol}`).then((userData) => {
      cy.request('POST', '/api/auth/login', {
        username: usuario,
        password: userData.password
      });
    });
  }
);
```

### Datos de prueba en fixtures

```
cypress/fixtures/
  ├── usuarios/
  │   ├── administrador.json
  │   ├── analista.json
  │   └── supervisor.json
  └── <dominio>/
      └── <entidad>.json
```

```json
// cypress/fixtures/usuarios/administrador.json
{
  "username": "admin_test",
  "password": "Test1234!",
  "alias": "Administrador Test",
  "rol": "administrador"
}
```

### Scripts npm disponibles

```bash
npm run test:bdd          # Todos los escenarios (headless)
npm run test:bdd:ci       # CI mode (sin video, sin screenshots en éxito)
npm run cypress:open      # Cypress UI interactivo
```

---

## Ejemplos completos por dominio

### Autenticación

```gherkin
Característica: Autenticación de usuarios
  Como usuario interno del sistema
  Quiero poder iniciar y cerrar sesión de forma segura
  Para acceder solo a las funcionalidades de mi rol

  Antecedentes:
    Dado que el sistema está disponible
    Y existe el usuario "jperez" con rol "analista" en el sistema

  Escenario: Inicio de sesión exitoso
    Dado que estoy en la pantalla de inicio de sesión
    Cuando ingreso el usuario "jperez" y la contraseña correcta
    Entonces debo ver el dashboard
    Y debo ver mi nombre "Juan Pérez" en el encabezado
    Y debo ver mi rol "Analista" en el menú

  Escenario: Credenciales incorrectas
    Dado que estoy en la pantalla de inicio de sesión
    Cuando ingreso el usuario "jperez" y una contraseña incorrecta
    Entonces debo ver el mensaje "Credenciales inválidas"
    Y debo seguir en la pantalla de inicio de sesión

  Escenario: Cierre de sesión
    Dado que estoy autenticado como "jperez" con rol "analista"
    Cuando hago clic en "Cerrar sesión"
    Entonces debo ser redirigido a la pantalla de inicio de sesión
    Y no debo poder acceder al dashboard sin volver a autenticarme
```

### Gestión de usuarios (RBAC)

```gherkin
Característica: Gestión de usuarios
  Como administrador del sistema
  Quiero poder crear, modificar y desactivar usuarios
  Para controlar quién accede al sistema y con qué permisos

  Antecedentes:
    Dado que el sistema está disponible
    Y estoy autenticado como "admin_test" con rol "administrador"

  Escenario: Crear usuario exitosamente
    Dado que estoy en la pantalla de gestión de usuarios
    Cuando completo los datos del nuevo usuario con rol "analista"
    Y hago clic en "Guardar"
    Entonces debo ver el mensaje "Usuario creado exitosamente"
    Y el nuevo usuario debe aparecer en la lista

  Escenario: Intentar crear usuario sin permisos
    Dado que estoy autenticado como "jperez" con rol "analista"
    Cuando intento acceder a la pantalla de gestión de usuarios
    Entonces debo ser redirigido al dashboard
    Y debo ver el mensaje "No tenés permisos para acceder a esta sección"

  Esquema del escenario: Campos obligatorios al crear usuario
    Dado que estoy en la pantalla de gestión de usuarios
    Cuando intento guardar un usuario sin completar el campo "<campo>"
    Entonces debo ver el mensaje "<mensaje_error>"
    Y el usuario no debe ser creado

    Ejemplos:
      | campo      | mensaje_error                    |
      | nombre     | El nombre es obligatorio         |
      | usuario    | El nombre de usuario es obligatorio |
      | contraseña | La contraseña es obligatoria     |
      | rol        | Debe seleccionar un rol          |
```

---

## Qué hacer cuando un escenario falla

**El test falla pero el sistema funciona visualmente:**
Revisar los selectores `data-testid` — probablemente falta agregar el atributo en el componente.

**El test falla y el sistema también falla:**
El escenario cumplió su propósito: encontró un bug. Registrar en CHANGELOG como `Fixed` cuando se corrija.

**El test pasa pero el BA dice que no es lo que esperaba:**
El escenario estaba mal escrito. Corregir el `.feature`, actualizar el step definition, volver a ejecutar.

**El test falla solo en CI pero pasa local:**
Revisar datos de fixtures y variables de entorno en CI. Los tests BDD deben ser deterministas.

---

## Preguntas frecuentes del BA

**¿Tengo que aprender a programar?**
No. Tu rol es describir el comportamiento y validar que los escenarios generados reflejan lo que el negocio necesita. El ingeniero y el agente IA hacen el resto.

**¿Qué pasa si me olvido una palabra clave en español?**
El CI va a fallar con un mensaje claro. Revisá la tabla de palabras clave en SKILL-05 o pedile al agente que lo corrija.

**¿Puedo cambiar un escenario después de que está implementado?**
Sí, pero hay que avisar al ingeniero porque el step definition también puede necesitar cambios. Nunca cambiar un `.feature` sin coordinación.

**¿Cuántos escenarios necesito por funcionalidad?**
Mínimo: happy path + un error. Recomendado: happy path + errores principales + un caso borde. No más de 10 escenarios por archivo `.feature` — si hay más, dividir en dos características.

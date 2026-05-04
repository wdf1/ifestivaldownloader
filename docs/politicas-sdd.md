# Políticas SDD — ProjectBase
> *Documento normativo. Define las reglas invariantes que todo proyecto basado en ProjectBase debe respetar.*
> *Ante contradicción con cualquier otro documento, este prevalece.*
> *Toda modificación a este archivo requiere ADR aprobado y entrada en CHANGELOG.*

---

## 1. Propósito

Este documento establece las políticas del **Sistema de Diseño Dirigido por Especificaciones (SDD)** aplicadas a cualquier proyecto construido sobre la plantilla ProjectBase. Las políticas son reglas no negociables que garantizan:

- Coherencia entre el contexto del negocio y la implementación técnica.
- Seguridad por diseño desde el inicio del proyecto.
- Trazabilidad completa de decisiones y cambios.
- Operabilidad predecible de los agentes IA.
- Calidad sostenible del código a lo largo del tiempo.

---

## 2. Políticas de Ciclo de Vida (PCV)

### PCV-01 — Contexto antes que código
Ninguna actividad de implementación puede iniciarse sin que `docs/00_contexto/proyecto.md` esté en estado `aprobado`. El SDD no se genera sobre contextos en estado `borrador` o `en refinamiento`.

### PCV-02 — SDD antes que contratos
Los contratos de agentes y webhooks (`docs/02_contracts/`) no se crean sin un SDD aprobado en `docs/01_sdd/`. Los contratos son derivados del SDD, no documentos independientes.

### PCV-03 — Contratos antes que implementación
Ningún desarrollador ni agente IA implementa una feature sin contrato aprobado en `docs/02_contracts/`. Si el contrato no existe → crearlo (SKILL-02) antes de implementar (SKILL-03).

### PCV-04 — Fases secuenciales con cierre explícito
El proyecto avanza por fases definidas en `docs/09_backlog/fases.md`. Una fase no comienza sin que la anterior esté cerrada (checklist completo, CHANGELOG actualizado, release tagueado).

### PCV-05 — Aprobación humana en transiciones críticas
Las transiciones entre fases del ciclo de vida (contexto → SDD, SDD → implementación, fase N → fase N+1) requieren aprobación explícita de un humano. Los agentes IA no avanzan fases por su cuenta.

---

## 3. Políticas de Seguridad (PSE)

### PSE-01 — Seguridad por diseño
La autenticación, autorización y encriptación se definen en el SDD antes de implementar. No se agregan después como parche. Todo endpoint expuesto tiene su política de acceso definida en `docs/01_sdd/politicas.md`.

### PSE-02 — Encriptación de payloads sensibles
Todo dato sensible que viaje entre cliente y servidor usa AES-256-GCM. La implementación de referencia está en `docs/project_master_blueprint.md` sección 6. No se usa encriptación simétrica más débil (DES, 3DES, AES-128) para payloads de producción.

### PSE-03 — Autenticación stateless
La sesión reside en un JWT firmado almacenado en cookie HttpOnly + Secure. El servidor no guarda estado de sesión en memoria. La Session Key del cliente se genera en login y se descarta al cerrar sesión.

### PSE-04 — RBAC obligatorio
Todo proyecto con más de un tipo de usuario implementa Role-Based Access Control definido en `src/constants/roles.ts`. Los roles y sus permisos se documentan en `docs/01_sdd/politicas.md` antes de implementar.

### PSE-05 — Credenciales nunca en el repositorio
Ningún secret, token, contraseña, API key o credencial de base de datos se commitea al repositorio. Las variables de entorno reales van en `.env.local` (gitignoreado). El repositorio solo contiene `.env.example` con placeholders y descripciones.

### PSE-06 — Principio de mínimo privilegio en DB
El usuario de base de datos de la aplicación (`appusr`) tiene solo los permisos necesarios: SELECT, INSERT, UPDATE, DELETE sobre las tablas que le corresponden. Nunca SUPERUSER, CREATEDB o acceso a tablas de sistema.

### PSE-07 — Validación server-side obligatoria
Todo input que llega a una API Route se valida en el servidor: tipo, longitud, formato y valores permitidos. La validación del cliente es UX, no seguridad.

### PSE-08 — HTTPS en producción
Todo entorno de producción expone HTTPS con certificado válido (Let's Encrypt o equivalente). HTTP solo está permitido en entornos de desarrollo local.

---

## 4. Políticas de Agentes IA (PAI)

### PAI-01 — Un agente, una responsabilidad
Cada agente IA tiene un scope acotado definido en su contrato (`docs/02_contracts/agente_<nombre>.json`). No existen agentes "generales" que puedan hacer cualquier cosa. Si una tarea no está en el `can_do` del contrato → el agente la rechaza y lo informa.

### PAI-02 — Contexto completo antes de actuar
Antes de generar cualquier artefacto, el agente lee `docs/00_contexto/` y el contrato correspondiente en `docs/02_contracts/`. Un agente que actúa sin leer el contexto produce artefactos no alineados al proyecto.

### PAI-03 — Los agentes no aprueban sus propios outputs
Todo artefacto generado por un agente IA que afecte contratos, SDD, ADRs o migraciones requiere revisión y aprobación humana antes de considerarse válido. Los agentes proponen; los humanos aprueban.

### PAI-04 — Trazabilidad de artefactos generados
Todo artefacto generado por un agente IA se identifica en el commit con el prefijo `agent(<nombre>):` y en el CHANGELOG con la atribución `[agent:<nombre>]`. Los artefactos anónimos no se aceptan en el repositorio.

### PAI-05 — Sin improvisación en seguridad
Los agentes no pueden modificar la lógica de autenticación, encriptación, gestión de cookies ni permisos de roles sin contrato explícito y aprobación humana. Estas áreas son de intervención restringida.

### PAI-06 — Routing de modelos por complejidad
Los agentes seleccionan el modelo según la complejidad de la tarea (ver SKILL-02 sección routing). Usar el modelo más caro para tareas mecánicas es un desperdicio; usar el más barato para decisiones arquitectónicas es un riesgo.

### PAI-07 — Fallback explícito ante ambigüedad
Si el agente encuentra ambigüedad en el contrato o en el contexto que le impide actuar con certeza, debe señalarlo explícitamente y solicitar clarificación. No debe asumir ni completar los espacios en blanco por cuenta propia.

---

## 5. Políticas de Trazabilidad (PTR)

### PTR-01 — CHANGELOG obligatorio
Toda modificación significativa al proyecto tiene entrada en `CHANGELOG.md`. "Significativa" incluye: features, bug fixes, migraciones, contratos, workflows n8n, ADRs, cambios de configuración de producción. No incluye: typos en documentación, reformateo de código sin cambio funcional.

### PTR-02 — ADR para decisiones arquitectónicas
Toda decisión que afecte la estructura del sistema, el stack tecnológico, los patrones de diseño o las restricciones permanentes del proyecto tiene su ADR en `docs/08_adr/`. Las decisiones sin ADR no son decisiones formales del proyecto.

### PTR-03 — Inmutabilidad de releases
Las entradas del CHANGELOG bajo una versión publicada (`[X.Y.Z]`) son inmutables. No se editan, no se borran, no se reescriben. Si una entrada fue incorrecta, se corrige en la siguiente versión con una entrada `Fixed` o `Changed`.

### PTR-04 — Versionado semántico estricto
Los releases siguen Semantic Versioning: MAJOR para breaking changes o cierre de fase mayor, MINOR para features nuevas compatibles, PATCH para fixes y ajustes menores. No se publican versiones sin tag Git correspondiente.

### PTR-05 — Log de decisiones del BA
Toda decisión tomada durante el refinamiento del contexto se registra en `docs/00_contexto/decisiones.md` con fecha, contexto, decisión y alternativas descartadas. Este log no se borra; se archiva cuando el contexto está aprobado.

---

## 6. Políticas de Calidad de Código (PCC)

### PCC-01 — Sin implementación sin tests definidos
Antes de implementar una feature, los escenarios de test están definidos en `docs/07_tests/`. El código sin test definido no es una feature completa.

### PCC-02 — API Routes solo POST
Todos los endpoints de la API (`/api/*`) usan método POST, sin excepción. GET solo está permitido para `/api/health` y `/api/metrics`. Esta restricción protege contra CSRF y facilita el cifrado de payloads.

### PCC-03 — Variables de entorno documentadas
Cada variable de entorno nueva se agrega a `.env.example` con un comentario descriptivo antes de ser usada en el código. Las variables sin documentar en `.env.example` no se aceptan en PR.

### PCC-04 — Migraciones versionadas e irreversibles
Las migraciones de base de datos se nombran con prefijo numérico secuencial y nunca se modifican una vez aplicadas en producción. Si hay un error → nueva migración correctiva, nunca editar la original.

### PCC-05 — Separación de concerns por capa
La lógica de negocio pesada reside en n8n. Las API Routes son proxies delgados. Los componentes React no contienen lógica de negocio. Las funciones en `src/lib/` no tienen dependencias de UI. Mezclar capas es una violación de arquitectura que requiere ADR para justificarse.

---

## 7. Políticas de Workflows n8n (PWF)

### PWF-01 — JSON exportado antes de commitear
Todo workflow activo en producción tiene su JSON exportado en `n8n/workflows/` con el naming `<dominio>_<accion>_v<N>.json`. Un workflow sin JSON en el repo no está versionado.

### PWF-02 — Diseño documentado antes de construir
El diseño funcional de cada workflow (inputs, outputs, lógica, edge cases) se documenta en `docs/03_workflows/<nombre>_design.md` antes de construirlo en n8n. No se construyen workflows sin diseño aprobado.

### PWF-03 — Credenciales como plantilla
Las credenciales de n8n se documentan en `n8n/credentials/<nombre>_template.json` con todos los campos presentes pero sin valores reales. Los valores reales solo existen en la instancia n8n de producción.

### PWF-04 — Versionado de workflows
Cuando un workflow en producción se modifica de forma incompatible, se crea una nueva versión (`_v2.json`) en vez de sobreescribir la existente. La versión anterior se archiva hasta que se confirma que la nueva es estable.

---

## 8. Políticas de BDD (PBD)

### PBD-01 — Escenarios en español obligatorio
Todos los archivos `.feature` usan keywords Gherkin en español (`Dado / Cuando / Entonces / Y / Pero`). No se aceptan archivos con keywords en inglés ni mezcla de idiomas. El CI valida este requisito en cada push.

### PBD-02 — Aprobación del BA antes de implementar steps
Un archivo `.feature` no se considera contrato válido hasta que el BA lo haya revisado y aprobado. Los ingenieros y agentes IA no implementan step definitions sobre escenarios sin aprobación del BA.

### PBD-03 — Cobertura mínima por funcionalidad
Toda funcionalidad implementada tiene al menos: un escenario happy path, un escenario de error, y un escenario de acceso sin permisos si la funcionalidad es protegida por RBAC. Funcionalidades sin esta cobertura mínima no se consideran completas.

### PBD-04 — Selectores por data-testid exclusivamente
Los step definitions de Cypress usan únicamente atributos `data-testid` como selectores. No se aceptan selectores por clase CSS, ID o texto visible. Esta regla protege los tests ante cambios de diseño.

### PBD-05 — Features viven en docs/, steps en cypress/
Los archivos `.feature` (especificación de negocio) viven en `docs/07_tests/bdd/`. Los step definitions (implementación técnica) viven en `cypress/e2e/`. Esta separación mantiene la especificación accesible para el BA independientemente del código.

### PBD-06 — Steps reutilizables en common.ts
Los steps que aplican a múltiples features se centralizan en `cypress/support/step_definitions/common.ts`. No se duplican steps entre archivos. La duplicación genera inconsistencias cuando cambia el comportamiento.

### PBD-07 — BDD complementa al SDD, no lo reemplaza
Los escenarios BDD describen comportamiento observable por el usuario. El SDD describe la arquitectura y los contratos técnicos. Ante contradicción entre un `.feature` y el SDD, se revisa el SDD con el arquitecto antes de modificar el escenario.

---

## 9. Resolución de conflictos entre políticas

Si dos políticas parecen contradecirse en un caso concreto:

1. Las políticas de **Seguridad (PSE)** prevalecen sobre todas las demás.
2. Las políticas de **Ciclo de Vida (PCV)** prevalecen sobre las de implementación.
3. Las políticas de **Trazabilidad (PTR)** son no negociables para cualquier cambio.
4. Las políticas de **BDD (PBD)** prevalecen sobre cualquier convención de testing alternativa.
5. Si el conflicto persiste → crear ADR documentando el caso, la contradicción y la resolución adoptada.

---

## 10. Modificación de este documento

Este documento es un invariante del proyecto. Para modificarlo:

1. Crear ADR en `docs/08_adr/` con estado `proposed`.
2. Obtener aprobación del arquitecto responsable del proyecto.
3. Actualizar el documento con los cambios aprobados.
4. Cambiar estado del ADR a `accepted`.
5. Registrar en `CHANGELOG.md`.

**Ningún agente IA puede modificar este documento sin aprobación humana explícita.**

---

*Políticas SDD — ProjectBase v0.3.0 — 2025-04-24*
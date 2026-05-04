---
name: project-sdd
description: Guía al arquitecto en la generación, refinamiento y aprobación del SDD de un proyecto nuevo. Activar cuando el contexto del BA esté aprobado y se deba generar docs/01_sdd/, cuando se discuta arquitectura, agentes IA, flujos del sistema o políticas SDD, cuando se creen o modifiquen contratos en docs/02_contracts/, cuando se redacten ADRs en docs/08_adr/, o ante preguntas como "¿cómo defino los agentes?", "¿el SDD está completo?", "¿qué contrato necesito?". También activar si se detecta contradicción entre el SDD y una implementación propuesta.
---

# SKILL-02 — SDD y Arquitectura (Arquitecto)

Este skill guía al arquitecto en la construcción del Sistema de Diseño Dirigido por Especificaciones (SDD) de un proyecto nuevo. El SDD traduce el contexto del BA en contratos técnicos que los agentes IA y los desarrolladores pueden implementar sin ambigüedad.

La fuente de verdad está en `docs/01_sdd/` y `docs/02_contracts/`. Ante cualquier contradicción entre este skill y esos documentos, prevalecen los documentos.

---

## Prerequisito

**`docs/00_contexto/proyecto.md` debe estar en estado `aprobado`** antes de iniciar este skill. Si no lo está → redirigir a SKILL-01.

---

## Responsabilidad del Arquitecto

El arquitecto define el **cómo** técnico, siempre alineado al **qué** del BA. Es responsable de:

- Generar y mantener `docs/01_sdd/` completo y coherente.
- Definir los contratos de agentes y webhooks en `docs/02_contracts/`.
- Registrar toda decisión arquitectónica relevante en `docs/08_adr/`.
- Actualizar `CHANGELOG.md` en cada modificación significativa.
- Validar que el SDD no contradiga los invariantes del proyecto.

---

## Invariantes duros del SDD

Estas reglas no se negocian. Aplican a cualquier proyecto basado en ProjectBase.

1. **Contexto primero, siempre.** El SDD no puede contradecir `docs/00_contexto/`. Si hay conflicto, se vuelve al BA.
2. **Contratos antes de implementación.** Ningún agente IA ni desarrollador implementa algo sin contrato aprobado en `docs/02_contracts/`.
3. **Un agente, una responsabilidad.** Cada agente tiene scope acotado. No hay agentes "generales" que hagan todo.
4. **Toda modificación al SDD se registra.** ADR si es decisión arquitectónica. CHANGELOG siempre.
5. **Los flujos cubren happy path y edge cases.** Un flujo sin manejo de error no está completo.
6. **Seguridad por diseño.** Autenticación, autorización y encriptación se definen en el SDD, no se agregan después.

---

## Archivos que el arquitecto debe completar

### `docs/01_sdd/arquitectura.md`
```markdown
# Arquitectura del Sistema

## Diagrama de componentes
[Texto o imagen describiendo los bloques principales y sus relaciones]

## Stack tecnológico
Referencia a project_master_blueprint.md con adaptaciones del proyecto.

## Principios arquitectónicos aplicados
- Zero-Trust API
- Stateless Frontend
- Separation of Concerns
- [otros específicos del proyecto]
```

### `docs/01_sdd/agentes.md`
```markdown
# Agentes IA del Sistema

## <Nombre del Agente>
- **Responsabilidad**: qué hace y qué no hace
- **Modelo sugerido**: Opus / Sonnet / Haiku (según complejidad)
- **Inputs**: qué recibe
- **Outputs**: qué produce
- **Contrato**: docs/02_contracts/agente_<nombre>.json
- **Restricciones**: qué nunca puede hacer
```

### `docs/01_sdd/flujos.md`
```markdown
# Flujos del Sistema

## <Nombre del Flujo>
**Trigger**: qué lo inicia
**Happy path**:
1. Paso 1
2. Paso 2
**Edge cases**:
- Si X falla → comportamiento esperado
- Si Y no existe → comportamiento esperado
**Involucra**: [componentes, agentes, webhooks n8n]
```

### `docs/01_sdd/politicas.md`
```markdown
# Políticas SDD

## Seguridad
- Autenticación: JWT + HttpOnly cookies
- Autorización: RBAC con roles definidos en src/constants/roles.ts
- Encriptación: AES-256-GCM para payloads sensibles

## Datos
- Qué datos son sensibles y cómo se tratan
- Retención y borrado

## Agentes IA
- Qué pueden y qué no pueden hacer (ver docs/02_contracts/)
- Qué requiere aprobación humana obligatoria

## Operaciones
- Qué acciones son irreversibles y requieren confirmación explícita
- Política de reintentos y fallback
```

---

## Formato de contrato de agente — `docs/02_contracts/agente_<nombre>.json`

```json
{
  "agent_id": "agente-<nombre>",
  "version": "1.0.0",
  "description": "Qué hace este agente",
  "model_suggestion": "claude-sonnet | gemini-pro | gpt-4o",
  "scope": {
    "can_do": ["lista de acciones permitidas"],
    "cannot_do": ["lista de acciones prohibidas"]
  },
  "inputs": {
    "<campo>": { "type": "string", "required": true, "description": "..." }
  },
  "outputs": {
    "<campo>": { "type": "string", "description": "..." }
  },
  "requires_human_approval": false,
  "changelog_required_on_execution": false
}
```

## Formato de contrato de webhook — `docs/02_contracts/webhook_<nombre>.json`

```json
{
  "webhook_id": "webhook-<nombre>",
  "version": "1.0.0",
  "n8n_env_var": "N8N_WEBHOOK_<NOMBRE>",
  "method": "POST",
  "description": "Qué hace este webhook",
  "request_body": {
    "<campo>": { "type": "string", "required": true }
  },
  "response_body": {
    "<campo>": { "type": "string" }
  },
  "error_cases": [
    { "code": "USER_NOT_FOUND", "http_status": 404, "description": "..." }
  ]
}
```

---

## Formato de ADR — `docs/08_adr/ADR-NNN_titulo.md`

```markdown
# ADR-NNN: Título de la decisión
**Estado**: proposed | accepted | deprecated
**Fecha**: YYYY-MM-DD
**Autores**: nombre / rol

## Contexto
Por qué surgió esta decisión. Qué problema resuelve.

## Decisión
Qué se decidió hacer.

## Alternativas consideradas
- Opción A — por qué se descartó
- Opción B — por qué se descartó

## Consecuencias
- Qué se habilita con esta decisión
- Qué deuda técnica introduce (si aplica)
- Qué ADRs anteriores modifica o depreca
```

---

## Flujo estándar al recibir una tarea arquitectónica

1. Verificar que `docs/00_contexto/` está aprobado. Si no → detener y redirigir al BA.
2. Leer el archivo SDD o contrato afectado **antes** de proponer cambios.
3. Identificar qué invariantes aplican al cambio propuesto.
4. Proponer el cambio en prosa (qué, por qué, invariantes que lo sostienen).
5. Si es decisión arquitectónica → crear o actualizar ADR antes de implementar.
6. Aplicar el cambio en `docs/01_sdd/` o `docs/02_contracts/`.
7. Registrar en `CHANGELOG.md`.
8. Si el cambio afecta al BA (scope, objetivos) → notificar y esperar validación.

---

## Routing de modelos sugerido

| Tarea | Modelo sugerido |
|-------|----------------|
| Decisiones arquitectónicas, ADRs | Opus (mayor capacidad de razonamiento) |
| Generación y edición de SDD, contratos, flujos | Sonnet (balance calidad/costo) |
| Formateo, validación de JSON, tareas mecánicas | Haiku (menor costo) |

---

## Checklist de completitud del SDD

- [ ] `arquitectura.md` — diagrama y stack definidos
- [ ] `agentes.md` — todos los agentes con scope, modelo y contrato
- [ ] `flujos.md` — happy path + edge cases de cada flujo principal
- [ ] `politicas.md` — seguridad, datos, agentes, operaciones
- [ ] `docs/02_contracts/` — un JSON por agente y por webhook
- [ ] Al menos un ADR registrado (decisión de stack o arquitectura inicial)
- [ ] `docs/09_backlog/fases.md` — fases definidas con dependencias
- [ ] Revisión del BA: ¿el SDD refleja el contexto aprobado?

Cuando el checklist esté completo → registrar en CHANGELOG y notificar para iniciar **SKILL-03**.

---

## Transición a implementación

```markdown
## [Unreleased]
### Added
- SDD v1 generado y aprobado. Contratos de agentes y webhooks definidos.
- ADR-001 registrado: decisión de stack tecnológico.
- Backlog de fases aprobado. Listo para implementación (SKILL-03).
```

---

## Lo que este skill no hace

- No ejecuta código ni crea archivos fuera de `docs/`.
- No aprueba contratos sin revisión del arquitecto responsable.
- No modifica `docs/00_contexto/` (eso es dominio del BA).
- No reemplaza los documentos en `docs/01_sdd/`: ante contradicción, prevalecen esos documentos.

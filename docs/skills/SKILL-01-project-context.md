---
name: project-context
description: Guía al Business Analyst en la definición, refinamiento y aprobación del contexto de un nuevo proyecto. Activar cuando el BA esté completando o revisando archivos en docs/00_contexto/, cuando se discuta el alcance, objetivos, stakeholders o decisiones del proyecto, o cuando se deba validar si el contexto está listo para pasar al arquitecto. También activar ante preguntas como "¿qué falta definir?", "¿el contexto está completo?", "¿cómo arranco el proyecto?".
---

# SKILL-01 — Contexto del Proyecto (BA)

Este skill guía al Business Analyst en la construcción del contexto completo de un proyecto nuevo usando la plantilla **ProjectBase**. El contexto es la puerta de entrada a todo el ciclo de vida: sin él aprobado, nada se implementa.

La fuente de verdad de este skill está en `docs/00_contexto/`. Este skill no reemplaza esos documentos: los hace operables, guía su completitud y define cuándo están listos para pasar al arquitecto.

---

## Responsabilidad del BA

El BA define el **qué** y el **para qué**. No necesita saber programar, pero debe ser preciso. Ambigüedad en el contexto se convierte en retrabajo técnico costoso.

El BA es responsable de:
- Completar `docs/00_contexto/` antes de cualquier actividad técnica.
- Validar el SDD generado por el arquitecto (¿refleja lo que el negocio necesita?).
- Mantener `docs/00_contexto/decisiones.md` actualizado durante todo el proyecto.

---

## Archivos que el BA debe completar

### `docs/00_contexto/proyecto.md`
```markdown
# Proyecto: <Nombre>
**Fecha de inicio**: YYYY-MM-DD
**Estado**: borrador | en refinamiento | aprobado

## ¿Qué es?
Descripción en 2-3 párrafos. Problema que resuelve. Contexto de negocio.

## ¿Para quién?
Usuarios principales y su relación con el sistema.

## Antecedentes
¿Existe algo antes? ¿Reemplaza un sistema? ¿Es nuevo?
```

### `docs/00_contexto/alcance.md`
```markdown
# Alcance

## Dentro del scope
- Lista concreta de lo que el sistema HACE.

## Fuera del scope
- Lista explícita de lo que el sistema NO HACE (evita suposiciones).

## Integraciones externas requeridas
- Sistema X → propósito
- Sistema Y → propósito
```

### `docs/00_contexto/objetivos.md`
```markdown
# Objetivos

## Objetivos de negocio
1. <Objetivo> — métrica de éxito: <KPI>

## Objetivos técnicos
1. <Objetivo técnico>

## Restricciones conocidas
- Presupuesto, tiempo, tecnología, regulaciones.
```

### `docs/00_contexto/stakeholders.md`
```markdown
# Stakeholders

| Rol | Nombre / Área | Responsabilidad | Nivel de involucramiento |
|-----|--------------|-----------------|--------------------------|
| Product Owner | ... | Aprueba el scope | Alto |
| BA | ... | Define contexto | Alto |
| Arquitecto | ... | Define solución técnica | Alto |
| Usuario final | ... | Consume el sistema | Medio |
```

### `docs/00_contexto/decisiones.md`
```markdown
# Log de Decisiones del BA

## YYYY-MM-DD — <Título de la decisión>
**Contexto**: Por qué se debatió.
**Decisión**: Qué se resolvió.
**Alternativas descartadas**: Qué se evaluó y por qué no.
```

---

## Checklist de completitud del contexto

Antes de notificar al arquitecto, verificar:

- [ ] `proyecto.md` — nombre, propósito y antecedentes completos
- [ ] `alcance.md` — scope IN y scope OUT definidos explícitamente
- [ ] `objetivos.md` — al menos un objetivo de negocio con KPI
- [ ] `stakeholders.md` — roles y responsabilidades identificados
- [ ] `decisiones.md` — todas las decisiones tomadas durante el refinamiento registradas
- [ ] Revisión de coherencia: ¿el alcance soporta los objetivos?
- [ ] Aprobación del Product Owner o responsable del negocio

Si algún ítem no está completo → **no pasar al arquitecto**.

---

## Señales de que el contexto necesita más refinamiento

- El scope IN tiene más de 15 ítems sin priorización → pedir al BA que agrupe o priorice.
- El scope OUT está vacío → riesgo de suposiciones técnicas incorrectas.
- No hay KPI o métrica de éxito → el proyecto no tiene criterio de "listo".
- Hay integraciones externas sin nombre ni propósito claro → bloquea al arquitecto.
- El BA describe la solución técnica en vez del problema de negocio → redirigir al problema.

---

## Transición al arquitecto

Cuando el checklist esté completo:

1. Cambiar estado en `proyecto.md` a `aprobado`.
2. Registrar en `CHANGELOG.md`:
```markdown
## [Unreleased]
### Added
- Contexto del proyecto completado y aprobado por BA. Listo para generación de SDD.
```
3. Notificar al arquitecto para iniciar **SKILL-02**.

---

## Lo que este skill no hace

- No define la arquitectura técnica (eso es SKILL-02).
- No valida si la solución es técnicamente viable (eso es el arquitecto).
- No aprueba el SDD (el BA lo revisa, pero el arquitecto es el responsable técnico).
- No modifica `docs/01_sdd/` ni ninguna carpeta fuera de `docs/00_contexto/`.

---
name: project-changelog
description: Guía a cualquier rol (BA, arquitecto, desarrollador, agente IA) en el mantenimiento correcto del CHANGELOG y la creación de ADRs. Activar cuando se deba registrar un cambio en CHANGELOG.md, cuando se deba crear o actualizar un ADR en docs/08_adr/, cuando se vaya a cerrar una fase o hacer un release, cuando un agente IA termine de generar un artefacto y deba registrarlo, o ante preguntas como "¿cómo registro este cambio?", "¿esto merece un ADR?", "¿cómo hago el release?", "¿qué versión le pongo?".
---

# SKILL-04 — CHANGELOG y ADRs (Trazabilidad)

Este skill es transversal a todos los roles y fases del proyecto. Define cómo y cuándo registrar cambios en `CHANGELOG.md` y cómo redactar Architecture Decision Records (ADRs) en `docs/08_adr/`.

**La trazabilidad no es opcional.** Un proyecto sin CHANGELOG actualizado y sin ADRs es un proyecto que no puede ser auditado, evolucionado ni transferido a otro equipo o agente.

---

## Cuándo registrar en CHANGELOG

| Evento | Obligatorio |
|--------|-------------|
| Feature nueva mergeada a `main` | ✅ Siempre |
| Bug fix en producción | ✅ Siempre |
| Migración de base de datos aplicada | ✅ Siempre |
| Workflow n8n creado o modificado | ✅ Siempre |
| Contrato de agente creado o modificado | ✅ Siempre |
| Contexto del BA aprobado | ✅ Siempre |
| SDD aprobado o actualizado | ✅ Siempre |
| ADR creado | ✅ Siempre |
| Artefacto generado por agente IA | ✅ Siempre |
| Refactor interno sin impacto funcional | ⚠️ Opcional (recomendado) |
| Fix de typo en documentación | ❌ No necesario |

---

## Cuándo crear un ADR

Un ADR documenta **por qué** se tomó una decisión técnica relevante. Crear ADR cuando:

- Se elige un stack, librería o herramienta sobre alternativas consideradas.
- Se cambia una decisión arquitectónica previa.
- Se adopta un patrón de diseño que afecta múltiples partes del sistema.
- Se descarta una opción técnica por razones no evidentes en el código.
- Se introduce una restricción técnica permanente (ej. "nunca usar X").
- Hay debate entre el equipo sobre cómo hacer algo → la decisión tomada va al ADR.

**Regla de oro del ADR**: si dentro de 6 meses alguien pregunta "¿por qué lo hicimos así?", la respuesta debe estar en un ADR.

---

## Rutina: registrar entrada en CHANGELOG

### 1. Identificar la sección correcta

```markdown
## [Unreleased]
### Added      ← algo nuevo que antes no existía
### Changed    ← modificación a algo que ya existía
### Fixed      ← corrección de un bug o comportamiento incorrecto
### Removed    ← algo que se eliminó
### Deprecated ← algo que se mantendrá pero no se recomienda usar
```

### 2. Redactar la entrada

**Formato correcto** — orientado al lector, no al implementador:
```markdown
### Added
- Flujo de autenticación con JWT y cookie HttpOnly para usuarios internos.
- Agente de procesamiento de siniestros con contrato v1.0 aprobado (ver ADR-004).
```

**Formato incorrecto** — describe la implementación, no el cambio:
```markdown
### Added
- Se refactorizó el módulo auth.ts para usar bcryptjs en vez de md5.
- Se agregó el archivo LoginScreen.tsx con useState y useEffect.
```

### 3. Para agentes IA

Agregar atribución al final de la entrada cuando el agente la genera:
```markdown
- Workflow n8n usuarios_login_v1 exportado y documentado. `[agent:claude]`
```

### 4. Nunca modificar entradas versionadas

Las entradas bajo `## [X.Y.Z] - YYYY-MM-DD` son inmutables. Solo se puede agregar en `## [Unreleased]`.

---

## Rutina: hacer un release

```bash
# 1. Verificar que todos los tests pasan
npm run test && npm run test:e2e

# 2. Definir la versión según semver
# MAJOR (X.0.0) → breaking change o cierre de fase mayor
# MINOR (X.Y.0) → feature nueva compatible
# PATCH (X.Y.Z) → fix o ajuste menor

# 3. En CHANGELOG.md: cambiar [Unreleased] por la versión y fecha
## [1.2.0] - 2025-07-15

# 4. Agregar nueva sección Unreleased vacía arriba
## [Unreleased]

# 5. Commit y tag
git add CHANGELOG.md
git commit -m "chore(release): v1.2.0"
git tag v1.2.0
git push origin main --tags
```

---

## Rutina: crear un ADR

### Naming
```
docs/08_adr/ADR-NNN_titulo-con-guiones.md
```
Usar número secuencial con cero a la izquierda: `ADR-001`, `ADR-002`, etc.

### Template completo

```markdown
# ADR-NNN: Título descriptivo de la decisión
**Estado**: proposed | accepted | deprecated | superseded by ADR-XXX
**Fecha**: YYYY-MM-DD
**Autores**: nombre / rol
**Contexto del proyecto**: nombre del proyecto

---

## Contexto

Descripción del problema o situación que motivó esta decisión.
¿Qué pasaría si no se toma ninguna decisión?

## Decisión

Enunciado claro de lo que se decidió hacer.
Debe poder leerse de forma aislada y ser comprensible.

## Alternativas consideradas

### Opción A: <nombre>
- **Pros**: ...
- **Contras**: ...
- **Por qué se descartó**: ...

### Opción B: <nombre>
- **Pros**: ...
- **Contras**: ...
- **Por qué se descartó**: ...

## Consecuencias

### Positivas
- Qué se habilita o mejora con esta decisión.

### Negativas / Deuda técnica
- Qué limitaciones introduce.
- Qué deberá revisarse en el futuro.

### ADRs relacionados
- Modifica: ADR-XXX
- Depreca: ADR-YYY
- Relacionado con: ADR-ZZZ
```

### Registrar en CHANGELOG al crear el ADR

```markdown
### Added
- ADR-NNN: <título>. Decisión sobre <tema resumido en una línea>.
```

---

## Índice de ADRs — `docs/08_adr/README.md`

Mantener un índice actualizado:

```markdown
# ADRs — Architecture Decision Records

| # | Título | Estado | Fecha |
|---|--------|--------|-------|
| ADR-001 | Elección de stack tecnológico | accepted | 2025-06-01 |
| ADR-002 | Encriptación AES-256-GCM para payloads | accepted | 2025-06-03 |
| ADR-003 | ... | proposed | ... |
```

Actualizar este índice cada vez que se cree o cambie de estado un ADR.

---

## Estados de un ADR

| Estado | Significado |
|--------|-------------|
| `proposed` | En revisión, aún no aprobado |
| `accepted` | Aprobado e implementado |
| `deprecated` | Ya no aplica, pero no fue reemplazado |
| `superseded by ADR-NNN` | Reemplazado por una decisión posterior |

---

## Lo que este skill no hace

- No aprueba ADRs automáticamente (requiere confirmación humana).
- No hace releases sin confirmación explícita del responsable del proyecto.
- No borra ni modifica entradas ya versionadas en CHANGELOG.
- No decide qué versión semántica usar — eso lo decide el arquitecto o el responsable del release.

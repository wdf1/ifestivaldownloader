# Fases del Proyecto

> Definición de fases acordada entre BA y arquitecto.
> Cada fase tiene criterios de entrada, tareas y criterios de cierre.

---

## Fase 0 — Setup y estructura base

**Objetivo**: Tener el repositorio listo para desarrollar.
**Criterio de entrada**: Contexto aprobado por el BA.

### Tareas
- [ ] Clonar ProjectBase y configurar repo
- [ ] Completar `.env.local` con valores reales
- [ ] Configurar instancia n8n y verificar conectividad
- [ ] Crear tabla `usuarios` en PostgreSQL (`db/migrations/001_init_usuarios.sql`)
- [ ] Verificar `GET /api/health` responde `{ ok: true }`
- [ ] Primer commit y tag `v0.1.0`

**Criterio de cierre**: El sistema levanta, conecta a n8n y a DB, y el health check pasa.

---

## Fase 1 — Autenticación y acceso

**Objetivo**: Los usuarios pueden iniciar y cerrar sesión con su rol.
**Criterio de entrada**: Fase 0 completada.

### Tareas
- [ ] Implementar webhook n8n de login
- [ ] Implementar `POST /api/auth/login`
- [ ] LoginScreen con encriptación de payload
- [ ] Cookie HttpOnly + JWT
- [ ] Dashboard básico con nombre y rol del usuario
- [ ] Escenario BDD: `docs/07_tests/bdd/auth/login.feature`
- [ ] Tests BDD pasando

**Criterio de cierre**: Un usuario puede loguearse y ver su dashboard. Tests BDD pasan en CI.

---

## Fase N — <Nombre de la fase>

**Objetivo**: <qué se logra al final de esta fase>
**Criterio de entrada**: Fase N-1 completada.

### Tareas
- [ ] <tarea>

**Criterio de cierre**: <cómo sabemos que está lista>

---

<!-- Agregar fases según el proyecto. Definir junto al BA y al arquitecto. -->
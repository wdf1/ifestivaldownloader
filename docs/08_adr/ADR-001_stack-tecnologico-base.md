# ADR-001: Elección del Stack Tecnológico Base
**Estado**: accepted
**Fecha**: 2025-04-24
**Autores**: Arquitecto del Proyecto
**Contexto del proyecto**: ProjectBase — Plantilla general para nuevos proyectos

---

## Contexto

Todo proyecto nuevo que arranque desde la plantilla ProjectBase necesita un stack tecnológico predefinido que equilibre seguridad, velocidad de desarrollo, facilidad de operación en infraestructura self-hosted (Proxmox/LXC) y compatibilidad con agentes IA operando en Antigravity.

Las decisiones de stack tomadas aquí son el punto de partida. Cada proyecto puede extenderlas mediante sus propios ADRs, pero no puede contradecirlas sin justificación documentada.

Sin esta decisión, cada proyecto comenzaría evaluando el stack desde cero, generando inconsistencia entre proyectos, dificultando la reutilización de skills y contratos, y aumentando el tiempo de arranque.

---

## Decisión

Adoptar el siguiente stack como base estándar de ProjectBase:

| Capa | Decisión |
|------|----------|
| **Frontend** | Next.js 16+ con App Router y TypeScript |
| **Styling** | Vanilla CSS + Google Fonts (`Inter` / `Outfit`) |
| **State Management** | React Context + `useState`/`useEffect` |
| **API Layer** | Next.js API Routes como proxy delgado hacia n8n |
| **Workflow Engine** | n8n self-hosted |
| **Base de datos** | PostgreSQL 15+ |
| **Password hashing** | `bcryptjs` con cost factor ≥ 12 |
| **Encriptación de payloads** | AES-256-GCM (servidor: Node.js `crypto`; cliente: Web Crypto API) |
| **Autenticación** | JWT stateless + HttpOnly cookies + token CSRF |
| **Deploy** | PM2 en Linux VM (Proxmox CT) + CI/CD via GitHub Actions + rsync |
| **Monitoreo** | PM2 logs + `/api/health` + Grafana/Prometheus opcional |

---

## Alternativas consideradas

### Opción A: Next.js + Prisma + PostgreSQL (sin n8n)
- **Pros**: stack más convencional, ORM tipado, sin dependencia de n8n.
- **Contras**: la lógica de negocio queda embebida en el código Next.js, dificultando modificaciones sin redeploy. Pierde la flexibilidad visual de n8n para cambios de flujo. Aumenta el tiempo de desarrollo para integraciones complejas.
- **Por qué se descartó**: el equipo ya opera n8n en producción con workflows estables. La separación API Routes (proxy) / n8n (lógica) reduce el acoplamiento y permite que workflows evolucionen independientemente del frontend.

### Opción B: Next.js + tRPC + Prisma
- **Pros**: type-safety end-to-end, DX excelente.
- **Contras**: curva de aprendizaje para agentes IA y desarrolladores no familiarizados. Complejidad innecesaria para proyectos internos de mediana escala. tRPC no es compatible con el patrón de proxy a n8n sin adaptadores adicionales.
- **Por qué se descartó**: overhead de configuración no justificado para el perfil de proyectos objetivo.

### Opción C: React SPA + Express backend separado
- **Pros**: separación clara de frontend y backend como servicios independientes.
- **Contras**: requiere gestión de dos procesos, dos deploys y CORS adicional. Next.js unifica ambos con menor complejidad operacional en entornos Proxmox.
- **Por qué se descartó**: Next.js App Router provee la misma separación lógica con menor overhead operacional.

### Opción D: Vue 3 + Nuxt como alternativa a Next.js
- **Pros**: ecosistema maduro, buena DX.
- **Contras**: el equipo y los agentes IA tienen mayor dominio de React/Next.js. Los skills, contratos y prompts de ProjectBase están optimizados para el ecosistema React.
- **Por qué se descartó**: consistencia de stack entre proyectos > preferencia tecnológica puntual.

---

## Consecuencias

### Positivas
- Stack uniforme entre todos los proyectos ProjectBase: reutilización de skills, contratos, prompts y componentes.
- n8n como capa de lógica permite modificar flujos de negocio sin redeploy del frontend.
- AES-256-GCM + JWT stateless es la combinación más probada para aplicaciones internas con datos sensibles.
- PM2 + rsync es el deploy más simple para entornos Proxmox sin Kubernetes.
- Los agentes IA (Gemini, Claude, ChatGPT) tienen excelente cobertura de conocimiento sobre este stack.

### Negativas / Deuda técnica
- n8n como dependencia crítica: si la instancia falla, la API falla. Mitigación: watchdog de n8n (ya implementado en infraestructura base con `mktik-watchdog.sh`).
- Vanilla CSS requiere más disciplina que un framework CSS (Tailwind, etc.). Mitigación: design tokens centralizados en `src/styles/` y guías en `docs/06_frontend/design_tokens.md`.
- Sin ORM: las queries SQL viven en n8n. Para proyectos con esquemas de datos muy complejos, evaluar agregar Prisma en un ADR posterior.

### ADRs relacionados
- Este ADR es la base. Todos los ADRs de stack posteriores del proyecto deben referenciar este como punto de partida.
- Si un proyecto requiere un stack diferente en alguna capa → crear `ADR-002` en ese proyecto específico documentando la divergencia y la justificación.

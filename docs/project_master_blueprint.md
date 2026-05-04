# Master Blueprint: Arquitectura Segura y Escalable con IA
> *Documento unificado — Fuente única de verdad para nuevos proyectos*

---

## 1. Overview del Proyecto

| Campo | Detalle |
|-------|---------|
| **Stack base** | Plataforma de gestión con autenticación segura, RBAC e integración con workflows n8n |
| **Audiencia objetivo** | Staff interno (administradores, supervisores, aperturadores, analistas) |
| **Paradigma de construcción** | Agentes de IA + Antigravity — generación asistida de código con contexto guiado por este blueprint |

---

## 2. Stack Tecnológico ("The Golden Stack")

| Capa | Tecnología | Razón |
|------|-----------|-------|
| **Frontend** | Next.js 16+ (App Router) + TypeScript | SSR/SSG, routing basado en archivos, fácil despliegue |
| **Styling** | Vanilla CSS + Google Fonts (`Inter` / `Outfit`) | Control total, UI premium sin overhead de frameworks CSS |
| **State Management** | React `useState`/`useEffect` + Context API | Simple, sin peso extra en el bundle |
| **Backend (API Layer)** | Next.js API Routes — *proxy seguro* hacia n8n | Serverless-style, fácil despliegue con Vercel/PM2 |
| **Workflow Engine** | **n8n** (self-hosted) — webhooks para lógica CRUD | Low-code, visual, extensible |
| **Base de Datos** | **PostgreSQL 15** | ACID, maduro, soporta seguridad basada en roles |
| **Password Hashing** | `bcryptjs` (server-side) — hash con salt en DB | Estándar de industria, resistente a rainbow tables |
| **Seguridad de Payload** | Cifrado E2E **AES-256-GCM** + JWT + HttpOnly Cookies | Datos sensibles nunca viajan en texto plano |
| **Containerización** | Docker (opcional) + **PM2** en Linux VM (Proxmox CT) | Start/stop simple, auto-restart, logs |
| **Version Control** | Git (GitHub) — branches: `main`, `feature/*`, `release/*` | — |
| **CI/CD** | GitHub Actions — lint, type-check, build, deploy via rsync | — |
| **Monitoreo** | PM2 logs + Grafana/Prometheus (opcional) | — |
| **Testing** | Jest + React Testing Library (unit), Cypress (e2e) | — |

---

## 3. Topología y Diagrama de Despliegue

```
[Developer Machine] -- rsync --> /opt/<proyecto> (VM)
                                     |
                                     |-- npm install
                                     |-- npm run build  (.next)
                                     |-- pm2 start "next start"
                                     |
                                 [PostgreSQL] <--- n8n webhook ---> API Routes
                                                                        |
                                                               [Cliente Next.js]
                                                               (encryptedFetch)
```

- **Assets estáticos** servidos por Next.js.
- **API Routes** actúan como proxy delegando a n8n con validación JWT/cookie.
- **n8n** corre en la misma red, accede a la DB directamente.
- **MikroTik / BunkerWeb WAF** en el edge para proyectos on-premise.

---

## 4. Conceptos Arquitectónicos Core

### 4.1 Principios Fundamentales

1. **Zero-Trust API** — Cada request a `/api/*` valida cookie de sesión y rol del usuario.
2. **Separation of Concerns** — UI ↔ API ↔ Workflow Engine ↔ DB.
3. **Stateless Frontend** — Auth state en React Context + HttpOnly cookies; el servidor no guarda estado de sesión.
4. **Environment-driven config** — Todos los secrets en `.env.local` (nunca commiteados).
5. **Role-Based Access Control (RBAC)** — `administrador` accede a UI de gestión; otros roles tienen componentes limitados.

### 4.2 Patrones de Diseño Utilizados

| Patrón | Implementación |
|--------|---------------|
| **Adapter (API Proxy)** | API Routes de Next.js adaptan requests del front al formato n8n |
| **HOC / Middleware** | `withEncryption` y `withAuth` reutilizan lógica de seguridad |
| **Provider Pattern** | React Context para estado de usuario y tema |
| **Stateless API** | Todo el estado de sesión reside en el JWT firmado |

---

## 5. Flujo de Identidad — Login Seguro

```
[LoginScreen.tsx]
    │  POST /api/auth/login (internalPost)
    ▼
[API Route: auth/login]
    │  Llama webhook N8N_WEBHOOK_USUARIOS_LOGIN
    ▼
[n8n → PostgreSQL]
    │  Devuelve: username, password_hash, alias, rol
    ▼
[API Route]
    │  bcryptjs.compare(password, hash)
    │  Si OK → genera SessionKey (32 bytes random)
    │  SessionKey cifrada dentro del JWT
    │  Cookie HttpOnly + Secure (sessionKey) + token CSRF
    ▼
[Frontend]
    │  Guarda usuario en Context global
    │  SessionKey en memoria/sessionStorage
    │  Redirige al dashboard
    ▼
[Peticiones futuras]
    └─ encryptedFetch → payload AES-256-GCM → /api/* → n8n
```

> **Aislamiento**: el cliente nunca accede directamente a la DB ni a los hashes. Todo pasa por la capa API como *proxy* seguro con auditoría centralizada.

---

## 6. Lógica de Encriptación E2E (AES-256-GCM)

### 6.1 Servidor — `src/lib/crypto.ts`
Utiliza el módulo nativo `crypto` de Node.js.

```typescript
import crypto from 'crypto';

export function encryptPayload(data: any, sessionKey: string): string {
  const key = Buffer.from(sessionKey, 'base64');
  const iv = crypto.randomBytes(12);
  const cipher = crypto.createCipheriv('aes-256-gcm', key, iv);
  const json = JSON.stringify(data);
  let encrypted = cipher.update(json, 'utf8', 'base64');
  encrypted += cipher.final('base64');
  const tag = cipher.getAuthTag().toString('base64');
  return `${iv.toString('base64')}:${encrypted}:${tag}`;
}

export function decryptPayload(ciphertext: string, sessionKey: string): any {
  const [ivB64, encB64, tagB64] = ciphertext.split(':');
  const key = Buffer.from(sessionKey, 'base64');
  const iv = Buffer.from(ivB64, 'base64');
  const tag = Buffer.from(tagB64, 'base64');
  const decipher = crypto.createDecipheriv('aes-256-gcm', key, iv);
  decipher.setAuthTag(tag);
  let decrypted = decipher.update(encB64, 'base64', 'utf8');
  decrypted += decipher.final('utf8');
  return JSON.parse(decrypted);
}
```

### 6.2 Cliente — `src/lib/crypto-client.ts`
Utiliza la **Web Crypto API** nativa del navegador.

```typescript
const ENCRYPTION_ALGO = 'AES-GCM';

async function importKey(base64Key: string): Promise<CryptoKey> {
  const keyBuffer = Uint8Array.from(atob(base64Key), c => c.charCodeAt(0));
  return window.crypto.subtle.importKey(
    'raw', keyBuffer, { name: ENCRYPTION_ALGO }, false, ['encrypt', 'decrypt']
  );
}

export async function encryptPayloadClient(data: any, keyBase64: string): Promise<string> {
  const key = await importKey(keyBase64);
  const iv = window.crypto.getRandomValues(new Uint8Array(12));
  const encodedData = new TextEncoder().encode(JSON.stringify(data));
  const encryptedBuffer = await window.crypto.subtle.encrypt(
    { name: ENCRYPTION_ALGO, iv }, key, encodedData
  );
  const combined = new Uint8Array(encryptedBuffer);
  const ciphertext = combined.slice(0, combined.length - 16);
  const tag = combined.slice(combined.length - 16);
  return `${btoa(String.fromCharCode(...iv))}:${btoa(String.fromCharCode(...ciphertext))}:${btoa(String.fromCharCode(...tag))}`;
}
```

### 6.3 Helpers de Integración

- **`encryptedFetch`** (frontend): envuelve `fetch` nativo para cifrar el body y descifrar la respuesta usando la `sessionKey` post-login.
- **`withEncryption`** (backend): Higher-Order Function que protege rutas API — valida JWT, extrae `sessionKey` y procesa el payload automáticamente.
- **`withAuth`** (backend): middleware que verifica sesión y permisos de rol antes de ejecutar el handler.

---

## 7. ABM de Usuarios mediante n8n (CRUD)

### Endpoints

| Acción | Ruta API | Destino n8n | DB |
|--------|----------|-------------|-----|
| Login | `POST /api/auth/login` | `N8N_WEBHOOK_USUARIOS_LOGIN` | SELECT |
| Crear usuario | `POST /api/usuarios/crear` | `N8N_WEBHOOK_USUARIOS_CREATE` | INSERT |
| Listar usuarios | `POST /api/usuarios/listar` | `N8N_WEBHOOK_USUARIOS_LIST` | SELECT |
| Actualizar usuario | `POST /api/usuarios/actualizar` | `N8N_WEBHOOK_USUARIOS_UPDATE` | UPDATE |

### Reglas de Formularios

- **Create/Update** siempre requiere validación de `password` + `confirmPassword` en el front.
- **Roles disponibles**: `administrador`, `supervisor`, `aperturador`, `analista`.
- Roles definidos en `src/constants/roles.ts`.

### Schema de tabla `usuarios`

```sql
CREATE TABLE usuarios (
  id           SERIAL PRIMARY KEY,
  username     VARCHAR(50)  UNIQUE NOT NULL,
  password_hash TEXT        NOT NULL,  -- bcrypt, cost >= 12
  alias        VARCHAR(100),
  rol          VARCHAR(30)  NOT NULL,
  created_at   TIMESTAMP    DEFAULT NOW(),
  active       BOOLEAN      DEFAULT TRUE
);
```

---

## 8. Guías de Seguridad

- **HTTPS everywhere** — Producción debe exponer TLS (Let's Encrypt).
- **HttpOnly + Secure cookies** — SessionKey y CSRF token.
- **Bcrypt cost factor ≥ 12** para hashing de passwords.
- **Least-privilege DB user** — `appusr` con solo SELECT/INSERT/UPDATE/DELETE en tablas necesarias.
- **Validación server-side** de todos los payloads (tipo, longitud, roles permitidos).
- **CORS** restringido a orígenes confiables.
- **Rate limiting** — middleware opcional (`express-rate-limit`).
- **Audit logs** — n8n puede loguear cada operación CRUD; forward a logging central.
- **Nunca** guardar secrets en el repositorio — usar `.env.local` + CI/CD secrets.

---

## 9. Normativas de Diseño UI/UX ("Pro Max")

### Paleta de Colores y Estilo

| Elemento | Valor |
|----------|-------|
| **Fondo** | Deep Dark `#0a0a0b` con gradientes sutiles |
| **Acentos** | Indigo `#6366f1` o Esmeralda `#10b981` (baja saturación) |
| **Superficies** | Glassmorphism — background blur + border semi-transparente |
| **Tipografía** | `Inter` o `Outfit` (Google Fonts) |

### Reglas de Interacción

- **Micro-animaciones**: hover effects con `transition: all 0.3s ease`.
- **Feedback**: skeleton loaders durante carga, toasters para errores/éxitos.
- **Inputs**: bordes 1px con focus ring animado.
- Nunca usar esquemas de color genéricos (gradientes purple en blanco, Roboto, Arial, etc.).

---

## 10. Estructura de Carpetas

```
src/
 ├─ app/                    # Next.js App Router
 │   ├─ api/                # Endpoints (auth, usuarios, data, health, metrics)
 │   │   ├─ auth/login/
 │   │   └─ usuarios/
 │   └─ (dashboard)/        # Rutas protegidas (layout + pages)
 ├─ components/             # UI — Atoms, Molecules, Organisms
 │   ├─ LoginScreen.tsx
 │   └─ UserManagement.tsx
 ├─ constants/              # roles.ts, config
 ├─ lib/                    # Core logic
 │   ├─ crypto.ts           # AES-256-GCM server
 │   ├─ crypto-client.ts    # AES-256-GCM browser
 │   ├─ auth.ts             # withAuth, withEncryption HOFs
 │   └─ fetch.ts            # encryptedFetch, internalPost
 ├─ styles/                 # Global CSS & Design Tokens
 ├─ types/                  # TypeScript definitions
 └─ utils/                  # helpers (fmtFechaHora, validators, etc.)
public/                     # static assets (logos, imágenes)
.env.local                  # secrets (NUNCA commitear)
next.config.js
package.json
```

---

## 11. CI/CD Pipeline (GitHub Actions)

```yaml
name: CI/CD
on:
  push:
    branches: [main]
jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - name: Setup Node
        uses: actions/setup-node@v3
        with:
          node-version: '20'
      - run: npm ci
      - run: npm run lint && npm run test
      - run: npm run build
      - name: Deploy via rsync
        env:
          RSYNC_PASSWORD: ${{ secrets.RSYNC_PASSWORD }}
        run: |
          rsync -avz --exclude 'node_modules' --exclude '.git' ./ root@<VM_IP>:/opt/<proyecto>/
          ssh root@<VM_IP> "cd /opt/<proyecto> && npm install && npm run build && pm2 restart <proceso>"
```

---

## 12. Convenciones de Código

| Elemento | Convención |
|----------|-----------|
| **Componentes** | PascalCase (`UserManagement.tsx`) |
| **Utils / helpers** | camelCase (`internalPost.ts`) |
| **Env vars** | UPPER_SNAKE (`N8N_WEBHOOK_USUARIOS_CREATE`) |
| **API routes** | `/api/<recurso>/<acción>` — POST only |
| **Commits** | `type(scope): descripción` — ej. `feat(auth): add bcrypt validation` |

---

## 13. Estrategia de Testing

| Nivel | Herramienta | Qué cubre |
|-------|------------|-----------|
| **Unit** | Jest | Funciones puras (`utils/*`, `lib/crypto*`) |
| **Componentes** | React Testing Library | Render con mock context |
| **E2E** | Cypress | Login flow, visibilidad por rol, CRUD de usuarios |
| **Integration** | MSW (Mock Service Worker) | Mock de webhooks n8n |

---

## 14. Monitoreo y Observabilidad

- **PM2**: `pm2 status`, `pm2 logs` para salud del proceso.
- **Health endpoint**: `GET /api/health` → `{ ok: true }`.
- **Error tracking**: Sentry (opcional) — captura excepciones no manejadas.
- **Metrics**: `GET /api/metrics` para Prometheus.
- **Grafana/Loki** para entornos on-premise con stack Proxmox.

---

## 15. Consideraciones de Escalabilidad

- **Horizontal**: múltiples instancias Next.js detrás de NGINX. Compartir session store via Redis si se necesita.
- **Base de datos**: habilitar read replicas para reportes.
- **n8n**: Docker Swarm / K8s para alta disponibilidad.
- **WAF**: BunkerWeb (ModSecurity) en el edge para producción on-premise.

---

## 16. Checklist para Nuevo Proyecto

- [ ] Clonar este template/repositorio.
- [ ] Actualizar `.env.local` con valores del proyecto específico.
- [ ] Definir roles en `src/constants/roles.ts`.
- [ ] Ajustar URLs de webhooks n8n.
- [ ] Configurar tabla `usuarios` en PostgreSQL.
- [ ] Ejecutar `npm ci && npm run build && pm2 start` en servidor destino.
- [ ] Verificar HTTPS y headers de seguridad.
- [ ] Agregar secrets en CI/CD (RSYNC, DB credentials).
- [ ] Escribir tests unitarios y e2e para features nuevas.
- [ ] Validar flujo de login completo (encriptación E2E + cookie).
- [ ] Revisar configuración CORS y rate limiting.

---

*Este blueprint es la fuente única de verdad para cualquier nueva aplicación basada en este stack. Garantiza consistencia en seguridad, experiencia de desarrollo y confiabilidad operacional.*

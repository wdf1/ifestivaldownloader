#!/bin/bash
# =============================================================================
# ProjectBase — setup.sh
# Crea la estructura completa de carpetas del proyecto.
# Ejecutar desde la raíz del repositorio: bash setup.sh
# =============================================================================

set -e

GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

log()  { echo -e "${BLUE}[setup]${NC} $1"; }
ok()   { echo -e "${GREEN}[ok]${NC}    $1"; }
warn() { echo -e "${YELLOW}[skip]${NC}  $1 (ya existe)"; }

mkdir_safe() {
  if [ -d "$1" ]; then
    warn "$1"
  else
    mkdir -p "$1"
    ok "$1"
  fi
}

touch_safe() {
  if [ -f "$1" ]; then
    warn "$1"
  else
    touch "$1"
    ok "$1"
  fi
}

echo ""
echo "=============================================="
echo "  ProjectBase — Inicialización de estructura"
echo "=============================================="
echo ""

# ------------------------------------------------------------------------------
log "Creando carpetas docs/ ..."
# ------------------------------------------------------------------------------

mkdir_safe "docs/skills"
mkdir_safe "docs/00_contexto"
mkdir_safe "docs/01_sdd"
mkdir_safe "docs/02_contracts"
mkdir_safe "docs/03_workflows"
mkdir_safe "docs/04_prompts/system"
mkdir_safe "docs/04_prompts/abstract"
mkdir_safe "docs/04_prompts/examples"
mkdir_safe "docs/05_database/tablas"
mkdir_safe "docs/06_frontend"
mkdir_safe "docs/07_tests/bdd"
mkdir_safe "docs/07_tests/unit"
mkdir_safe "docs/07_tests/integration"
mkdir_safe "docs/07_tests/e2e"
mkdir_safe "docs/08_adr"
mkdir_safe "docs/09_backlog/done"
mkdir_safe "docs/10_ejemplos/contratos"
mkdir_safe "docs/10_ejemplos/workflows"
mkdir_safe "docs/10_ejemplos/componentes"
mkdir_safe "docs/10_ejemplos/features"
mkdir_safe "docs/10_ejemplos/pantallas"
mkdir_safe "docs/10_ejemplos/prompts"

# ------------------------------------------------------------------------------
log "Creando archivos base en docs/00_contexto/ ..."
# ------------------------------------------------------------------------------

touch_safe "docs/00_contexto/proyecto.md"
touch_safe "docs/00_contexto/alcance.md"
touch_safe "docs/00_contexto/objetivos.md"
touch_safe "docs/00_contexto/stakeholders.md"
touch_safe "docs/00_contexto/decisiones.md"

# ------------------------------------------------------------------------------
log "Creando archivos base en docs/01_sdd/ ..."
# ------------------------------------------------------------------------------

touch_safe "docs/01_sdd/README.md"
touch_safe "docs/01_sdd/arquitectura.md"
touch_safe "docs/01_sdd/agentes.md"
touch_safe "docs/01_sdd/flujos.md"
touch_safe "docs/01_sdd/politicas.md"

# ------------------------------------------------------------------------------
log "Creando archivos base en docs/02_contracts/ ..."
# ------------------------------------------------------------------------------

touch_safe "docs/02_contracts/README.md"

# ------------------------------------------------------------------------------
log "Creando archivos base en docs/03_workflows/ ..."
# ------------------------------------------------------------------------------

touch_safe "docs/03_workflows/README.md"

# ------------------------------------------------------------------------------
log "Creando archivos base en docs/04_prompts/ ..."
# ------------------------------------------------------------------------------

touch_safe "docs/04_prompts/README.md"

# ------------------------------------------------------------------------------
log "Creando archivos base en docs/05_database/ ..."
# ------------------------------------------------------------------------------

touch_safe "docs/05_database/README.md"
touch_safe "docs/05_database/erd.md"
touch_safe "docs/05_database/indices.md"

# ------------------------------------------------------------------------------
log "Creando archivos base en docs/06_frontend/ ..."
# ------------------------------------------------------------------------------

touch_safe "docs/06_frontend/README.md"
touch_safe "docs/06_frontend/pantallas.md"
touch_safe "docs/06_frontend/componentes.md"
touch_safe "docs/06_frontend/design_tokens.md"

# ------------------------------------------------------------------------------
log "Creando archivos base en docs/07_tests/ ..."
# ------------------------------------------------------------------------------

touch_safe "docs/07_tests/README.md"
touch_safe "docs/07_tests/feature-template.feature"

# ------------------------------------------------------------------------------
log "Creando archivos base en docs/08_adr/ ..."
# ------------------------------------------------------------------------------

touch_safe "docs/08_adr/README.md"

# ------------------------------------------------------------------------------
log "Creando archivos base en docs/09_backlog/ ..."
# ------------------------------------------------------------------------------

touch_safe "docs/09_backlog/README.md"
touch_safe "docs/09_backlog/fases.md"

# ------------------------------------------------------------------------------
log "Creando carpetas de código fuente ..."
# ------------------------------------------------------------------------------

mkdir_safe "src/app/api"
mkdir_safe "src/app/(dashboard)"
mkdir_safe "src/components"
mkdir_safe "src/constants"
mkdir_safe "src/lib"
mkdir_safe "src/styles"
mkdir_safe "src/types"
mkdir_safe "src/utils"

# ------------------------------------------------------------------------------
log "Creando carpetas Cypress / BDD ..."
# ------------------------------------------------------------------------------

mkdir_safe "cypress/e2e"
mkdir_safe "cypress/support/step_definitions"
mkdir_safe "cypress/fixtures/usuarios"

# ------------------------------------------------------------------------------
log "Creando carpetas n8n/ ..."
# ------------------------------------------------------------------------------

mkdir_safe "n8n/workflows"
mkdir_safe "n8n/credentials"

# ------------------------------------------------------------------------------
log "Creando carpetas db/ ..."
# ------------------------------------------------------------------------------

mkdir_safe "db/migrations"
mkdir_safe "db/seeds"
mkdir_safe "db/schemas"

# ------------------------------------------------------------------------------
log "Creando carpetas public/ y .github/ ..."
# ------------------------------------------------------------------------------

mkdir_safe "public"
mkdir_safe ".github/workflows"

# ------------------------------------------------------------------------------
log "Creando archivos raíz (solo si no existen) ..."
# ------------------------------------------------------------------------------

touch_safe ".env.example"
touch_safe ".gitignore"

# .gitignore base si está vacío
if [ ! -s ".gitignore" ]; then
  cat > .gitignore << 'GITEOF'
# Dependencies
node_modules/
.pnp
.pnp.js

# Next.js
.next/
out/

# Environment
.env.local
.env.*.local

# Cypress — credenciales de test (nunca commitear)
cypress.env.json

# Logs
npm-debug.log*
yarn-debug.log*
yarn-error.log*

# OS
.DS_Store
Thumbs.db

# IDE
.idea/
.vscode/
*.swp
*.swo

# Build
dist/
build/
GITEOF
  ok ".gitignore (contenido base agregado)"
fi

# .env.example base si está vacío
if [ ! -s ".env.example" ]; then
  cat > .env.example << 'ENVEOF'
# =============================================================================
# ProjectBase — Variables de entorno
# Copiar este archivo a .env.local y completar con valores reales.
# NUNCA commitear .env.local ni cypress.env.json
# =============================================================================

# n8n
N8N_BASE_URL=                          # URL base de la instancia n8n
N8N_WEBHOOK_USUARIOS_LOGIN=            # Webhook de autenticación
N8N_WEBHOOK_USUARIOS_CREATE=           # Webhook de creación de usuarios
N8N_WEBHOOK_USUARIOS_LIST=             # Webhook de listado
N8N_WEBHOOK_USUARIOS_UPDATE=           # Webhook de actualización

# Seguridad
JWT_SECRET=                            # Mínimo 32 caracteres
SESSION_COOKIE_NAME=session
CSRF_SECRET=
CRYPTO_SESSION_KEY_SEED=

# Base de datos
DB_HOST=
DB_PORT=5432
DB_NAME=
DB_USER=
DB_PASSWORD=
ENVEOF
  ok ".env.example (contenido base agregado)"
fi

# ------------------------------------------------------------------------------
echo ""
echo "=============================================="
echo -e "${GREEN}  Estructura creada exitosamente.${NC}"
echo "=============================================="
echo ""
echo "  Próximos pasos:"
echo "  1. Completar docs/00_contexto/  (BA — SKILL-01)"
echo "  2. Generar docs/01_sdd/         (Arquitecto — SKILL-02)"
echo "  3. Escribir .feature por flujo  (BA + Agente — SKILL-05)"
echo "  4. Implementar por fases        (Dev/Agentes — SKILL-03)"
echo ""
echo "  Ver README.md para el ciclo de vida completo."
echo ""

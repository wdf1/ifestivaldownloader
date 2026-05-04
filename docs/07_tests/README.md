# Testing — Estrategia y Escenarios

> Los tests validan que el sistema hace lo que el negocio definió.
> Toda feature tiene escenarios definidos ANTES de implementarse (PCC-01).

---

## Estructura

```
07_tests/
├── README.md          # Este archivo — estrategia general
├── bdd/               # Escenarios Gherkin en español (especificación del BA)
│   ├── auth/
│   └── <dominio>/
├── unit/              # Descripción de casos unitarios
├── integration/       # Escenarios de integración (n8n ↔ DB ↔ API)
└── e2e/               # Flujos end-to-end críticos (descripción, no código)
```

---

## Estrategia de testing

| Nivel | Herramienta | Qué cubre | Quién lo escribe |
|-------|------------|-----------|-----------------|
| **BDD** | Cypress + Gherkin | Comportamiento de negocio observable | BA + Agente IA |
| **E2E** | Cypress | Flujos críticos en navegador real | Ingeniero |
| **Integración** | MSW | Mock de webhooks n8n | Ingeniero |
| **Unit** | Jest | Funciones puras en `src/lib/` y `src/utils/` | Ingeniero |

## Comandos

```bash
npm run test:bdd        # Escenarios BDD (Gherkin en español)
npm run test:bdd:ci     # BDD en CI (headless)
npm run cypress:open    # Cypress UI interactivo
npm run test            # Tests unitarios (Jest)
npm run test:e2e        # Todos los tests e2e
```

## Reglas BDD

- Todos los `.feature` en español (ver PBD-01 y SKILL-05).
- El BA aprueba cada `.feature` antes de que el ingeniero implemente los steps.
- Template disponible en `docs/07_tests/feature-template.feature`.
- Guía completa en `docs/07_tests/bdd-guia.md`.
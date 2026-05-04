# Prompts — Biblioteca Reutilizable

> Prompts base, abstractos y parametrizables para los agentes IA del proyecto.
> Generados y mantenidos por el arquitecto y los agentes.

---

## Estructura

```
04_prompts/
├── system/      # System prompts base por tipo de agente
├── abstract/    # Prompts abstractos parametrizables (con <variables>)
└── examples/    # Ejemplos de uso con inputs y outputs esperados
```

## Índice

### System prompts (`system/`)

| Archivo | Agente destino | Descripción |
|---------|---------------|-------------|
| `<nombre>.md` | <agente> | <descripción> |

### Prompts abstractos (`abstract/`)

| Archivo | Parámetros | Descripción |
|---------|-----------|-------------|
| `<nombre>.md` | `<param1>`, `<param2>` | <descripción> |

---

## Convenciones de naming

- System prompts: `system_<agente>.md`
- Prompts abstractos: `abstract_<proposito>.md`
- Ejemplos: `example_<proposito>_<caso>.md`

## Versionado de prompts

Cuando un prompt cambia de forma significativa:
1. Renombrar el actual a `<nombre>_v1.md`.
2. Crear el nuevo como `<nombre>_v2.md`.
3. Actualizar referencias en contratos y CHANGELOG.
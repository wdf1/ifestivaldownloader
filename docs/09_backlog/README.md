# Backlog — Plan de Implementación por Fases

> La planificación del proyecto se gestiona aquí.
> Las fases son secuenciales y con cierre explícito (ver PCV-04).

---

## Estado actual

| Fase | Descripción | Estado |
|------|-------------|--------|
| Fase 0 | Setup y estructura base | ⬜ pendiente |
| Fase 1 | MVP | ⬜ pendiente |
| <Fase N> | <descripción> | ⬜ pendiente |

Estados: ⬜ pendiente | 🔄 en progreso | ✅ completada

---

## Estructura

```
09_backlog/
├── README.md        # Este archivo — estado general
├── fases.md         # Definición completa de fases
├── fase_0/          # Tareas de la Fase 0 (cuando esté activa)
│   ├── tareas.md
│   └── dependencias.md
└── done/            # Fases completadas (archivo histórico)
```

## Cierre de fase

Una fase se cierra cuando:
- [ ] Todas las tareas de `fase_N/tareas.md` completadas
- [ ] Tests pasando (`npm run test && npm run test:bdd`)
- [ ] CHANGELOG.md actualizado con las entregas de la fase
- [ ] Release tagueado en Git (`git tag vX.Y.Z`)
- [ ] Carpeta movida a `done/`
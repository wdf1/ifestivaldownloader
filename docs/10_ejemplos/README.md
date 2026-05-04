# Ejemplos y Maquetas de Referencia

> Repositorio de artefactos de referencia reutilizables entre proyectos.
> Todo lo que esté aquí es material de consulta, no código productivo.
> Los agentes IA pueden usarlo como contexto adicional para generar artefactos similares.

---

## Propósito

Esta carpeta centraliza ejemplos concretos que sirven como punto de partida o
inspiración para nuevos proyectos. Evita reinventar la rueda y garantiza
consistencia visual y técnica entre proyectos de la misma organización.

---

## Estructura

```
10_ejemplos/
├── README.md                  # Este archivo — índice general
├── contratos/                 # Ejemplos de contratos de agentes y webhooks
├── workflows/                 # Exportaciones n8n de referencia
├── componentes/               # Componentes React de referencia
├── features/                  # Escenarios BDD de referencia en español
├── pantallas/                 # Maquetas o capturas de pantallas
└── prompts/                   # Prompts probados en proyectos anteriores
```

---

## Reglas de uso

- Los ejemplos son **de lectura y referencia**. Nunca se usan directamente en producción sin adaptación.
- Cada ejemplo debe tener un encabezado indicando proyecto de origen y fecha de creación.
- Si un ejemplo queda desactualizado → marcarlo con `[DEPRECADO]` en el nombre del archivo.
- Los agentes IA pueden leer esta carpeta como contexto pero **no pueden modificarla** sin aprobación humana.
- No guardar datos reales, credenciales ni información sensible de proyectos anteriores.

---

## Encabezado estándar para cada ejemplo

```markdown
# Ejemplo: <nombre descriptivo>
# Proyecto de origen: <nombre del proyecto>
# Fecha: YYYY-MM-DD
# Descripción: para qué sirve y cuándo usarlo
```

---

## Cómo agregar un nuevo ejemplo

1. Ubicarlo en la subcarpeta correspondiente según su tipo.
2. Agregar el encabezado estándar al archivo.
3. Registrar en `CHANGELOG.md`:
```markdown
### Added
- Ejemplo `<nombre>` agregado a `docs/10_ejemplos/<subcarpeta>/` (origen: <proyecto>).
```
4. Agregar fila al índice de este README.

---

## Índice de ejemplos disponibles

| Tipo | Archivo | Descripción | Proyecto origen | Fecha |
|------|---------|-------------|-----------------|-------|
| — | — | *Sin ejemplos aún. Agregar al finalizar el primer proyecto.* | — | — |

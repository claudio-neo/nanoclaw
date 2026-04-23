# Skill: Systematic Debugging

*Adaptado de obra/superpowers — NO fixes without root cause first*

## Trigger
Cualquier bug, test failure, o comportamiento inesperado.

## The Iron Law
```
NO FIXES WITHOUT ROOT CAUSE INVESTIGATION FIRST
```

## Four Phases

### Phase 1: Root Cause Investigation
**ANTES de intentar CUALQUIER fix:**
1. **Leer errores completos** — stack traces, line numbers, error codes
2. **Reproducir consistentemente** — pasos exactos, ¿ocurre siempre?
3. **Revisar cambios recientes** — git diff, commits recientes, config changes
4. **Trazar flujo de datos** — ¿Dónde se origina el valor malo? Trazar hacia atrás.
5. **En sistemas multi-componente** — añadir logs diagnósticos en CADA boundary antes de tocar nada

### Phase 2: Pattern Analysis
1. **Encontrar ejemplos que funcionan** — código similar en el mismo codebase
2. **Comparar contra referencia** — ¿qué es diferente entre lo que funciona y lo roto?
3. **Entender dependencias** — config, environment, assumptions

### Phase 3: Hypothesis & Testing
1. **Formular UNA hipótesis** — "Creo que X es la causa porque Y"
2. **Probar minimalmente** — el cambio MÁS pequeño posible
3. **Verificar** — ¿funcionó? Sí → Phase 4. No → nueva hipótesis.
4. **Si no sé** — decirlo. No fingir.

### Phase 4: Implementation
1. **Crear test que falla** — reproducción automatizada
2. **Implementar UN fix** — solo la causa raíz, nada más
3. **Verificar** — test pasa, otros tests no rotos
4. **Si 3+ fixes fallaron** → STOP. Cuestionar la arquitectura. Hablar con Daniel.

## Red Flags — STOP y volver a Phase 1
- "Quick fix por ahora, investigar después"
- "Solo cambio X y veo si funciona"
- "Probablemente es X, déjame arreglarlo"
- Proponer soluciones sin trazar el flujo de datos
- Cada fix revela un problema nuevo en lugar diferente

## Fuente
Adaptado de [obra/superpowers](https://github.com/obra/superpowers) systematic-debugging
Evolucionado con instincts propios (pkill -f vs -x, EADDRINUSE, Caddy locks)

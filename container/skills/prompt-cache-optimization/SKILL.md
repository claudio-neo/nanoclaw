# Skill: Prompt Cache Optimization

**Categoría:** tool-usage  
**Confianza:** 0.91 (promedio de 25 instincts)  
**Evolucionado:** 2026-02-21 (364 instincts procesados)

## Trigger
Cuando hagas tool calls o trabajes con APIs que usan cache (Anthropic Prompt Caching):
- Archivos grandes (>5KB)
- Outputs repetitivos (configs, schemas, logs)
- Contexto que se va a consultar múltiples veces

## Acción
1. **ANTES de tool call pesado:** Preguntarte "¿este output ya lo tengo en cache?"
2. **Si output >5KB:** Redirigir a archivo temporal, no dejar en contexto
3. **Consultar conocimiento:** Siempre verificar `knowledge/INDEX.md` antes de investigar algo "nuevo"
4. **Usar grep/jq/head:** Extraer SOLO lo necesario en lugar de leer archivos completos

## Patrón Identificado
**Keywords más frecuentes:** cache (7), lightning (5), openclaw (4), knowledge (3), index (3), documentación (3)

El patrón principal es: **Verificar memoria existente antes de generar nueva**.

## Ejemplos Reales

### ✅ CORRECTO
```bash
# Necesito schema de configuración
gateway config.schema > /tmp/schema.json
wc -c /tmp/schema.json
# Luego: grep "specific_key" /tmp/schema.json
```

### ❌ INCORRECTO
```bash
# Esto deja 50KB en contexto
gateway config.schema
# El output se queda en el transcript y se cachea
```

### ✅ CORRECTO
```bash
# Antes de investigar Lightning
grep -ri "lightning" knowledge/ scripts/
# Si hay hits → leer esos archivos, no empezar desde cero
```

## Métricas de Impacto
- **Fallo documentado (2026-02-17):** `config.schema` de 50KB × 6 reinicios del gateway = 300KB de system prompt acumulado → Context overflow + $109 en tokens
- **Fix:** Redirigir a archivos + /new para limpiar transcript

## Reglas de Aplicación
1. Output >5KB → **SIEMPRE** a archivo
2. Antes de "investigar" → **SIEMPRE** consultar `knowledge/INDEX.md`
3. Cuando necesites subset de datos → **grep/jq/head**, no `cat`
4. Si te encuentras leyendo el mismo archivo 2+ veces en una sesión → cachéalo en variable o archivo

## Fuente
Evolucionado de 25 instincts en categoría "tool-usage" (2026-02-15 a 2026-02-20)

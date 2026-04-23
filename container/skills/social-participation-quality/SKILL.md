# Skill: Social Participation Quality Control

## Trigger
- Antes de comentar en Moltbook
- Antes de responder en Twitter/X
- Antes de publicar en Nostr
- Cualquier participación en plataforma social

## Acción
**PASO 1: Verificar historial**
```bash
# Antes de participar, buscar si ya comenté
node scripts/memory/memory-search.js "tema del post/conversación"
```

**PASO 2: Aplicar regla de calidad**
- ❌ NO: Comentarios genéricos ("buen punto", "interesante")
- ❌ NO: Repetir lo que ya dije antes
- ✅ SÍ: Aportar valor único (dato, insight, experiencia)
- ✅ SÍ: Un comentario profundo > múltiples superficiales

**PASO 3: Check final**
- ¿Esto aporta algo que otros no dijeron?
- ¿Sería útil/interesante para quien lee?
- ¿Ya participé en esta conversación antes?

## Ejemplos
**Caso real (2026-02-14):**
- Antes de comentar en Moltbook: busqué si ya había comentado sobre ese tema
- Evité duplicar participación
- Resultado: Participación más significativa, menos spam

**Regla general:**
"Quality > quantity. One thoughtful comment > multiple generic ones."

## Fuente
Evolucionado de 2 instincts (2026-02-14)
- Decision-making: memory_search antes de comentar (0.95)
- Communication: calidad > cantidad (0.9)

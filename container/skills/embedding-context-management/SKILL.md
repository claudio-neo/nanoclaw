# Skill: Embedding Context Management

**Evolved from:** 18 error-handling instincts (avg confidence: 0.88)  
**Created:** 2026-02-25 03:41 UTC  
**Source:** Instinct Evolution System

## Trigger

Cuando memory_search o embeddings operations fallan con errores de contexto excedido:
- `openai embeddings failed: 400 {"error":{"message":"the input length exceeds the context length"}}`
- `Failed to create new sequence: the input length exceeds the context length`
- Ollama models con input text >2048 tokens

## Problema

**Modelo teórico vs límite práctico:**
- `nomic-embed-text`: Documentado como 8192 tokens
- **Límite real en Ollama:** 2048 tokens (hard limit interno)
- Error cuando un chunk de texto supera este límite

**Síntoma:**
Fragmentos largos de conversaciones, archivos, o documentos envíados directamente a embeddings sin pre-procesamiento → error 400

## Solución

### Chunking Strategy

**Antes de enviar texto a embeddings:**

1. **Estimar tamaño del input:**
   ```javascript
   // Rough estimate: ~4 chars per token en inglés/español
   const approxTokens = text.length / 4;
   
   if (approxTokens > 1500) {
     // Necesita chunking (margen de seguridad: 1500 < 2048)
     chunk(text);
   }
   ```

2. **Split en chunks seguros:**
   ```javascript
   function chunkText(text, maxTokens = 1500) {
     const maxChars = maxTokens * 4; // ~6000 chars
     const chunks = [];
     
     let start = 0;
     while (start < text.length) {
       chunks.push(text.slice(start, start + maxChars));
       start += maxChars;
     }
     
     return chunks;
   }
   ```

3. **Embed cada chunk por separado:**
   ```javascript
   const chunks = chunkText(longText);
   const embeddings = await Promise.all(
     chunks.map(chunk => getEmbedding(chunk))
   );
   ```

4. **Combinar resultados:**
   - Para similarity search: buscar contra cada chunk
   - Para storage: guardar múltiples vectores (chunk1_embedding, chunk2_embedding, etc.)

### Alternative: Summarize Before Embedding

Si el texto es **muy largo** (>10K tokens):
- Opción 1: Split + embed chunks
- Opción 2: Generar summary con LLM PRIMERO, luego embed el summary (más eficiente)

```javascript
// Para textos muy largos
if (estimatedTokens > 10000) {
  const summary = await llm.summarize(text, maxLength: 1000);
  const embedding = await getEmbedding(summary);
}
```

## Ejemplos Reales

### Caso 1: Conversation Export (2026-02-23)
```
Error: openai embeddings failed: 400 {
  "error": {
    "message": "the input length exceeds the context length",
    "type": "api_error"
  }
}
```

**Causa:** Conversación completa (~8000 tokens) enviada sin chunking  
**Fix:** Split conversation en mensajes de <1500 tokens, embed por separado

### Caso 2: Memory Search Failure (2026-02-23)
```
openai embeddings failed: 429 insufficient_quota
```

**Causa secundaria (después de resolver context limit):** API key sin cuota  
**Fix primario:** Chunking correcto  
**Fix secundario:** Rotar/renovar API key

### Caso 3: Ollama Model Limit (2026-02-23)
```
Failed to create new sequence: the input length exceeds the context length

OS: Windows
GPU: Nvidia
Model: nomic-embed-text
```

**Diagnóstico:** Ollama internamente limita a 2048 tokens aunque modelo soporte 8192  
**Fix:** Reducir chunks a <1500 tokens (safety margin)

## Reglas Generales

1. **NUNCA enviar >1500 tokens a embeddings** (margen de seguridad para límite 2048)
2. **Pre-chunk automáticamente** en pipelines de memory search
3. **Test con `estimatedTokens = text.length / 4`** (aproximación rápida)
4. **Para textos >10K:** Considerar summarize + embed en vez de chunk
5. **Error 400 context limit:** Reducir chunk size 50% y reintentar

## Edge Cases

### Textos muy cortos (<100 tokens)
- No requieren chunking
- Embed directamente (más eficiente)

### Textos con estructura (markdown, code)
- Chunking por líneas/parágrafos en vez de caracteres arbitrarios
- Preservar contexto de código (no cortar en medio de function)

### Multi-idioma
- Estimación de tokens varía (japonés/chino ~2 chars/token, inglés ~4)
- Ajustar `maxChars` según idioma detectado

---

**Instincts procesados:** 18 (2026-02-23)  
**Patrón clave:** `Ollama límite 2048 tokens, nomic-embed-text, chunking necesario`  
**Confianza promedio:** 0.88  

**Casos documentados:**
- conversations/2026-02-23_d2a84f44.md (multiple embedding failures)
- Embeddings rotos: 32 errores en diferentes conversaciones

**Fix aplicado:** Chunking strategy con margen de seguridad (1500 < 2048)

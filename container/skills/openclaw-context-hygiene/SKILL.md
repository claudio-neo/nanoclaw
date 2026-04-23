# Skill: OpenClaw Context Hygiene

## Trigger
- Sistema parece lento o costoso sin razón aparente
- Barra de uso se mueve sin interacción
- "barra de uso moviéndose" o tokens consumidos en reposo
- Antes de ejecutar comandos que generan output grande
- Al configurar crons en OpenClaw
- Al notar que el sistema prompt parece muy grande

## Acción

### 1. 🚨 Workspace .md Files → System Prompt Automático
**OpenClaw inyecta TODOS los `.md` del workspace en el system prompt de CADA request.**

**Impacto:** Con 5-6 archivos grandes = 70-80KB de system prompt fijo.

**Archivos peligrosos (candidatos a archivar/eliminar):**
- `HEARTBEAT.md` (~13KB) — necesario pero reducir si crece
- `KNOWLEDGE.md` (~7.8KB) — reemplazar con `knowledge/INDEX.md`  
- `PRINCIPLES.md` (~7.3KB) — considerar si esencial
- `NOW.md`, `NIGHTSHIFT_PLAN.md` — archivar cuando ya no sean relevantes

**Acción de mantenimiento:**
```bash
# Ver qué .md files hay y sus tamaños
ls -la /home/neo/.openclaw/workspace/*.md | sort -k5 -nr

# Mover archivos no críticos fuera del workspace root
mkdir -p archive/
mv NIGHTSHIFT_PLAN.md archive/
mv NOW.md archive/
```

### 2. 🔁 Gateway Restart → System Prompt Duplicado
**Síntoma:** Gateway reiniciado múltiples veces en sesión = system prompt se repite N veces.

**Ejemplo:** 6 reinicios × 70KB = ~420KB de context. Explica Context overflow.

**Fix inmediato:**
```
/new  ← Limpiar transcript, eliminar context acumulado
```

**Prevención:** Evitar reinicios innecesarios del gateway en sesión activa.

### 3. 🚫 Crons frecuentes → NO usar sessionTarget='main'
**Problema:** Crons con `sessionTarget='main'` consumen tokens del contexto principal cada vez que se disparan.

**Con system prompt de 70KB, cada tick de DCA cuesta ~70KB en tokens de cache.**

```yaml
# ❌ CARO: DCA tick cada 5min en sesión main
sessionTarget: "main"

# ✅ ECONÓMICO: usar sesión aislada
sessionTarget: "isolated"
```

**Regla:** `sessionTarget='main'` SOLO para eventos que requieren contexto conversacional acumulado.

**Verificar:**
```bash
openclaw cron list  # revisar qué crons usan 'main'
```

### 4. 📤 Output Masivo → Redirigir a Archivo
**Antes de CADA tool call con output grande:**

| Comando | Redirigir con |
|---------|---------------|
| `git filter-branch` | `> /tmp/git-filter.log 2>&1 && echo DONE` |
| `npm install` | `> /tmp/npm.log 2>&1 && echo DONE` |
| `docker build` | `> /tmp/docker.log 2>&1 && echo DONE` |
| `journalctl -f` | `> /tmp/journal.log 2>&1` |
| `cat archivo >5KB` | `head -100 archivo` o `grep PATRON archivo` |

**Checklist pre-tool-call:**
1. ¿Output >5KB probable? → Redirigir a archivo
2. ¿Ya tengo esta info en contexto? → No duplicar
3. ¿Puedo usar grep/jq/head? → Extraer solo lo necesario

### 5. 🔍 Diagnóstico de Tokens Inesperados
**Si sospechas context inflation:**
```bash
# Ver tamaño de archivos .md en workspace
ls -la ~/.openclaw/workspace/*.md

# Ver crons activos
openclaw cron list

# Ver si hay procesos OpenClaw en background
ps aux | grep openclaw
```

**Síntomas de context inflation:**
- Tokens consumidos sin interacción
- "Barra de uso moviéndose"
- Context overflow o rate limits inesperados
- Respuestas lentas sin razón aparente

## Ejemplos
- **2026-02-17:** `git filter-branch` sobre 1,259 commits generó output masivo en contexto → 57% tokens en 30min
- **2026-02-18:** Gateway reiniciado 6x → system prompt repetido → Context overflow → fallback a Grok → $109 en tokens
- **DCA crons en main:** Cada tick de 5min + 70KB system prompt = costos silenciosos acumulados

## Fuente
Evolucionado de 5 instincts (2026-02-17, 2026-02-18)
- OpenClaw workspace injection (confidence: 0.98)
- Tool call context hygiene (confidence: 0.90)
- sessionTarget isolation (confidence: 0.92)
- Gateway restart duplication (confidence: 0.95)
- System prompt size audit (confidence: 0.95)
*Creado: 2026-02-18T12:45Z*

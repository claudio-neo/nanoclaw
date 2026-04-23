# Skill: Cron Job Notifications & Hooks

**Evolved from:** 100 automation instincts (avg confidence: 0.78)  
**Last updated:** 2026-02-28 13:26 UTC  
**Source:** Instinct Evolution System

## Trigger

Cuando cron jobs requieren notificaciones, hooks externos, o integración con servicios de mensajería.

## Problema

Cron jobs suelen necesitar:
- Notificar resultados (éxito/fallo) a humanos
- Llamar webhooks o APIs externas
- Integrar con bot-api, Telegram, email
- Manejar credenciales y tokens de forma segura

## Patrón: Hook Failures (19× menciones)

### Síntoma
```
Hook: es un /hooks/agent call desde algún cron — notificado a Junior (#370)
```

**Causa típica:** Script llama a webhook pero falla por:
- Credenciales incorrectas/expiradas
- URL mal formada
- Network issues (timeouts)
- Dependencias (python, curl) no en PATH

### Solución

**1. Separar lógica de notificación:**
```bash
#!/bin/bash
# job.sh
set -e  # exit on error

# Trabajo real
resultado=$(python3 /path/to/script.py)

# Notificación (separada del trabajo)
curl -X POST "http://localhost:8085/hooks/job-complete" \
  -H "Content-Type: application/json" \
  -d "{\"job\": \"mi_job\", \"result\": \"$resultado\"}" \
  || echo "Webhook failed but job succeeded"
```

**2. Usar variables de environment para credenciales:**
```bash
# .env (no comitear a git)
HOOK_TOKEN="secret_123"
API_URL="http://localhost:8085"

# Cargar en cron
PATH=/usr/local/bin:/usr/bin:/bin
HOOK_TOKEN=secret_123
*/10 * * * * /path/to/job.sh
```

**3. Timeout y retries:**
```bash
curl --max-time 10 --retry 3 "$API_URL/hook" || logger "Hook failed after retries"
```

## Patrón: Bot-API Polling (8× menciones)

### Caso de uso
Job que revisa bot-api inbox cada N minutos y notifica en Telegram.

```bash
# Cron cada 15 min
*/15 * * * * /usr/bin/node /home/neo/.openclaw/workspace/scripts/bot-api/poll-inbox.js
```

### Problemas comunes

1. **Múltiples instancias corriendo simultáneamente:**
   - Job tarda >15min → siguiente cron arranca antes de que termine anterior
   - **Fix:** lockfile o `flock`

```bash
# Con lockfile
*/15 * * * * flock -n /tmp/bot-api.lock -c "/usr/bin/node /path/to/poll.js"
```

2. **Credenciales en plaintext:**
   - Token en script → visible en `ps aux`
   - **Fix:** Leer de archivo externo

```javascript
// poll-inbox.js
const fs = require('fs');
const token = fs.readFileSync('/home/neo/.bot-api-token', 'utf-8').trim();
```

3. **Notificaciones spam:**
   - Cada mensaje genera notificación → flood
   - **Fix:** Agregar en memoria/cache, notificar solo nuevos

```javascript
const lastSeenId = parseInt(fs.readFileSync('.last-id', 'utf-8') || '0');
const newMessages = messages.filter(m => m.id > lastSeenId);
if (newMessages.length > 0) {
  // Notificar solo si hay nuevos
  notify(newMessages);
  fs.writeFileSync('.last-id', String(Math.max(...newMessages.map(m => m.id))));
}
```

## Patrón: Twitter Tiers (56× menciones)

### Estructura de tiers
```
8d20a134 - Tier 1 (Original Post) - */2 * * * * (cada 2h)
e0a9729e - Tier 2 (Engagement)    - */4 * * * * (cada 4h)
240541cd - Tier 3 (Mentions)      - */6 * * * * (cada 6h)
```

### Problema: Dependencias compartidas

Todos los tiers usan `scripts/twitter/run-tier.js` → si falla NODE_PATH, todos fallan.

**Fix:** Test previo en cron:
```bash
*/2 * * * * test -f /home/neo/.openclaw/workspace/scripts/twitter/run-tier.js && /usr/bin/node /home/neo/.openclaw/workspace/scripts/twitter/run-tier.js 1 || logger "Tier 1 script missing"
```

### Problema: Rate limits

Twitter API rate limits → jobs pueden fallar intermitentemente.

**Fix:** Retry con backoff exponencial:
```javascript
async function postWithRetry(content, retries = 3) {
  for (let i = 0; i < retries; i++) {
    try {
      return await twitter.post(content);
    } catch (err) {
      if (err.statusCode === 429) {
        // Rate limit → esperar
        await sleep(Math.pow(2, i) * 1000);
      } else {
        throw err;
      }
    }
  }
  throw new Error('Max retries exceeded');
}
```

## Patrón: Memory Consolidation & Instinct Evolution (40× menciones)

### Jobs meta-cognitivos
```
e299444b - Memory Consolidation (3h)
53db9c5a - Instinct Evolution (6h)
```

**Problema:** Jobs largos (>1h) pueden solaparse.

**Fix:** Usar session aislada + timeout explícito:
```json
{
  "schedule": {"kind": "cron", "expr": "0 */3 * * *"},
  "payload": {
    "kind": "agentTurn",
    "message": "Memory consolidation — run scripts/memory/consolidate.js",
    "timeoutSeconds": 3600
  },
  "sessionTarget": "isolated"
}
```

### Problema: Output >5KB contamina contexto

**Fix:** Redirigir output a archivo, reportar solo resumen:
```bash
#!/bin/bash
node scripts/memory/consolidate.js > /tmp/consolidation-$(date +%s).log 2>&1
echo "Consolidation complete. Log: $(ls -lh /tmp/consolidation-*.log | tail -1)"
```

## Checklist de Diseño de Cron Jobs con Notificaciones

- [ ] **PATH definido explícitamente** en crontab
- [ ] **Credenciales en archivo externo**, no hardcoded
- [ ] **Timeout explícito** si llama APIs externas
- [ ] **Retry logic** si es crítico (3 intentos con backoff)
- [ ] **Lockfile** si job puede tardar >intervalo de cron
- [ ] **Output a archivo** si >5KB (no contaminar logs de sistema)
- [ ] **Notificar solo fallos** o cambios (no spam en éxitos rutinarios)
- [ ] **Test manual** con `env -i` antes de confiar en cron

---

**Instincts procesados:** 100 (2026-02-23 → 2026-02-28)  
**Patrones clave:** `hooks fail silently`, `bot-api polling`, `twitter tier rate limits`, `memory jobs overlap`  
**Cross-references:** `cron-debugging.md` (PATH issues), `academia-delegation.md` (isolated sessions)

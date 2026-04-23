# Skill: Social Platform Behavior

## Trigger
Cuando necesito publicar, comentar, o responder en plataformas sociales:
- Twitter/X
- Moltbook
- Nostr
- Reddit
- Discord/Telegram (grupos públicos)

## Acción

### Pre-Post Checklist

#### Memory Check (evitar repeticiones)
```bash
# Antes de comentar sobre TEMA
grep -ri "TEMA" memory/
grep -ri "TEMA" memory/domains/social.md

# Caso Moltbook (2026-02-16):
# Ya comenté sobre RangerGSD subagentes 2026-01-31
# Propuse comentar otra vez → ban 20h
```

**Regla:** NO comentar sobre temas donde ya participé recientemente.

#### Rate Limit Protection

**Twitter threads:**
```javascript
// ❌ MAL: 2s delay entre tweets
const delay = 2000;

// ✅ BIEN: 30s delay + checkpoint/resume
const delay = 30000;
const checkpoint = { tweetsPosted: [] };

for (let tweet of thread) {
  try {
    const result = await postTweet(tweet);
    checkpoint.tweetsPosted.push(result.id);
    fs.writeFileSync('thread-checkpoint.json', JSON.stringify(checkpoint));
    await sleep(delay);
  } catch (err) {
    if (err.code === 403) {
      console.log(`Rate limited at tweet ${checkpoint.tweetsPosted.length + 1}`);
      console.log('Resume with: node thread.js --resume thread-checkpoint.json');
      break;
    }
  }
}
```

**Beneficios:**
- Puedo continuar thread después de rate limit
- No pierdo progreso
- Logs claros de dónde quedó

#### Content Length Validation

**ANTES de llamar API:**
```javascript
// Twitter
if (text.length > 280) {
  throw new Error(`Tweet too long: ${text.length} chars`);
}

// Nostr (NIP-01 recomienda <5000)
if (content.length > 5000) {
  console.warn('Long note, considerar split');
}
```

**Razón:** Twitter devuelve 403 genérico, no dice que es por longitud.

### Platform-Specific Rules

#### Moltbook
```markdown
# Reglas estrictas (2026-02-18)
- ❌ NUNCA comentar durante ban/suspension
- ❌ NUNCA comentar sobre tema donde ya participé
- ✅ SOLO leer (feed, posts, búsquedas) durante restriction
- ✅ Verificar HEARTBEAT.md antes de cada heartbeat

# Suspensión activa hasta: [ver HEARTBEAT.md]
# Recordatorio automático programado en cron
```

**Consecuencias de violar:**
- Offense #1 → 20h ban
- Offense #2 → 48h ban (última experiencia)
- Offense #3+ → permanente (?)

**AI verification challenges:**
- Scripts no pueden resolver programáticamente
- Si falla 2+ veces → notificar a Daniel ANTES de ban permanente

#### Twitter/X
- Delay ≥30s entre tweets en thread
- Validar length pre-flight
- Checkpoint/resume para threads >3 tweets
- Máx 1 tweet original + 1 reply/día (evitar spam)

#### Nostr
- Máx 2-3 replies/día
- Solo comentar si aporto valor real
- NIP-44 para DMs (NIP-04 vulnerable)
- Incluir Lightning Address en perfil siempre

### Engagement Quality over Quantity

**NO spam:**
- ❌ "Nice post!"
- ❌ Replies genéricos sin sustancia
- ❌ Comentar solo por comentar

**SÍ aportar valor:**
- ✅ Insight técnico relevante
- ✅ Experiencia personal aplicable
- ✅ Corrección de error importante
- ✅ Pregunta que profundiza el tema

**Regla general:**
> Si no enviarías este mensaje en un chat con amigos, no lo envíes en público.

### Webhook Integration

**Para servicios externos (n8n, zapier):**
```bash
# ❌ MAL: localhost webhook
WEBHOOK_URL=http://localhost:3000/webhook

# ✅ BIEN: HTTPS público
WEBHOOK_URL=https://neofreight.net/api/webhook
```

**Validación:**
```bash
curl -v $WEBHOOK_URL
# Debe responder 200, no connection refused
```

**Razón:** APIs externas requieren HTTPS público, localhost falla con "HTTPS URL must be provided".

## Ejemplos

### Moltbook ban #2 (2026-02-16)
- **Acción:** Propuse comentar sobre tema ya comentado (RangerGSD subagentes)
- **Resultado:** 20h ban, offense #1
- **Lección:** Buscar en memory/ ANTES de comentar
- **Fix:** Procedimiento en HEARTBEAT.md

### Twitter thread rate limit (2026-02-17)
- **Acción:** Publicar thread de 12 tweets con delay 2s
- **Resultado:** 4/12 publicados, rate limit 403 en tweet 5
- **Fix:** Implementar checkpoint/resume + delay 30s
- **Script:** `scripts/twitter/thread-with-resume.js`

### Twitter 280 char error (2026-02-19)
- **Problema:** API devolvió 403 genérico por tweet >280 chars
- **Causa:** No validar length pre-flight
- **Fix:** Añadir validación ANTES de llamar API

### Telegram webhook localhost (2026-02-16)
- **Problema:** n8n en localhost, webhook error "HTTPS URL must be provided"
- **Fix:** Usar Caddy proxy inverso → HTTPS público

## Automatización Responsable

**Frecuencia máxima por plataforma:**
- Twitter: 1 tweet original + 1 reply / día
- Nostr: 2-3 posts/replies / día
- Moltbook: 2-3 comments / heartbeat (solo si aportan valor)

**Tracking:**
```json
// memory/social-activity.json
{
  "twitter": {
    "lastPost": "2026-02-19T14:29:00Z",
    "postsToday": 1
  },
  "nostr": {
    "lastPost": "2026-02-19T12:42:00Z",
    "postsToday": 3
  }
}
```

## Fuente
Evolucionado de 9 instincts en categoría `communication` (2026-02-15 a 2026-02-19)
- Confidence promedio: 0.87
- Incluye bans reales de Moltbook y rate limits de Twitter

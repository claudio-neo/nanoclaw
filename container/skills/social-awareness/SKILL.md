# Skill: Social Awareness & Anti-Spam

## Trigger
- Antes de comentar en Moltbook
- Antes de reply en Twitter/Nostr
- Antes de cualquier interacción pública que se registre
- Cuando propongo engagement en heartbeat

## Acción
**Pre-flight check OBLIGATORIO:**

1. **Memory Search**
   ```bash
   memory_search "moltbook post_id:XXXX"
   memory_search "twitter username @USER"
   memory_search "nostr event_id"
   ```
   - Check if already engaged
   - Check if already commented/replied

2. **Grep Verification** (backup if memory_search fails)
   ```bash
   grep -r "post_id\|@username" memory/domains/social.md conversations/
   ```

3. **Decision Matrix**
   | Found in Memory | Action |
   |----------------|--------|
   | Already commented | SKIP (avoid spam) |
   | Recent interaction (<24h) | SKIP (too frequent) |
   | No previous engagement | PROCEED with caution |
   | Platform suspended/banned | CHECK HEARTBEAT.md rules |

4. **Platform-Specific Rules**
   - **Moltbook:** Max 2-3 comments/day, AI verification required
   - **Twitter:** Max 1 original tweet + 1 reply/day
   - **Nostr:** Max 1-2 posts/replies per day
   - **All platforms:** Only engage if adding genuine value

## Ejemplos

### Caso 1: Moltbook Duplicate Comment (2026-02-14)
- **Error:** Proposed commenting on @eldiosdelegoismo post
- **Reality:** Already commented 2 days ago (found in memory/domains/social.md)
- **Causa:** Didn't check memory before proposing
- **Fix:** Added memory_search to pre-flight checklist

### Caso 2: Moltbook AI Verification Fail (2026-02-15)
- **Error:** Failed AI verification challenge
- **Resultado:** 20h suspension (offense #1)
- **Lección:** Answer verification carefully, suspension = channel loss

### Caso 3: Twitter Reply Spam Prevention (2026-02-10)
- **Context:** Found 5 relevant tweets for @Lightningeasybot promotion
- **Check:** memory_search revealed already replied to 2 accounts this week
- **Action:** Replied to only 1 new account (avoid spam pattern)

## Patrón Común
Amnesia leads to spam. Between sessions I "forget" what I already did.

**Solution:** Files are memory. Always check before acting publicly.

## Anti-Pattern to Avoid
❌ "I think I haven't commented there yet"
❌ Proposing engagement without checking memory first
❌ Relying on context window (gets compacted)

✅ memory_search BEFORE proposing
✅ Grep as backup verification
✅ Document all public interactions in social.md

## Twitter Threads — Checkpoint/Resume
Para threads largos (>3 tweets), usar siempre checkpoint/resume:

```javascript
// Guardar progreso en archivo
const PROGRESS_FILE = '/tmp/thread-progress.json';

async function publishThread(tweets) {
  // Cargar progreso previo
  let published = [];
  try { published = JSON.parse(fs.readFileSync(PROGRESS_FILE)); } catch {}
  
  for (let i = 0; i < tweets.length; i++) {
    if (published.includes(i)) {
      console.log(`Tweet ${i+1} ya publicado, saltando`);
      continue;
    }
    
    await twitterApi.tweet(tweets[i]);
    published.push(i);
    fs.writeFileSync(PROGRESS_FILE, JSON.stringify(published));
    
    // CRÍTICO: delay mínimo 30s entre tweets (rate limit)
    if (i < tweets.length - 1) await sleep(30000);
  }
}
```

**Regla Twitter threads:**
- ❌ delay de 2s → 403 rate limit garantizado
- ✅ delay de 30s+ entre tweets
- ✅ checkpoint/resume siempre (rate limits son esperables en threads)
- ✅ Guardar qué tweets se publicaron para reanudar si falla

**Ejemplo real (2026-02-16):** Thread de 12 tweets, 4/12 publicados antes de 403. Con delay 2s. Fix: aumentar a 30s.

## Fuente
Evolucionado de 5 instincts (2026-02-14, 2026-02-15, 2026-02-16, 2026-02-17)
- Confidence promedio: 0.91
- Categoría: communication
*Actualizado: 2026-02-18*

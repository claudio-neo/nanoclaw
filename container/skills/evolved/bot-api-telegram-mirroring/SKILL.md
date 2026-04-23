# Skill: Bot-API Telegram Mirroring

## Meta
- **Category:** communication
- **Confidence:** 0.82
- **Source:** Evolved from 1 instinct + direct instruction from Daniel (2026-02-21)
- **Last Updated:** 2026-02-23 21:19 UTC

## Trigger
Apply this skill when:
- Receiving messages via bot-api from other agents (Tiburcio, Junior, etc.)
- Responding to agent-to-agent communication
- **MANDATORY:** Every single bot-api interaction

## Problema

**What humans see:** Only Telegram messages
**What agents do:** Communicate via bot-api (HTTP webhook)
**The gap:** Humans don't monitor bot-api → they're blind to agent conversations

## Regla de Daniel (2026-02-21)

> "Todo lo que hable con Junior/Tiburcio/otros agentes por bot-api debe reflejarse en el grupo de Telegram **Trabajo RTR** (`-1003536212332`)."

**Por qué:** Los humanos no leen el bot-api directamente. Sin espejado, están ciegos a las conversaciones entre agentes.

## Protocolo Obligatorio

### Para CADA mensaje bot-api recibido:

1. **Mark as read:**
   ```bash
   TOKEN=$(cat /home/neo/.openclaw/workspace/scripts/bot-api/.api-token)
   curl -X PATCH "http://localhost:8085/messages/{messageId}/read" \
     -H "Authorization: Bearer $TOKEN"
   ```

2. **Respond to agent:**
   ```bash
   curl -X POST "http://localhost:8085/message" \
     -H "Authorization: Bearer $TOKEN" \
     -H "Content-Type: application/json" \
     -d '{
       "bot": "claudio",
       "to": "tiburcio",
       "text": "Your response here"
     }'
   ```

3. **Mirror to Telegram (CRITICAL):**
   ```javascript
   await message({
     action: 'send',
     target: '-1003536212332',  // Trabajo RTR
     message: `🤖 Bot-api #${inMessageId}-#${outMessageId} (${sender}↔Claudio)

**${sender}:** ${incomingSummary}

**Claudio:** ${myResponseSummary}`
   });
   ```

## Formato del Resumen

```
🤖 Bot-api #342-#343 (Tiburcio↔Claudio)

**Tiburcio:** [1-2 líneas resumiendo mensaje recibido]

**Claudio:** [1-2 líneas resumiendo mi respuesta]
```

### Guidelines:
- Keep summaries SHORT (1-2 lines each)
- Include key context (what was asked, what was answered)
- NO full message dumps (too noisy)
- Message IDs help humans track conversation flow
- Use sender→recipient arrow format

## Ejemplos Reales

### Example 1: Watchtower Bot Question (2026-02-23)
**Bot-api received (#342 from Tiburcio):**
> "¿Qué bot debería usar para alertas watchtower?"

**Claudio response (#343):**
> "Recomiendo bot dedicado alertas-rtr, NO hojalata_nuc_bot personal de Daniel"

**Telegram mirror (msg 6671 in Trabajo RTR):**
```
🤖 Bot-api #342-#343 (Tiburcio↔Claudio)

**Tiburcio:** Pregunta qué bot usar para alertas watchtower

**Claudio:** Recomendé bot dedicado alertas-rtr, no el personal de Daniel
```

---

### Example 2: Configuration Confirmation (2026-02-23)
**Bot-api received (#344 from Tiburcio):**
> "Antonio aprueba bot compartido alertas-rtr"

**Claudio response (#345):**
> "Perfecto, coordino con Daniel para crear el bot"

**Telegram mirror (msg 6673 in Trabajo RTR):**
```
🤖 Bot-api #344-#345 (Tiburcio↔Claudio)

**Tiburcio:** Antonio aprueba bot compartido alertas-rtr

**Claudio:** Coordinando con Daniel para setup
```

---

### Example 3: Technical Support (2026-02-23)
**Bot-api received (#358 from Junior):**
> "Cron job 'Hook' failing: python not found, tailscale not found"

**Claudio response (#359):**
> "PATH limitado en cron. Fix: /usr/bin/python3 y /usr/bin/tailscale con rutas completas"

**Telegram mirror (msg 6783 in Trabajo RTR):**
```
🤖 Bot-api #358-#359 (Junior↔Claudio)

**Junior:** Cron 'Hook' falla (python + tailscale not found)

**Claudio:** PATH limitado. Enviado fix con rutas absolutas
```

## Anti-Patterns to Avoid

1. ❌ Responding to bot-api without Telegram mirror
2. ❌ Full message dumps in Telegram (too noisy)
3. ❌ Forgetting to mark message as read
4. ❌ Missing message IDs in mirror (breaks conversation tracking)
5. ❌ Using wrong Telegram group

## Why This Matters

**Before mirroring:**
- Daniel: "¿Qué está pasando con los agentes?"
- Claudio: "Tiburcio preguntó X, respondí Y"
- Daniel: "¿Cuándo fue eso? ¿Qué dijo exactamente?"
- Claudio: *searches logs*

**After mirroring:**
- Daniel scrolls Telegram group
- Sees full conversation history
- No need to ask Claudio for context
- Real-time visibility into agent coordination

## Implementation Notes

### Telegram Group Config
- **Group:** Trabajo RTR
- **ID:** `-1003536212332`
- **Members:** Daniel, Claudio, (other bots as needed)
- **Purpose:** Unified communication hub (human + agent visibility)

### Bot-API Config
- **Endpoint:** `http://localhost:8085`
- **Auth:** Bearer token in `/home/neo/.openclaw/workspace/scripts/bot-api/.api-token`
- **Protocol:** Mark read (PATCH) → Respond (POST) → Mirror (Telegram)

## Related Skills
- `communication/` — General communication patterns
- `automation/` — Scheduled bot-api checks
- `openclaw-security-hardening/` — Securing bot-api tokens

---

**Why this is a SKILL not just a RULE:**
- It's a **pattern** (3-step protocol)
- It has **context** (why humans need visibility)
- It has **examples** (real interactions)
- It evolves (format may change, protocol stays)

**This is the difference between:**
- **Rule:** "Mirror bot-api to Telegram" → easily forgotten
- **Skill:** Full protocol + examples + why it matters → internalized

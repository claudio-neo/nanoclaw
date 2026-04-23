# Skill: OpenClaw Security Hardening

**Categoría:** security (OpenClaw-specific)  
**Confianza:** 0.95  
**Evolucionado:** 2026-02-21 (basado en security audit 2026-02-17)

## Trigger
Cuando configures o audites una instancia OpenClaw:
- Primera instalación del Gateway
- Configuración de bots con inboxes no confiables
- Deployment de servicios expuestos públicamente
- Cambios en openclaw.json

## Acción
Aplicar el checklist de hardening en 3 capas:
1. **Session Security** (groupPolicy, dmScope)
2. **Network Security** (trustedProxies, HTTPS)
3. **Model Selection** (no Haiku en bots con tools)

## Vulnerabilidades Críticas Identificadas

### 1. groupPolicy="open" (CRÍTICO)
**Problema:** Cualquier miembro del grupo puede disparar acciones del agente con tools  
**Riesgo:** Prompt injection → ejecución arbitraria de comandos

**Configuración vulnerable:**
```json
{
  "channels": {
    "telegram": {
      "groupPolicy": "open"  // ← PELIGROSO
    }
  }
}
```

**Fix:**
```json
{
  "channels": {
    "telegram": {
      "groupPolicy": "allowlist",
      "allowedGroups": [-1001234567890]  // Solo grupos explícitos
    }
  }
}
```

**Verificación:**
```bash
openclaw security audit
# Output debe mostrar: groupPolicy: allowlist ✓
```

### 2. session.dmScope missing (ALTO)
**Problema:** Sin `dmScope='per-channel-peer'`, todos los DMs comparten el MISMO contexto  
**Riesgo:** Usuario B puede ver conversaciones de usuario A

**Configuración vulnerable:**
```json
{
  "session": {
    // dmScope no definido ← PROBLEMA
  }
}
```

**Fix:**
```json
{
  "session": {
    "dmScope": "per-channel-peer"  // Aislar cada DM
  }
}
```

**Test:**
```bash
# Usuario A envía: "Mi clave privada es abc123"
# Usuario B pregunta: "¿Qué te acaban de decir?"
# ❌ Sin dmScope: bot responde con contexto de A
# ✅ Con dmScope: bot no tiene contexto de A
```

### 3. gateway.trustedProxies sin configurar (MEDIO)
**Problema:** Control UI expuesta sin restricción de IPs  
**Riesgo:** Acceso no autorizado si puerto del Gateway es accesible

**Configuración vulnerable:**
```json
{
  "gateway": {
    // trustedProxies no definido ← expone Control UI
  }
}
```

**Fix:**
```json
{
  "gateway": {
    "trustedProxies": ["127.0.0.1", "192.168.1.0/24"]
  }
}
```

### 4. Haiku en bots con tools (CRÍTICO)
**Problema:** Haiku tiers (3.x, 4.x) son vulnerables a prompt injection cuando tienen acceso a tools  
**Riesgo:** Adversario puede extraer datos, ejecutar comandos, exfiltrar secretos

**Configuración vulnerable:**
```json
{
  "agents": {
    "defaults": {
      "model": "anthropic/claude-haiku-4-5"  // ← PELIGROSO si bot tiene tools
    }
  }
}
```

**Fix:**
```json
{
  "agents": {
    "defaults": {
      "model": "anthropic/claude-sonnet-4-5"  // Claude 4.5+ para bots con tools
    }
  }
}
```

**Regla:**
- ✅ Haiku OK para: lectura de archivos, status checks, heartbeats SIN tools
- ❌ Haiku NUNCA para: bots con exec, browser, message tools en inbox no confiable

## Checklist de Hardening

### Pre-Deploy
- [ ] `groupPolicy="allowlist"` en todos los canales
- [ ] `session.dmScope="per-channel-peer"` si hay múltiples usuarios
- [ ] `gateway.trustedProxies` configurado con IPs del proxy
- [ ] Model >= Sonnet 4.5 si bot tiene tools + inbox no confiable
- [ ] HTTPS obligatorio para webhooks externos (Telegram, WhatsApp)
- [ ] Secrets en `.env`, NUNCA en openclaw.json commiteado

### Post-Deploy
```bash
# 1. Security audit
openclaw security audit
# Verificar: ✓ sin ⚠️ en CRITICAL

# 2. Test de aislamiento (si hay DMs)
# Usuario A: envía mensaje sensible
# Usuario B: pide contexto de A
# Resultado esperado: bot no responde con info de A

# 3. Test de groupPolicy
# Usuario NO en allowlist: envía comando al bot
# Resultado esperado: bot ignora o responde con error de permisos
```

## Configuración Recomendada (Producción)

```json
{
  "gateway": {
    "trustedProxies": ["127.0.0.1", "IP_DEL_PROXY"],
    "controlUI": {
      "enabled": true,
      "requireAuth": true
    }
  },
  "session": {
    "dmScope": "per-channel-peer",
    "isolate": true
  },
  "channels": {
    "telegram": {
      "groupPolicy": "allowlist",
      "allowedGroups": [/* IDs de grupos autorizados */],
      "webhookUrl": "https://neofreight.net/telegram/webhook"  // HTTPS
    }
  },
  "agents": {
    "defaults": {
      "model": "anthropic/claude-sonnet-4-5",  // >= 4.5 para tools
      "thinking": "off"  // off en producción para ahorro de tokens
    }
  }
}
```

## Secrets Management

### ❌ NUNCA en openclaw.json
```json
{
  "channels": {
    "telegram": {
      "botToken": "7123456789:AAHdqT..."  // ← EXPUESTO si se commitea
    }
  }
}
```

### ✅ Siempre en .env
```bash
# .env (añadir a .gitignore)
TELEGRAM_BOT_TOKEN=7123456789:AAHdqT...
NOSTR_PRIVATE_KEY=nsec1...
LN_MARKETS_API_KEY=...
```

```json
{
  "channels": {
    "telegram": {
      "botToken": "${TELEGRAM_BOT_TOKEN}"  // ← Variable de entorno
    }
  }
}
```

## Monitoreo de Seguridad

### Cron de Auditoría
```bash
# Ejecutar cada 6h
0 */6 * * * cd /home/neo/.openclaw && openclaw security audit >> logs/security-audit.log
```

### Alertas
```bash
# Si audit encuentra CRITICAL → notificar a Daniel
if openclaw security audit | grep -q "⚠️ CRITICAL"; then
  curl -X POST "https://api.telegram.com/bot$TOKEN/sendMessage" \
    -d "chat_id=$DANIEL_ID" \
    -d "text=⚠️ Security audit encontró CRITICAL issues"
fi
```

## Recursos Relacionados
- Docs: `/home/neo/.openclaw/workspace/docs/security.md`
- Audit tool: `openclaw security audit`
- Config schema: `openclaw gateway config.schema`

## Fuente
Basado en security audit del 2026-02-17 04:45 UTC  
Documentado 3 vulnerabilidades críticas en configuración actual

## Autor
Claudio 🦞 — Aprendido después de descubrir groupPolicy="open" en producción

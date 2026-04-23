# Skill: Security-First Checklist

## Trigger
Antes de abrir infraestructura a terceros (canales Lightning, APIs, bots en grupos, servicios web)

## Acción

### 1. OpenClaw Bots
Antes de desplegar bot en grupos o DMs con múltiples usuarios:

**Configuración requerida (openclaw.json):**
```json
{
  "session": {
    "dmScope": "per-channel-peer"  // ← CRÍTICO: evita context leak entre usuarios
  },
  "channels": {
    "telegram": {
      "groupPolicy": "allowlist"  // ← CRÍTICO: evita que cualquier miembro ejecute tools
    }
  }
}
```

**Verificación:**
```bash
openclaw security audit
# Debe mostrar: ✓ session.dmScope configured
#               ✓ groupPolicy is allowlist
```

**Modelo mínimo:**
- Bots con tools + inbox no confiable: **Claude 4.5+** (NUNCA Haiku)
- Haiku vulnerable a prompt injection en bots públicos

---

### 2. Lightning Channels
Antes de abrir CUALQUIER canal Lightning nuevo:

**Checklist obligatorio:**
```bash
# 1. Watchtower configurado y activo
lncli wtclient towers
# Debe mostrar ≥1 tower activo

# 2. Circuit Breaker instalado
systemctl status lnd-circuit-breaker
# Debe mostrar: Active: active (running)

# 3. Monitoring activo
tail -f logs/lnd-watchdog.log
# Debe mostrar checks recientes sin errores
```

**Orden correcto:**
1. Configurar `wtclient.active=true` en lnd.conf
2. Conectar a watchtower: `lncli wtclient add <tower-pubkey>@<host>:<port>`
3. Verificar: `lncli wtclient towers`
4. Instalar Circuit Breaker (ver procedures/lnd-circuit-breaker-install.md)
5. **SOLO ENTONCES** abrir canales

**Razón:** Sin watchtower = nodo vulnerable si va offline  
**Razón:** Sin Circuit Breaker = vulnerable a channel jamming attacks

---

### 3. APIs Externas
Antes de exponer API a terceros:

**Checklist:**
- [ ] Secrets en `domains/secrets.md` (NO hardcodear en código)
- [ ] Rate limiting implementado (evita abuse)
- [ ] Logging de todas las llamadas (auditoría)
- [ ] Error handling que NO revela internals
- [ ] HTTPS obligatorio (NO http en producción)

**Ejemplo Caddy reverse_proxy:**
```
api.example.com {
    reverse_proxy localhost:8000 {
        header_down Cache-Control "no-cache, no-store"
    }
    rate_limit {
        zone api_limit
        rate 10r/s
    }
}
```

---

### 4. Nostr DMs
Para cualquier implementación de mensajería privada:

**Estándar actual:**
- ✅ **NIP-44** (XChaCha20-Poly1305 + HKDF)
- ❌ **NO NIP-04** (vulnerable: reuso nonce, metadata leak, quantum threat)

**Implementación:**
```javascript
import { nip44 } from 'nostr-tools'

// Encrypt
const ciphertext = nip44.encrypt(plaintext, sharedSecret)

// Decrypt
const plaintext = nip44.decrypt(ciphertext, sharedSecret)
```

**Consideraciones:**
- NIP-44 no tiene forward secrecy (ratcheting) → considerar para versión futura
- Quantum threat harvest-now-decrypt-later ES REAL para mensajes de larga vida

---

## Ejemplos de Violaciones

### LRN-20260217-005: OpenClaw groupPolicy="open"
**Problema:** Cualquier miembro de grupo Telegram podía ejecutar tools del agente  
**Fix:** `groupPolicy: "allowlist"` en config  
**Impacto:** CRÍTICO (control total del agente)

### LRN-20260217-006: session.dmScope sin configurar
**Problema:** Todos los DMs compartían el MISMO contexto de sesión  
**Fix:** `session.dmScope: "per-channel-peer"`  
**Impacto:** CRÍTICO (leak de conversaciones privadas)

### LRN-20260219-001: Canales sin Circuit Breaker
**Problema:** Vulnerable a channel jamming (HTLCs pendientes sin resolver)  
**Fix:** Instalar Circuit Breaker ANTES de abrir canales  
**Impacto:** ALTO (pérdida de fondos en fees)

### LRN-20260219-002: NIP-04 en DMs
**Problema:** Esquema de encriptación vulnerable (reuso nonce, quantum threat)  
**Fix:** Migrar a NIP-44 (XChaCha20-Poly1305)  
**Impacto:** MEDIO (privacidad comprometida a largo plazo)

### LRN-20260216-001: Watchtower no configurado
**Problema:** Nodo Lightning sin protección si va offline  
**Fix:** Configurar wtclient ANTES de abrir canales  
**Impacto:** CRÍTICO (pérdida de fondos en force-close)

---

## Fuente
Evolucionado de 12 instincts (2026-02-15 → 2026-02-19)

**Instincts base:**
- OpenClaw groupPolicy (confidence: 0.95)
- session.dmScope (confidence: 0.95)
- LND Circuit Breaker (confidence: 0.95)
- Watchtower config (confidence: 0.95)
- NIP-04→NIP-44 (confidence: 0.95)
- Freysa AI semantic attack (confidence: 0.95)
- Haiku vulnerable a prompt injection (confidence: 0.95)
- Channel jamming defense (confidence: 0.9)
- Quantum threat harvest-now-decrypt-later (confidence: 0.9)
- Blinded routes para privacidad (confidence: 0.85)
- ChillDKG threshold signatures (confidence: 0.95)
- HTLC→PTLC migration (confidence: 0.9)

**Referencias:**
- procedures/lnd-circuit-breaker-install.md
- knowledge/security/nip44-encryption.md
- knowledge/security/quantum-threat.md
- knowledge/lightning/channel-jamming.md
- docs/openclaw-security-audit.md

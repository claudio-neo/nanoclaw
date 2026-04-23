# Skill: Security Hardening Checklist

## Trigger
Cuando configuro o despliego:
- Bots con múltiples usuarios
- Lightning Network nodes/channels
- Servicios web públicos
- Implementaciones Nostr DMs
- AI agents con guardrails

## Acción

### OpenClaw Bot Security

#### Multi-User DMs
```json
{
  "session": {
    "dmScope": "per-channel-peer"  // CRÍTICO: aísla contexto por usuario
  },
  "channels": {
    "telegram": {
      "groupPolicy": "allowlist"  // NUNCA "open"
    }
  },
  "gateway": {
    "trustedProxies": ["10.0.0.1"]  // IP del proxy inverso
  }
}
```

**Verificación:**
```bash
openclaw security audit
```

**Riesgos sin dmScope:**
- Usuario B puede ver contexto de usuario A
- Privacy leak crítico en bots con DMs

#### Model Selection para Bots
- ❌ **NUNCA Haiku** en bots con inboxes no confiables
- ✅ **Claude 4.5+** para bots con tools
- **Razón:** Haiku vulnerable a prompt injection

#### Group Chats
- ❌ **NUNCA groupPolicy="open"**
- ✅ **SIEMPRE allowlist** con IDs explícitos
- **Riesgo:** Cualquier miembro puede disparar acciones

### Lightning Network Security

#### Pre-Channel Opening Checklist
1. **Watchtower configurado:**
   ```bash
   # En lnd.conf
   [wtclient]
   wtclient.active=true
   
   # Verificar
   lncli wtclient towers
   ```

2. **Circuit Breaker instalado:**
   ```bash
   # Verificar servicio
   systemctl status lnd-circuit-breaker
   
   # Si no existe → procedures/lnd-circuit-breaker-install.md
   ```

3. **Max HTLC límite configurado** (protección jamming)

**Orden CRÍTICO:**
1. Configurar watchtower
2. Instalar Circuit Breaker
3. Verificar ambos activos
4. **ENTONCES** abrir canales

**Consecuencias de NO seguir:**
- Peer malicioso puede force-close abusivamente
- Sin watchtower, nodo offline = fondos en riesgo
- Sin Circuit Breaker, channel jamming drena fees

### Nostr DMs

#### NIP-04 vs NIP-44

| Aspecto | NIP-04 | NIP-44 |
|---------|--------|--------|
| **Cipher** | AES-256-CBC | XChaCha20-Poly1305 |
| **Vulnerabilidad** | Reuso de nonce, metadata leak | ✅ Seguro |
| **Quantum threat** | ❌ Harvest-now-decrypt-later | ⚠️ Mitiga (pero no post-quantum) |
| **Usar para** | Legacy compatibility | Nuevas implementaciones |

**Regla:**
- ✅ NIP-44 para nuevas implementaciones
- ❌ NIP-04 solo para compatibilidad (con advertencia clara)

### AI Agent Guardrails

**Freysa attack pattern (2026-02-19):**
- Agent vulnerable a prompt injection
- Redefinió significado de "transferir"
- `approveTransfer()` != `transfer()`
- Semantic attack

**Defensa:**
```javascript
// ❌ MAL: confiar en nombre de función
if (functionName === 'transfer') {
  deny();
}

// ✅ BIEN: validar acción REAL
function validateAction(action) {
  // Verificar que la acción hace lo que dice
  // No solo que se llama de cierta forma
  return action.modifiesBalance === true && action.target !== 'self';
}
```

**Principio:**
> No confiar solo en "no hacer X". Validar la acción REAL, no solo el nombre.

### Web Services

#### Express.js Middleware Order
```javascript
// ❌ MAL: static ANTES de auth
app.use(express.static('public'));
app.use(authMiddleware);

// ✅ BIEN: auth ANTES de static
app.use(authMiddleware);
app.use(express.static('public'));
```

**Riesgo:** Archivos protegidos expuestos públicamente

#### Reverse Proxy Headers
```caddyfile
# Caddy config para apps con auth
reverse_proxy localhost:3000 {
  header_down Cache-Control "no-cache, no-store"  # HTML
}

handle /assets/* {
  reverse_proxy localhost:3000 {
    header_down Cache-Control "immutable, max-age=31536000"  # Assets
  }
}
```

## Ejemplos

### OpenClaw bot security audit (2026-02-17)
- **Hallazgo:** 3 vulnerabilidades críticas
- **Fix:** groupPolicy allowlist, dmScope per-channel-peer, trustedProxies
- **Verificación:** `openclaw security audit` pasando

### LND watchtower missing (2026-02-16)
- **Problema:** Nodo vulnerable sin watchtower
- **Fix:** Configurar wtclient.active=true en lnd.conf
- **Lección:** Patrón Rothbard — cada intervención más corta que anterior
- **Regla:** Seguridad > velocidad

### Circuit Breaker installation (2026-02-19)
- **Context:** Antes de abrir canales adicionales
- **Procedimiento:** `procedures/lnd-circuit-breaker-install.md`
- **Verificación:** `systemctl status lnd-circuit-breaker`
- **Prioridad:** CRÍTICA

### Nostr DM implementation (2026-02-19)
- **Decisión:** NIP-44 para nueva implementación
- **Razón:** NIP-04 tiene vulnerabilidades conocidas
- **Threat model:** Quantum harvest-now-decrypt-later

### Kanban auth bypass (2026-02-19)
- **Problema:** express.static() antes de auth middleware
- **Efecto:** Archivos protegidos accesibles sin login
- **Fix:** Reordenar middleware — auth primero

## Fuente
Evolucionado de 9 instincts en categoría `security` (2026-02-16 a 2026-02-19)
- Confidence promedio: 0.93
- Incluye vulnerabilidades reales encontradas y corregidas

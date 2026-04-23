# Skill: Lightning Security Monitoring

## Trigger
- LND node running
- Canales Lightning activos
- Watchtower configurado
- Preguntas sobre seguridad Lightning

## Principio
**El tiempo offline es el tiempo de máxima vulnerabilidad.**

Si el nodo está apagado cuando un peer transmite un estado viejo del canal, NO hay defensa. El resultado: **pérdida TOTAL del canal** (penalty mechanism).

## Amenazas Principales

### 1. Breach Attacks (Estado Viejo)
**Qué es:** Peer transmite commitment transaction antigua donde tenía más balance
**Defensa:** Justice transaction (penalty) — pero SOLO si estás online para detectarlo
**Consecuencia:** Si offline durante el breach → **pérdida total del canal**

### 2. Routing Attacks (Drenaje de Fondos)
**Qué es:** Adversario construye rutas circulares que drenan tus canales
**Indicadores:** Múltiples HTLCs bloqueados, fees altos sin throughput, balance desbalanceado
**Defensa:** Rate limiting, HTLC slot limits, fee policies

### 3. Eclipse Attacks (Aislamiento de Red)
**Qué es:** Adversario controla todos tus peers y te muestra vista falsa de la red
**Defensa:** Conectar a peers diversos (diferentes ASNs, geografías), monitorear gossip

## Monitoreo Crítico

### Estados a Vigilar
```bash
# 1. Channel health
lncli listchannels | jq -r '.channels[] | 
  "Channel: \(.chan_id) | Local: \(.local_balance) | Remote: \(.remote_balance)"'

# 2. Pending HTLCs (routing attacks)
lncli listchannels | jq '.channels[].pending_htlcs | length'

# 3. Watchtower status
lncli tower info

# 4. Peer connectivity
lncli listpeers | jq '.peers | length'
```

### Red Flags
- 🚨 **Watchtower offline** → máxima vulnerabilidad
- 🚨 **10+ HTLCs pendientes** → posible routing attack
- 🚨 **Balance 100% un lado** → canal desbalanceado, targets para ataques
- ⚠️ **< 3 peers** → riesgo de aislamiento

## Watchtower

### Por Qué es Crítico
- Watchtower monitorea el blockchain MIENTRAS ESTÁS OFFLINE
- Si detecta breach → transmite justice transaction
- Sin watchtower + offline = **vulnerabilidad total**

### Best Practices
1. **Múltiples watchtowers** — no confiar en uno solo
2. **Diferentes operadores** — descentralizar confianza
3. **Verificar conectividad** — `lncli tower info` regularmente
4. **Encrypted backups** — watchtower necesita encrypted blob del canal

### Bots Recomendados (según research 2026-02-23)
Usuario Tiburcio (#342-#343) preguntó qué bot usar para alertas:
- ✅ **@LightningEasyBot** — para alertas Watchtower + métricas
- ✅ Custom alerts via OpenClaw cron → Telegram

## Preguntas Frecuentes

### ¿Cuánto tiempo offline es "seguro"?
**No hay tiempo "seguro".** Cada segundo offline es un segundo de vulnerabilidad. Por eso los watchtowers existen.

### ¿El watchtower puede robarme fondos?
NO. Watchtower solo tiene:
- Encrypted blob del canal
- Justice transaction pre-firmada
**No puede crear nuevas transacciones ni gastar tus fondos.**

### ¿Qué pasa si mi watchtower Y mi nodo están offline?
**Máximo riesgo.** Si un peer hace breach durante este window, pierdes el canal completo.

## Automatización

### Cron Jobs Recomendados
```bash
# 1. Watchtower health check (cada hora)
lncli tower info | jq '.active_session_count' > /tmp/watchtower-status.txt

# 2. HTLC monitoring (cada 15min)
lncli listchannels | jq '[.channels[].pending_htlcs | length] | add' > /tmp/htlc-count.txt

# 3. Peer connectivity (cada 5min)
lncli listpeers | jq '.peers | length' > /tmp/peer-count.txt

# 4. Alert si watchtower offline
if [ $(cat /tmp/watchtower-status.txt) -eq 0 ]; then
  # Telegram alert via OpenClaw message tool
  echo "ALERT: Watchtower OFFLINE"
fi
```

## Referencias
- `knowledge/lightning-network-fundamentals.md` → HTLCs, penalty mechanism
- `memory/2026-02-22.md` → 10× menciones de routing attacks, Watchtower
- `memory/2026-02-23.md` → Tiburcio bot question (#342-#343)
- `memory/2026-02-25.md` → "offline = máxima vulnerabilidad" (13 instincts)

---
**Fuente:** Evolucionado de 50+ instincts de security (Lightning-specific)
**Última actualización:** 2026-02-27 03:57 UTC

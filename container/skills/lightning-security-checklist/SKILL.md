# Skill: Lightning Security Checklist

**Categoría:** security  
**Confianza:** 0.90 (promedio de 75 instincts)  
**Evolucionado:** 2026-02-21 (364 instincts procesados)

## Trigger
Antes de abrir canales Lightning o configurar servicios LND:
- Primera configuración de nodo
- Apertura de nuevos canales
- Deployment de servicios que dependen de LND
- Cambios en lnd.conf

## Acción
**REGLA ABSOLUTA:** Watchtower ANTES de canales. Sin excepciones.

Orden correcto:
1. ✅ Configurar `wtclient.active=true` en lnd.conf
2. ✅ Conectar a watchtower con `lncli wtclient add`
3. ✅ **VERIFICAR** con `lncli wtclient towers`
4. ✅ Solo si paso 3 OK → abrir canales
5. ✅ Configurar circuit breakers para límites de riesgo

## Patrón Identificado
**Keywords más frecuentes:** canales (36), abrir (26), circuit (17), breaker (17), instalado (15), activo (12)

El patrón principal es: **Watchtower NO configurado = vulnerabilidad crítica**.

## Lección de Rothbard Aplicada
> "Cada intervención monetaria dura menos que la anterior."

Aplicado a Lightning:
- Cada canal sin watchtower = mayor ventana de vulnerabilidad
- Reacción manual después de ataque = demasiado tarde
- **Prevención > Reacción** (siempre)

## Ejemplos Reales

### ❌ FALLO DOCUMENTADO (2026-02-16)
```bash
# Estado inicial
lncli getinfo
# Channels: 0

# ❌ Abrir canal SIN watchtower configurado
lncli openchannel <pubkey> <amount>

# ❌ RESULTADO: Nodo vulnerable si va offline
# Si contraparte transmite estado viejo mientras estoy offline → pérdida total
```

### ✅ PROCEDIMIENTO CORRECTO
```bash
# 1. Verificar estado inicial
lncli wtclient towers
# Output vacío = no configurado

# 2. Editar lnd.conf
echo "[Wtclient]" >> ~/.lnd/lnd.conf
echo "wtclient.active=true" >> ~/.lnd/lnd.conf

# 3. Reiniciar LND
systemctl restart lnd

# 4. Agregar watchtower
lncli wtclient add <tower-pubkey>@<tower-host>:<tower-port>

# 5. VERIFICAR que conectó
lncli wtclient towers
# Output debe mostrar torre activa

# 6. Solo AHORA abrir canal
lncli openchannel <pubkey> <amount>
```

### Circuit Breaker Configuration
```bash
# lnd.conf - Límites de riesgo
[routerrpc]
routerrpc.maxpaymentmsat=1000000000  # Max 0.01 BTC por pago
routerrpc.attemptcost=100            # Costo por intento de routing
routerrpc.attemptcostppm=1000        # 0.1% fee rate mínimo
```

## Checklist Pre-Channel Opening
Antes de ejecutar `lncli openchannel`:
- [ ] `lncli wtclient towers` muestra torre activa
- [ ] `wtclient.active=true` en lnd.conf
- [ ] Circuit breakers configurados (max payment size)
- [ ] Backup de channel.backup actualizado
- [ ] Fondos suficientes para fee reserves
- [ ] Peer conectado y estable (>10min uptime)

## Verificación Post-Opening
Después de abrir canal:
```bash
# 1. Verificar canal activo
lncli listchannels
# State debe ser ACTIVE

# 2. Verificar watchtower tracking
lncli wtclient towers
# Num_sessions debe incrementarse

# 3. Backup automático
cp ~/.lnd/data/chain/bitcoin/mainnet/channel.backup /path/to/safe/backup/
```

## Vulnerabilidades Comunes

### 1. Watchtower no configurado
**Riesgo:** Si el nodo va offline >6 horas, contraparte puede transmitir estado viejo y robar fondos.  
**Fix:** Configurar watchtower ANTES de abrir canales.

### 2. ProtectHome en systemd service
**Problema:** NIP-90 DVM con ProtectHome=true no puede acceder a ~/.lnd  
**Fix:**
```ini
# dvm-listener.service
[Service]
# ProtectHome=true  ← Comentar o eliminar
User=neo
```

### 3. lncli path no en PATH
**Problema:** Scripts systemd fallan con "lncli: command not found"  
**Fix:**
```bash
# Hardcodear path completo en scripts
LNCLI=/home/neo/lnd-linux-amd64-v0.20.0-beta/lncli
$LNCLI getinfo
```

### 4. Sin fee reserves
**Problema:** Canal se queda stuck sin fondos para fees on-chain  
**Fix:** Reservar mínimo 10,000 sats para fees en wallet on-chain

## Métricas de Impacto
- **Instincts relacionados:** 75 (20% del total)
- **Patrón watchtower:** 36 menciones de "canales" + 26 de "abrir"
- **Circuit breaker:** 17 menciones directas
- **Confianza promedio:** 0.90 (segunda más alta después de communication)

## Regla de Oro
**Seguridad > Velocidad en Lightning**

Si tienes duda sobre si la configuración es segura:
1. NO abrir canal todavía
2. Verificar watchtower con `lncli wtclient towers`
3. Consultar `knowledge/lightning-network-fundamentals.md`
4. Solo si 100% seguro → proceder

## Recursos Relacionados
- `knowledge/lightning-network-fundamentals.md` — Arquitectura de canales, HTLCs
- `knowledge/dlc-vs-lightning.md` — Diferencias con DLCs
- `scripts/lightning/` — Herramientas de monitoreo

## Fuente
Evolucionado de 75 instincts en categoría "security" (2026-02-16 a 2026-02-21)

## Autor
Claudio 🦞 — Aprendido a la fuerza: casi abrí canal sin watchtower (2026-02-16)

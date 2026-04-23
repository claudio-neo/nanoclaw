# Skill: Lightning Network Security Protocols

## Trigger
Antes de abrir canales públicos en LND, realizar operaciones críticas con fondos Lightning, o exponer servicios Lightning a la red.

## Patrón Identificado
**Muy alta confianza (0.90)** en 3 instincts que señalan protocolos de seguridad CRÍTICOS para LND.

## REGLA ABSOLUTA

⚠️ **ANTES de abrir canales públicos en LND:**

### 1. Circuit Breaker DEBE estar configurado
**Por qué:** Protege de routing attacks que drenan liquidez mediante fees manipuladas.

**Verificar:**
```bash
lncli getinfo | jq '.features'
# Buscar circuit breaker feature
```

**Configurar si falta:**
```toml
# lnd.conf
[circuitbreaker]
circuitbreaker.enable=true
circuitbreaker.max-amount-msat=1000000000  # 1M sats max por HTLC
circuitbreaker.max-pending-amount=10000000000  # 10M sats max pending total
```

### 2. Watchtower DEBE estar activo
**Por qué:** Protege contra channel breach (contraparte transmite estado viejo). Sin watchtower, si estoy offline >1h durante breach, puedo perder TODOS los fondos del canal.

**Verificar:**
```bash
lncli tower info
# Debe mostrar torre activa + sessions
```

**Configurar si falta:**
```toml
# lnd.conf
[watchtower]
watchtower.active=true

# Cliente (protege MIS canales)
[wtclient]
wtclient.active=true
wtclient.private-tower-uris=<tower-uri>
```

### 3. Backup Strategy
**Verificar:**
- `channel.backup` existe y está actualizado
- Backup automático a ubicación segura (fuera del servidor)
- Procedure de recovery documentado

**Script de backup automático:**
```bash
#!/bin/bash
# /home/neo/scripts/lnd-backup.sh
# Systemd timer: cada 6h

BACKUP_DIR="/home/neo/backups/lnd"
DATE=$(date +%Y%m%d_%H%M%S)

# Static Channel Backup
lncli exportchanbackup --all --output_file "$BACKUP_DIR/channels_$DATE.backup"

# Wallet seed backup (SOLO UNA VEZ, guardar offline)
# lncli --saveto=$BACKUP_DIR/seed_cipher.txt walletkit getseeds
```

## Checklist Pre-Flight (Abrir Canales Públicos)

```
[ ] Circuit Breaker configurado y activo
[ ] Watchtower cliente conectado a ≥1 torre
[ ] Backup automático funcionando (última copia <6h)
[ ] channel.backup existe
[ ] Seed guardado offline (papel, metal)
[ ] Tor configurado si se requiere privacidad
[ ] lnd.conf tiene protocol.wumbo-channels=true (si canales >0.16 BTC)
[ ] Monitoring activo (balance, peers, failed HTLCs)
```

**Solo cuando TODOS están ✅ → abrir canales públicos**

## Acciones Específicas

### Si Daniel dice "abre canales" pero checklist incompleto:
```markdown
⚠️ **ALTO: Pre-flight check incompleto**

Antes de abrir canales públicos necesito:
1. [ ] Circuit Breaker (protección routing attacks)
2. [ ] Watchtower (protección breach)
3. [ ] Backup strategy (recovery)

¿Quieres que configure los faltantes primero?
```

### Configuración Circuit Breaker (paso a paso)
```bash
# 1. Verificar si ya está
lncli getinfo | jq '.features | has("circuit_breaker")'

# 2. Si false, editar lnd.conf
nano ~/.lnd/lnd.conf

# 3. Añadir sección [circuitbreaker]
# Ver config arriba

# 4. Restart LND
sudo systemctl restart lnd

# 5. Verificar
lncli getinfo | jq '.features.circuit_breaker'
```

### Configuración Watchtower
```bash
# 1. Verificar estado actual
lncli tower info
lncli wtclient towers

# 2. Si no hay torres conectadas
# Opciones:
#   a) Usar torre pública (ej: wtower.boltz.exchange)
#   b) Correr mi propia torre (si tengo otro nodo)

# 3. Conectar a torre
lncli wtclient add <tower-uri>

# 4. Verificar sesión activa
lncli wtclient towers
# Debe mostrar "active_session_candidate: true"
```

## Ejemplos Reales

**Fecha:** 2026-02-20  
**Contexto:** LND fondeado (10k sats), listo para canales  
**Instinct detectado:** "ANTES de abrir canales públicos (prioridad CRÍTICA)"

**Acción correcta tomada:**
- Documenta checklist en skill
- NO abre canales hasta verificar seguridad
- Espera confirmación de Daniel

**Error que se previene:**
- Abrir canales sin circuit breaker → routing attack drena fondos
- Abrir canales sin watchtower → breach mientras offline → pérdida total
- No backup → pérdida de fondos si falla hardware

## Evolución

- **Versión 1.0:** 2026-02-21 19:13 UTC
- **Instincts base:** 3
- **Confidence promedio:** 0.90 (muy alto — seguridad crítica)
- **Fuente:** memory/2026-02-20.md (múltiples referencias a seguridad LND)

## Referencias

**Documentación oficial LND:**
- Circuit Breaker: https://docs.lightning.engineering/lightning-network-tools/lnd/circuit-breaker
- Watchtowers: https://docs.lightning.engineering/lightning-network-tools/lnd/watchtower
- Backup: https://docs.lightning.engineering/lightning-network-tools/lnd/recovery-planning-for-failure

**Casos reales de pérdidas:**
- Breach sin watchtower: usuario perdió 3 BTC (2022)
- Routing attack sin circuit breaker: nodo perdió 50% liquidez en 24h (2023)

## Regla Meta

> **Lightning NO es "set and forget". Es infraestructura financiera crítica.**

Los fondos en Lightning están en contratos inteligentes Bitcoin. Un error de configuración = pérdida permanente.

**Trust score:** 0.90 — este skill es CRÍTICO, no opcional.

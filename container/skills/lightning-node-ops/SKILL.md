# Skill: Lightning Node Operations

## Trigger
Cuando configures, operes o debuggees un nodo Lightning (LND). Apertura de canales, rebalancing, watchtower, seguridad.

## Acción

### 1. 🚨 OBLIGATORIO: Watchtower ANTES de Canales
**Regla estricta — no negociable:**

```bash
# Paso 1: Configurar lnd.conf
[watchtower]
wtclient.active=true

# Paso 2: Reiniciar LND
sudo systemctl restart lnd

# Paso 3: Conectar watchtower
lncli wtclient add <pubkey>@<host>:<port>

# Paso 4: VERIFICAR (esto debe mostrar al menos 1 torre)
lncli wtclient towers

# Paso 5: SOLO AHORA abrir canales
lncli openchannel --node_key=<pubkey> --local_amt=<sats>
```

**Si `lncli wtclient towers` devuelve vacío → NO abrir canales.**

**Watchtowers públicos conocidos:**
- ACINQ: `03c2abfa93eacec04721c019644584424aab2ba4dff3ac9bdab4e9c97007491dda@3.33.236.230:9735`
- Olympus: ver lista actualizada en https://amboss.space

### 2. Rebalancing — Prerrequisitos
**BOS (Balance-of-Satoshis) v20.0.2+ instalado:**
```bash
bos --version
```

**MÍNIMO 2 canales activos para rebalancing:**
```bash
lncli listchannels | python3 -c "
import json,sys
d=json.load(sys.stdin)
print(f'Canales activos: {len(d[\"channels\"])}')
"
```

Si hay solo 1 canal → rebalancing no aplica. Abrir más canales primero.

### 3. Channel Balance Tracking Continuo
**Iniciar tracking desde el primer canal:**

```bash
# Script: channel-balance-cron.sh
#!/bin/bash
TIMESTAMP=$(date -u +%Y-%m-%dT%H:%M:%SZ)
CHANNELS=$(lncli listchannels 2>/dev/null)
LOCAL=$(echo "$CHANNELS" | python3 -c "
import json,sys
d=json.load(sys.stdin)
total = sum(int(c['local_balance']) for c in d['channels'])
print(total)
")
REMOTE=$(echo "$CHANNELS" | python3 -c "
import json,sys
d=json.load(sys.stdin)
total = sum(int(c['remote_balance']) for c in d['channels'])
print(total)
")
echo "{\"timestamp\":\"$TIMESTAMP\",\"local_balance\":$LOCAL,\"remote_balance\":$REMOTE}" >> channel-balance-history.jsonl
```

```bash
# Cron hourly
0 * * * * /home/neo/.openclaw/workspace/scripts/channel-balance-cron.sh
```

### 4. systemd Service para LND Tools
**ProtectHome bloquea acceso a `~/.lnd`:**

```ini
[Service]
# ❌ EVITAR
ProtectHome=true

# ✅ Permitir acceso
# No usar ProtectHome, o usar read-only si no necesita escribir

# Paths hardcodeados para scripts de sistema
Environment="LNCLI=/home/neo/lnd-linux-amd64-v0.20.0-beta/lncli"
Environment="LND_DIR=/home/neo/.lnd"
```

### 5. Verificar Salud del Nodo
```bash
# Estado general
lncli getinfo

# Canales activos
lncli listchannels | python3 -c "
import json,sys
d=json.load(sys.stdin)
for c in d['channels']:
  print(f\"{c['chan_id']}: local={c['local_balance']} remote={c['remote_balance']} active={c['active']}\")
"

# Watchtower
lncli wtclient towers

# Peers
lncli listpeers | python3 -c "import json,sys; d=json.load(sys.stdin); print(f\"Peers: {len(d['peers'])}\")"
```

### 6. Métricas de Liquidez (Gini Coefficient)
Con 1 canal: Gini=0 (sin desigualdad — todo en 1 canal)
Con 2+ canales: Gini mide distribución de liquidez

```python
def gini(balances):
    if len(balances) < 2: return 0
    n = len(balances)
    s = sorted(balances)
    return sum(abs(s[i]-s[j]) for i in range(n) for j in range(n)) / (2 * n * sum(s))
```

Gini > 0.7 = rebalancing urgente
Gini 0.3-0.7 = monitor
Gini < 0.3 = bien balanceado

## Ejemplos

**2026-02-17:** Watchtower no configurado antes de auditoría de seguridad → vulnerabilidad detectada
**2026-02-17:** BOS instalado pero solo 1 canal → rebalancing no aplicable aún
**2026-02-16:** ProtectHome en NIP-90 DVM service → bloqueaba lncli en home dir

## Fuente
Evolucionado de 6 instincts (2026-02-16, 2026-02-17)
*Creado: 2026-02-17T07:45Z*

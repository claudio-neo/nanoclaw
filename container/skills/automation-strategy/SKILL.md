# Skill: Automation Strategy - Systemd vs OpenClaw Cron

## Trigger
Cuando necesito decidir DÓNDE ejecutar una tarea automatizada.

## Patrón Identificado
Alta confiencia (0.76) en 12 instincts que muestran el trade-off entre:
- **Systemd/scripts puros:** $0 de costos, pero sin razonamiento
- **OpenClaw cron:** Consume tokens, pero puede razonar y adaptar

## Decision Tree

```
┌─ ¿La tarea necesita RAZONAR? ────┐
│                                   │
│  SÍ: Interpretar, decidir,       │  NO: Determinista,
│      analizar contexto            │      mismos pasos siempre
│                                   │
│  → OpenClaw Cron                  │  → Systemd/Pure Script
│    (tokens, pero inteligente)    │    ($0, pero mecánico)
└───────────────────────────────────┘
```

## Reglas

### ✅ SYSTEMD/SCRIPT PURO ($0) cuando:
1. **Proceso determinista** — siempre los mismos pasos
2. **No requiere interpretación** — check binario (up/down, exists/not)
3. **Alta frecuencia** — cada 5min, cada 1min (tokens se acumulan)
4. **Operación crítica** — salud del sistema, backups, no debe fallar

**Ejemplos:**
- Bitcoin node health (cada hora) → systemd timer
- Disk usage check → systemd timer
- Git auto-commit + push → systemd timer
- Valhalla build monitor → systemd timer (cada 30min)
- DVM systemd service → always running, no cron

### ✅ OPENCLAW CRON (tokens) cuando:
1. **Requiere razonamiento** — "¿Este post es spam o valor?"
2. **Decisiones contextuales** — "¿Respondo este comentario?"
3. **Baja frecuencia** — 1×/día, cada 6h (tokens manejables)
4. **Tareas creativas** — escribir posts, responder, analizar

**Ejemplos:**
- Memory consolidation (cada 3h) → OpenClaw cron
- Instinct evolution (cada 6h) → OpenClaw cron
- Nostr feed browsing (cada 6h) → OpenClaw cron
- Context hygiene check (cada 30min) → OpenClaw cron (necesita decidir qué limpiar)

## Acciones Específicas

### Al Crear Nueva Tarea Automatizada

1. **Preguntarme:**
   - ¿Siempre hace lo mismo? → Script puro
   - ¿Necesita decidir basado en contexto? → OpenClaw cron

2. **Verificar frecuencia:**
   - Alta (>1×/hora) + determinista → SOLO systemd
   - Baja (<1×/día) + razonamiento → OpenClaw cron OK

3. **Calcular costos estimados:**
   - Script cada 5min × 1 día = 288 ejecuciones × $0 = $0
   - Cron cada 5min × 1 día = 288 turns × tokens = $$$ prohibitivo
   
4. **Documentar decisión:**
   - Systemd: `/etc/systemd/system/*.timer` + `*.service`
   - OpenClaw: `cron list` debe mostrar schedule claro

### Migraciones Recientes (Lecciones)

**2026-02-21:** Valhalla build monitor
- **Antes:** OpenClaw cron cada 30min (tokens desperdiciados)
- **Después:** Systemd timer (valhalla-safe-build-monitor.timer)
- **Por qué:** Check determinista (docker ps, parse output, notify si cambio)
- **Ahorro:** ~48 turns/día = 100% ahorro

**2026-02-20:** Sleep consolidation
- **Correcto:** OpenClaw cron cada 3h
- **Por qué:** Lee memory/, extrae patrones, cross-references, decisiones complejas
- **Costo justificado:** Produce insights que no puede hacer un script

## Ejemplos Reales

### Script Puro: Bitcoin Node Health
```bash
#!/bin/bash
# /home/neo/scripts/bitcoin-health.sh
# Systemd timer: cada hora

SYNC=$(bitcoin-cli getblockchaininfo | jq -r '.verificationprogress')
if (( $(echo "$SYNC < 0.9999" | bc -l) )); then
  echo "⚠️ Bitcoin sync: $SYNC" | tee -a /var/log/bitcoin-health.log
fi
```

**Por qué systemd:** Check simple, mismo comando siempre, alta frecuencia.

### OpenClaw Cron: Instinct Evolution
```javascript
// Cron job cada 6h
// Lee instincts.jsonl, agrupa, identifica patrones, crea skills
// REQUIERE razonamiento → OpenClaw
```

**Por qué OpenClaw:** Analiza patrones, decide confidence, escribe markdown contextual.

## Evolución

- **Versión 1.0:** 2026-02-21 19:12 UTC
- **Instincts base:** 12
- **Confidence promedio:** 0.76
- **Lección clave:** "Todo lo que pueda correr en el sistema con costes cero, los pasamos allí"

## Meta-Regla

> **Systemd para músculos (repetitivo), OpenClaw para cerebro (razonamiento)**

Si puedes escribir el pseudocódigo en 10 líneas de bash sin if's complejos → systemd.  
Si necesitas "leer, interpretar, decidir" → OpenClaw.

## Próximos Candidatos a Migrar

1. **Context size monitor** — cada 30min, si >60% → alert
   - Actual: OpenClaw cron
   - Candidato: Systemd (check determinista)
   
2. **LND channel balance** — cada hora, alertar si <10%
   - Systemd (no requiere razonamiento)

3. **Nostr DVM requests** — 24/7 listening
   - Systemd service (ya migrado 2026-02-20)

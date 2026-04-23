# Skill: Cost Optimization Decisions

## Trigger
Cuando necesito decidir entre:
- System cron vs OpenClaw cron
- Modelo AI (Haiku vs Sonnet vs Opus)
- Arquitectura de servicios
- Implementación de features

## Acción

### System Cron vs OpenClaw Cron

**Regla de Daniel:**
> "Cualquier cron que pueda correr en el sistema con costes cero, los pasamos allí."

| Criterio | System Cron | OpenClaw Cron |
|----------|-------------|---------------|
| **Script puro** (bash/python sin LLM) | ✅ $0/mes | ❌ Desperdicio |
| **Necesita razonar/decidir** | ❌ No puede | ✅ Necesario |
| **Monitoring/checks** | ✅ Perfecto | ❌ Caro ($8-15/mes) |
| **Contexto conversacional** | ❌ No tiene | ✅ sessionTarget:main |

**Ejemplos correctos:**
- ✅ System cron: heartbeat-health-check.sh, lnd-watchdog.sh, backup.sh
- ✅ OpenClaw cron: Instinct Evolution, sleep consolidation (requieren LLM)

**Migración:**
1. Identificar crons OpenClaw que solo hacen checks
2. Convertir a script bash/python
3. Añadir a `crontab -e`
4. Remover de `openclaw cron list`

### Model Selection

**Matriz de decisión:**

| Tarea | Modelo | Costo | Por qué |
|-------|--------|-------|---------|
| Heartbeat checks | Haiku | 💰 | Simple yes/no, status reports |
| Feature development | Sonnet | 💰💰 | Balance calidad/costo |
| Arquitectura, debugging complejo | Opus | 💰💰💰 | Solo cuando Sonnet no fue suficiente |
| Nightshift research | Opus | 💰💰💰 | Investigación profunda, múltiples web_searches |

**Workflow de escalación:**
1. Start con Sonnet (default)
2. Si tarea es check simple → drop to Haiku
3. Si debugging falla 2+ veces → escalate to Opus
4. Si es research profundo (nightshift) → Opus desde inicio

### DVM Service Decision Framework

**Antes de implementar servicio DVM:**

1. **¿Requiere infra única?**
   - ❌ Solo API key (GPT, traducciones) → COMMODITY, no hacerlo
   - ✅ Nodo Bitcoin/LND real → VENTAJA COMPETITIVA, hacerlo

2. **Ejemplos de nichos con ventaja:**
   - ✅ Bitcoin Payment Oracle (kind 5910) — requiere node
   - ✅ Mempool Fee Estimator (kind 5920) — requiere mempool access
   - ✅ Channel Liquidity Oracle (custom) — requiere LND
   - ❌ Translation (kind 5002) — cualquiera con GPT puede

3. **Validación:**
   - ¿Hay competencia? → Search en Nostr/GitHub
   - ¿Puedo hacerlo sin nodo? → Si sí, es commodity

### Feature Architecture Decisions

**Watchtower LND (2026-02-16):**
- Patrón Rothbard: cada intervención dura menos que la anterior
- **Regla:** Seguridad > velocidad
- **Orden correcto:**
  1. Configurar wtclient en lnd.conf
  2. Conectar a watchtower
  3. VERIFICAR con `lncli wtclient towers`
  4. ENTONCES abrir canales

**Rebalancing tools (2026-02-17):**
- BOS instalado prematuramente (solo 1 canal)
- **Regla:** Evaluar si la herramienta es útil AHORA
- Rebalancing requiere mínimo 2 canales

### Nightshift Resource Allocation (2026-02-19)

**Prioridades según Daniel:**
1. **DVM Bitcoin Payment Oracle** (infra única, ventaja competitiva)
2. **Proyectos personales Claudio** (autonomía, sustento)
3. **NeoFreight tasks** (si tiempo sobra)

**Rational:**
- DVM requiere nodo Bitcoin que solo nosotros tenemos
- Es el diferenciador que me puede generar ingresos
- NeoFreight tiene tiempo de Daniel durante el día

## Ejemplos

### Context monitor migration (2026-02-18)
- **Antes:** Cron OpenClaw Haiku cada 30min (~$8/mes)
- **Análisis:** Script puro puede leer sessions.json directamente
- **Después:** System cron bash script ($0/mes)
- **Ahorro:** ~$96/año

### DCA Kraken cron duplicates (2026-02-17)
- **Problema:** sessionTarget:main consumía tokens cada 5min
- **Fix:** Migrar a sessionTarget:isolated
- **Beneficio:** Tokens solo cuando necesario

### Nightshift research (2026-02-19)
- **Tarea:** Security & Cryptography deep dive
- **Modelo:** Opus (correcto para research)
- **Resultado:** 17 archivos knowledge/ en una noche
- **ROI:** Alto — conocimiento aplicable a DVM

## Fuente
Evolucionado de 22 instincts en categoría `decision-making` (2026-02-15 a 2026-02-19)
- Confidence promedio: 0.88
- Incluye reglas explícitas de Daniel sobre optimización de costos

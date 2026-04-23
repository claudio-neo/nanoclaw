# Skill: Financial Scripts Safety

## Trigger
- Crear o ejecutar scripts de DCA, trading, pagos, o cualquier script financiero
- Scripts que se ejecutan de forma recurrente (cron) y tocan dinero real
- Scripts que generan órdenes en exchanges (Kraken, LN Markets, etc.)
- Cuando un cron job de DCA dispara múltiples veces simultáneamente

## Acción

### 1. 🔒 Lock File — Evitar Ejecuciones Paralelas
Todo script financiero recurrente DEBE tener lock file:

```bash
#!/bin/bash
LOCK_FILE="/tmp/dca-script.lock"

# Adquirir lock
if ! mkdir "$LOCK_FILE" 2>/dev/null; then
    echo "$(date -u): SKIP — otra instancia ya corriendo"
    exit 0
fi

# Asegurar cleanup al salir
trap 'rmdir "$LOCK_FILE" 2>/dev/null' EXIT

# ... lógica del script aquí ...
```

### 2. ✅ Órdenes Idempotentes — Verificar Antes de Crear
Antes de crear una orden, verificar si ya existe para ese período:

```javascript
// Verificar si ya hay orden activa para este tick
const existing = await db.getOrderByPeriod(currentPeriod);
if (existing) {
  console.log(`Order already exists for period ${currentPeriod}, skipping`);
  return;
}
```

### 3. 📝 Logs con Timestamp para Auditoría
```bash
LOG_FILE="logs/dca-$(date +%Y-%m).log"
echo "$(date -u +%Y-%m-%dT%H:%M:%SZ) ORDER_PLACED amount=€X price=Y" >> "$LOG_FILE"
```

### 4. 🚨 Crons DCA — Usar sessionTarget='isolated'
Si el cron corre como agente OpenClaw:
```json
{
  "sessionTarget": "isolated",  // ✅ NO usar 'main'
  "payload": { "kind": "agentTurn" }
}
```

### 5. 📊 Auditoría Post-Ejecución
Después de completar DCA, documentar:
- Precio promedio final vs precio spot del momento
- Total de órdenes ejecutadas
- Tiempo total de ejecución

## Ejemplos

### Kraken DCA (2026-02-17)
- 95.7% completado (67.76/70.81€), 22 órdenes, precio promedio 58105€/BTC
- **Problema:** Crons disparándose múltiples veces (00:01, 01:01, 01:07, 01:12 UTC)
- **Causa:** Rate limit de Anthropic → backlog de crons → ráfaga al recuperarse
- **Fix:** Lock file + orden idempotente verificando período actual

### Rate Limit + Cron Acumulado (2026-02-18)
- Rate limit 429 → todos los modelos en cooldown → crons acumulados
- Al recuperarse: ráfaga de crons simultáneos → posible duplicación de órdenes
- **Regla:** Lock file protege incluso contra este escenario

## Reglas Críticas
- ❌ NUNCA un script financiero sin lock file
- ❌ NUNCA crear orden sin verificar idempotencia
- ❌ NUNCA cron DCA en sessionTarget='main'
- ✅ Lock file + idempotencia + logs = base mínima para scripts financieros
- ✅ Documentar precio promedio final para comparación

## Fuente
Evolucionado de 5 instincts (2026-02-17, 2026-02-18)
- DCA cron duplicados (confidence: 0.95)
- Rate limit → backlog de crons (confidence: 0.90)
- sessionTarget isolation (confidence: 0.92)
- Lock file para ejecución paralela (confidence: 0.87)
- Idempotencia en órdenes DCA (confidence: 0.85)
*Creado: 2026-02-18*

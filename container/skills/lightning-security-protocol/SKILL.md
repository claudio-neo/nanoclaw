# Skill: Lightning Security Protocol

## Trigger
Antes de **cualquier operación que involucre abrir canales Lightning públicos** o realizar cambios a la configuración de LND que afecten routing/fondos.

## Acción

### Pre-Channel Opening Checklist (ORDEN CRÍTICO)

**NUNCA abrir canales públicos sin verificar TODOS estos pasos en orden:**

1. **Circuit Breaker configurado** (protección contra routing attacks)
   ```bash
   lncli getcircuitbreaker
   # Verificar que existan políticas activas para routing attacks
   ```

2. **Watchtower activo** (protección contra breach mientras offline)
   ```bash
   lncli wtclient towers
   # Debe mostrar al menos 1 torre activa
   ```

3. **Backup strategy** (channel.backup auto-copy cada 6h)
   ```bash
   ls -lh /data/.lnd/data/chain/bitcoin/mainnet/channel.backup
   # Verificar timestamp reciente y cron de backup activo
   ```

### Consecuencias de Violación
- **Sin Circuit Breaker** → routing attacks → drenaje de fondos
- **Sin Watchtower** → peer publica estado antiguo → pérdida TOTAL de fondos del canal
- **Sin Backup** → pérdida de capacidad de recuperar canales tras fallo de disco

### Regla de Oro
**Si alguno de los 3 pasos falla → NO ABRIR CANALES. Corregir primero.**

## Ejemplos

### Caso Real 1: Pre-Channel Verification (2026-02-21)
**Context:** Daniel autorizó abrir canales tras fondear LND con 10,000 sats  
**Action:** Ejecuté checklist completo antes de proceder  
**Resultado:** Circuit Breaker ✓, Watchtower ✓, Backup ✓ → Safe to proceed  
**Lección:** El checklist NO es opcional. Es lo que evita pérdidas de fondos.

### Caso Real 2: Circuit Breaker Discovery (2026-02-20)
**Context:** Investigando protecciones de LND  
**Pattern:** Múltiples instintos señalaron "Circuit Breaker antes de canales"  
**Action:** Añadido como paso #1 en checklist (routing attacks = más común)  
**Lección:** El orden importa. Circuit Breaker primero porque los ataques de routing son más frecuentes que los breaches.

## Verificación

Comando para verificar estado completo:
```bash
echo "=== Lightning Security Status ===" && \
echo -n "Circuit Breaker: " && lncli getcircuitbreaker | grep -q "policies" && echo "✓" || echo "✗" && \
echo -n "Watchtower: " && lncli wtclient towers | grep -q "active" && echo "✓" || echo "✗" && \
echo -n "Backup: " && [ -f /data/.lnd/data/chain/bitcoin/mainnet/channel.backup ] && echo "✓" || echo "✗"
```

## Fuente
Evolucionado de **44 instincts** en categoría `security` (confidence promedio: 0.90)  
Fechas: 2026-02-20 → 2026-02-21  
Auto-generado: 2026-02-22 02:26 UTC

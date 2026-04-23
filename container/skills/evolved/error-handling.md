⚠️ **DEPRECATED** — Generado por regex extractor (basura). NO usar hasta reescritura manual. Ver: memory/instinct-system-audit.md

---

# Skill: error-handling

**Evolucionado de:** 388 instincts  
**Confidence promedio:** 0.88  
**Período:** 2026-02-23 → 2026-02-28  
**Última actualización:** 2026-02-28

## Patrones Detectados (Top 20)

- Chrome extension relay is running, but no tab is connected (42× variantes)
- This operation was aborted (AbortError) (35× variantes)
- en el servidor: rakeBreakdown, totalRevenue, netProfit en sats (15×)
- filtrar tweets donde who_can_reply sea restrictivo (14×)
- usar full path o definir PATH en crontab (8×)
- Volvo detection: strtoupper($a['brand']) en lkw_inspektion.php (8×)
- (quitar firma Chispa, instrucciones dadas) (6×)
- Expecting value: line 1 column 1 (JSON parse error) (4×)
- `/msg` ahora funciona como alias de `/reply` (4×)
- lnurl-server keys update → restart service (4×)
- Session recovery: Claudio + Vesper (SIGUSR1) + Chispa (4×)
- añadir rtracktor_token a Settings (4×)
- Invalid numeric literal at line 1, column 10 (3×)
- WebSocket unexpected-response, console logging
- Promise rejections con stack truncado

## Trigger

Aplicar este skill cuando se detecte alguno de los patrones anteriores.

## Acción


- Capturar error completo con contexto
- Documentar en memory/domains/learnings.md
- Crear procedimiento en procedures/ si es recurrente
- Usar grep/jq/head para extraer solo lo relevante


## Ejemplos Reales

- **Filtrar tweets donde who_can_reply sea restrictivo** (2026-02-27)
  → Twitter replies a veces fallan porque tweet tiene who_can_reply restringido. Filtrar tweets o solo responder a cuentas con interacción previa.

- **Session recovery: Claudio + Vesper (SIGUSR1) + Chispa** (2026-02-27)
  → Protocolo post-restart: verificar sessionId de los 3 agentes, enviar SIGUSR1 a Vesper si necesario, confirmar que Chispa responde.

- **lnurl-server keys update → restart service** (2026-02-27)
  → Después de actualizar `lnurl-server/keys/*.json`, SIEMPRE reiniciar el servicio: `sudo systemctl restart lnurl-server`

- **Usage reset: poner a ceros, NO borrar** (2026-02-27)
  → Al resetear usage en OpenClaw: `usage: {input:0, output:0, thinking:0}` — NO borrar la key, estructura debe persistir.

- **Bug /receive: msat→sats conversion** (2026-02-27)
  → Frontend bug: `/receive 1000` mostraba "1.000.000 sats". Causa: amount en msat pasado a toLocaleString() sin dividir por 1000. Fix: `(amount/1000).toLocaleString()`

- **Volvo detection: strtoupper en lkw_inspektion.php** (2026-02-27)
  → Bug RTR Base: VOLVO no detectado en líneas 81,92,136,137. Fix: `strtoupper($a['brand'])` para comparación case-insensitive.

## Fuente

Evolucionado automáticamente de 329 instincts (2026-02-23 - 2026-02-27)

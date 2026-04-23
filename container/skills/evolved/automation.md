⚠️ **DEPRECATED** — Generado por regex extractor (basura). NO usar hasta reescritura manual. Ver: memory/instinct-system-audit.md

---

# Skill: automation

**Evolucionado de:** 596 instincts  
**Confidence promedio:** 0.75  
**Período:** 2026-02-23 → 2026-02-28  
**Última actualización:** 2026-02-28

## Patrones Detectados (Top 12)

- Hook: es un /hooks/agent call desde algún cron → notificado a Junior (#370) (51×)
- Memory Consolidation (3h) job ejecutándose (35×)
- Twitter Tier 3 - Mentions job ejecutándose (26×)
- Instinct Evolution (6h) job ejecutándose (18×)
- check-manufacturer-replies job ejecutándose (16×)
- PATH=/usr/bin:/bin (no /usr/local, no user paths) (13×)
- Twitter Tier 1 - Original Post job ejecutándose (13×)
- Twitter Tier 2 - Engage job ejecutándose (12×)
- job Hook falla (python + tailscale not found) (11×)
- Clave: grep en /var/log/syslog para encontrar CMD exacto (11×)
- jobs con "command not found", fallos silenciosos (10×)
- jobs fallan por PATH limitado, dependencias faltantes, env differences (9×)

## Trigger

Aplicar este skill cuando se detecte alguno de los patrones anteriores.

## Acción


- Verificar jobs activos antes de lanzar nuevos
- Usar jitter o locks para evitar ejecuciones paralelas
- Consultar procedures/ antes de implementar
- Documentar en HEARTBEAT.md si es tarea recurrente


## Ejemplos Reales

- **240541cd-3c36-494a-976f-11ce7b4af0a5 Twitter Tier 3 - Mentions] Run the Twitter Tier 3 (monitor mentions): `cd /home/neo/.openclaw/workspace && node scripts/twitter/run-tier.js 3`. Report ONLY if ther**
  → Automation pattern: 240541cd-3c36-494a-976f-11ce7b4af0a5 Twitter Tier 3 - Mentions] Run the Twitter 

- **ea56161f-8bf6-48dc-a868-5039e99ffb85 nightshift] ## Identity**
  → Automation pattern: ea56161f-8bf6-48dc-a868-5039e99ffb85 nightshift] ## Identity

- **runs diariamente a las 02:00 UTC en sesi n aislada (Sonnet, 1h timeout).**
  → Automation pattern: runs diariamente a las 02:00 UTC en sesión aislada (Sonnet, 1h timeout).

- **and optimize liquidity management tasks such as batching on-chain movements or scheduling transactions based on fee conditions.\n<<<END_EXTERNAL_UNTRUSTED_CONTENT>>>",**
  → Automation pattern: and optimize liquidity management tasks—such as batching on-chain movements or s

- **and optimize liquidity management tasks such as batching on-chain movements or scheduling transactions based on fee conditions. The integration of its parser, compiler, and validator into CLN has tran**
  → Automation pattern: and optimize liquidity management tasks—such as batching on-chain movements or s

## Fuente

Evolucionado automáticamente de 492 instincts (2026-02-23 - 2026-02-26)

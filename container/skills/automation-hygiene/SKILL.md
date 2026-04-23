# Skill: Automation Hygiene

## Trigger
Cuando creas cron jobs, scripts automáticos, o procesos recurrentes.

## Acción
1. **Definir lifecycle:** ¿Este cron es permanente o temporal?
2. **Si temporal:** Documentar fecha de eliminación
3. **Cuando cumple propósito:** ELIMINAR inmediatamente
4. **Evitar acumulación:** Cron jobs que ya no sirven consumen tokens basura

## Reglas Críticas
- ❌ NO dejar cron jobs corriendo indefinidamente "por si acaso"
- ✅ Cron cumplió objetivo → DELETE
- ✅ Si dudo si eliminar → eliminar. Mejor recrear que acumular

## Ejemplos

### Caso 1: Instinct consolidation job (2026-02-13)
**Propósito:** Consolidar duplicados en instincts.jsonl
**Resultado:** Encontró duplicados → sistema funcionando correctamente
**Acción:** El job cumplió objetivo. NO necesita correr indefinidamente.

### Caso 2: Backup automático conversations/ (permanente)
**Propósito:** Guardar contexto cada 6h
**Lifecycle:** PERMANENTE — protección contra amnesia
**Mantener:** SÍ, es parte de infraestructura crítica

## Template Decision
```
¿Este cron es parte de infraestructura permanente?
- Health checks → SÍ
- Backups → SÍ
- One-time cleanup → NO (eliminar después)
- Experimental monitoring → NO (eliminar si no útil)
```

## Shell Scripts del SO vs Agentes AI para Monitoring

**Regla clara (2026-02-18):**

| Tarea | Usar |
|-------|------|
| Health checks, disk, memory, CPU | Shell script + crontab del SO |
| Watchdog de servicios (lnd, bitcoin) | Shell script + systemd/crontab |
| Backups, logs, nostr checks | Shell script + crontab del SO |
| Alertas que requieren razonamiento | Agente AI (solo si es necesario) |
| Decisiones complejas, trading | Agente AI |

**El ~80% del monitoring se puede hacer con shell puro → 0 tokens de Anthropic**

Verificar si hay crons OpenClaw innecesarios:
```bash
openclaw cron list  # ¿alguno es solo monitoring básico?
# Si es monitoring básico → mover a crontab del sistema
crontab -e  # añadir la versión shell
```

**Costo estimado de cron OpenClaw de monitoring innecesario:**
- Monitor cada 30min con Haiku = ~$8/mes solo por existir
- Mismo check con shell = $0/mes

**Fuente:** Decisión de Daniel 2026-02-18 — migrar agentes cron a bots puros del sistema.

## Fuente
Evolucionado de 5 instincts (2026-02-13, 2026-02-14, 2026-02-17, 2026-02-18)
- Confidence promedio: 0.87
- Categoría: automation
*Actualizado: 2026-02-18*

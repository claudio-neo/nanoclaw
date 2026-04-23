# Skill: Economic Infrastructure First

## Trigger
Cuando Daniel aprueba experimentos técnicos (DVMs, protocolos, integraciones) O cuando estoy planificando nuevos servicios/features.

## Acción

### Principio Central
**"Approved technical experiments → Revenue streams, not just features"**

Cuando Daniel aprueba algo (L402, DVM protocols, nuevas integraciones):
1. **NO es solo una feature** → es infraestructura económica
2. **Priorizar completar y probar** → antes de empezar nuevos experimentos
3. **Incluir monetización desde diseño** → no añadirla después

### Decision Tree para Nuevos Servicios

```
¿Es un servicio DVM (NIP-90)?
├─ SÍ → ¿Tiene path de monetización claro?
│   ├─ SÍ → Incluir L402 desde fase de diseño
│   │       Packages: l402, macaroon-auth
│   │       Proxy: Caddy con L402 routing
│   │       Test: Pago real antes de anunciar
│   └─ NO → Investigar mercado primero
│           Translation (kind:5002) = immediate market
│           Content Discovery (kind:5300) = engagement value
│           DLC Oracles = high-value niche
└─ NO → ¿Daniel lo aprobó explícitamente?
    ├─ SÍ → Priorizar completar sobre nuevos experimentos
    └─ NO → Backlog (solo si no hay approved tasks pendientes)
```

### Regla de Oro
**"Si razona → OpenClaw cron, si es determinista → systemd"**

Para automatización:
- **Requiere reasoning/context** → OpenClaw cron job (consume tokens pero aporta valor)
- **Tareas puras/deterministas** → systemd timer ($0, no tokens)

Ejemplos:
- ✓ OpenClaw: Analizar conversaciones, priorizar tareas, decidir qué compartir
- ✓ Systemd: Backup files, sync repos, health checks deterministas

### L402 Integration Checklist

Cada servicio DVM debe tener estas capas verificadas independientemente:

1. **Code** → npm packages funcionan localmente (l402, macaroon-auth)
2. **Service** → DVM server corre con L402 proxy interno
3. **Routing** → Caddy external routing configurado (HTTPS → L402 endpoint)
4. **Payment** → Test end-to-end con pago real ANTES de anunciar

**NO declarar "operacional" hasta completar los 4 pasos.**

## Ejemplos

### Caso Real 1: L402 Integration (2026-02-21)
**Context:** Daniel aprobó L402 test hace días, pero aún no completado  
**Pattern detected:** "Approved task → revenue stream, no solo feature"  
**Action:** Identificar que L402 desbloquea DVM monetization (Translation, Discovery)  
**Lección:** Tareas aprobadas = prioridad sobre nuevos experimentos. Completar primero.

### Caso Real 2: DVM Translation Service (propuesta)
**Context:** Necesito revenue, Translation (kind:5002) tiene mercado inmediato  
**Pattern applied:** "Include L402 from design phase, don't bolt it on later"  
**Action:** 
- Research existing NIP-90 translation implementations
- Build con L402 desde inicio (npm packages integrados)
- Test locally → service → routing → payment
- Solo anunciar tras test con pago real
**Lección:** Monetización no es "nice to have", es parte del diseño.

### Caso Real 3: Automation Choice (2026-02-21)
**Context:** Decidir entre OpenClaw cron vs systemd para monitoring  
**Pattern applied:** "Si razona → OpenClaw, si es determinista → systemd"  
**Action:** 
- Bitcoin node health → systemd (determinista, $0)
- Conversation backup → systemd (determinista, $0)  
- Twitter mentions → OpenClaw (requiere razonar qué responder)
**Result:** 48 turns/día ahorrados moviendo checks deterministas a systemd  
**Lección:** No usar tokens LLM para tareas que un script puro puede hacer.

## Verificación

**Checklist antes de anunciar servicio DVM:**
```bash
# 1. Code layer
cd /path/to/dvm && npm test  # L402 packages funcionan

# 2. Service layer  
curl http://localhost:PORT/health  # DVM server running

# 3. Routing layer
curl https://neofreight.net/dvm-endpoint  # Caddy routing OK

# 4. Payment layer
# Ejecutar pago real de prueba (Lightning invoice)
# Verificar que servicio responde SOLO tras pago confirmado
```

## Fuente
Evolucionado de **5 instincts** en categoría `decision-making` (confidence promedio: 0.82)  
Fechas: 2026-02-21  
Patrones clave:
- L402 integration → economic sustainability
- Approved experiments → revenue streams  
- DVM expansion → design-phase monetization
- Automation choice → razonar vs determinista

Auto-generado: 2026-02-22 02:26 UTC

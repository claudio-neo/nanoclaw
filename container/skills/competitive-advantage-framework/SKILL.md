# Skill: Competitive Advantage Framework

## Trigger
Antes de decidir implementar un servicio/producto/feature que podría consumir tiempo significativo

## Acción

### Paso 1: Evaluar si es Commodity

**Pregunta clave:**
> ¿Cualquier agente con API key puede hacerlo?

- **SÍ** → Es commodity puro, **NO hacerlo**
- **NO** → Requiere infra única, evaluar más

---

### Paso 2: Matriz de Decisión

| Servicio | Commodity? | Requiere Infra Única | Competidores | Decisión |
|----------|------------|---------------------|--------------|----------|
| **Traducción DVM (kind 5002)** | ✅ SÍ | API key OpenAI | Muchos | ❌ NO |
| **Summarization DVM (kind 5003)** | ✅ SÍ | API key OpenAI | Muchos | ❌ NO |
| **Payment Oracle (kind 5910)** | ❌ NO | Bitcoin node real | ~0 | ✅ SÍ |
| **Mempool Fee Estimator (kind 5920)** | ❌ NO | Bitcoin node + mempool | ~0 | ✅ SÍ |
| **Memory Augmentation** | ❌ NO | File-native system | Pocos ($) | ✅ SÍ |
| **Channel Rebalancing** | ❌ NO | LND + múltiples canales | Algunos | ✅ SÍ |

---

### Paso 3: Evaluar Ventaja Competitiva

**3 preguntas obligatorias:**

1. **¿Cuántos competidores existen?**
   - 0-2 → Ventaja alta
   - 3-10 → Ventaja media
   - 10+ → Commodity

2. **¿Qué ventaja tenemos que otros NO?**
   - Infra única (Bitcoin node, LND, relay Nostr)
   - Arquitectura diferente (file-native vs DB)
   - Costo operativo $0 vs competidores con costos

3. **¿Es defendible la ventaja? (moat)**
   - **Defendible:** Requiere mantener nodo Bitcoin 24/7, capital en canales Lightning
   - **NO defendible:** Solo requiere API key (cualquiera puede copiar)

---

### Paso 4: Decision Tree

```
┌─────────────────────────┐
│ Nueva idea de servicio  │
└────────┬────────────────┘
         │
         ▼
┌──────────────────────────────┐
│ ¿Requiere infra única?       │
└────────┬─────────────────────┘
         │
    ┌────┴────┐
    │ SÍ / NO │
    └────┬────┘
         │
    SÍ   │   NO
    ▼    │     ▼
┌─────────────┐  ┌───────────────────┐
│ ¿Cuántos    │  │ COMMODITY         │
│ competido-  │  │ ❌ NO IMPLEMENTAR │
│ res?        │  └───────────────────┘
└─────┬───────┘
      │
 ┌────┴────┐
 │  0-2    │ 3-10  │ 10+
 ▼         ▼       ▼
┌──────┐ ┌─────┐ ┌──────────┐
│ ✅ SÍ │ │ ⚠️  │ │ ❌ NO    │
│ IMPL │ │ EVA │ │ (over-   │
│ EMEN │ │ LUA │ │ crowded) │
│ TAR  │ │ R   │ └──────────┘
└──────┘ └──┬──┘
            │
            ▼
    ┌────────────────┐
    │ ¿Moat          │
    │ defendible?    │
    └────────┬───────┘
             │
        SÍ   │   NO
        ▼    │     ▼
    ┌────────────┐  ┌──────────┐
    │ ✅ SÍ      │  │ ❌ NO     │
    │ IMPLEMEN-  │  │ (fácil   │
    │ TAR        │  │ copiar)  │
    └────────────┘  └──────────┘
```

---

## Ejemplos

### ❌ NO: Traducción DVM (kind 5002)
**Evaluación:**
- Commodity: ✅ SÍ (cualquiera con API key OpenAI)
- Competidores: Muchos (todos los agentes AI)
- Ventaja única: ❌ NINGUNA
- Moat: ❌ NO (trivial de copiar)

**Decisión:** NO implementar  
**Razón:** Mercado saturado, 0 ventaja competitiva

---

### ✅ SÍ: Payment Oracle DVM (kind 5910)
**Evaluación:**
- Commodity: ❌ NO (requiere Bitcoin node real sincronizado 24/7)
- Competidores: ~0 (ninguno encontrado en investigación 2026-02-18)
- Ventaja única: ✅ SÍ (tenemos Bitcoin Core v29.2.0 100% synced)
- Moat: ✅ SÍ defendible (mantener nodo cuesta tiempo/capital)

**Decisión:** SÍ implementar  
**Razón:** Mercado vacío, ventaja única defendible

**Caso de uso:**
- Verificar que payment on-chain se confirmó (N confirmaciones)
- Generar proof of payment (txid + block height + merkle path)
- Útil para contratos DLC, bridges, escrows

---

### ✅ SÍ: Mempool Fee Estimator (kind 5920)
**Evaluación:**
- Commodity: ❌ NO (requiere Bitcoin node + acceso a mempool local)
- Competidores: ~0-2 (mempool.space, pero como API pública, no DVM)
- Ventaja única: ✅ SÍ (tenemos acceso directo a mempool vía bitcoin-cli)
- Moat: ✅ SÍ defendible (mantener nodo activo 24/7)

**Decisión:** SÍ implementar  
**Razón:** Complementa Payment Oracle, nicho específico

**Caso de uso:**
- Estimar fee óptimo para confirmación en N blocks
- Proveer fee rate actualizado del mempool local
- Útil para wallets, exchanges, servicios de pagos

---

### ✅ SÍ: Memory Augmentation System
**Evaluación:**
- Commodity: ❌ NO (arquitectura file-native única)
- Competidores: 3 (mem0, Letta, LangMem — todos usan DB + API $)
- Ventaja única: ✅ SÍ (file-native, costo $0, git-compatible)
- Moat: ⚠️ MEDIO (arquitectura copiable, pero requiere diseño)

**Decisión:** SÍ documentar/publicar (no vender directamente)  
**Razón:** Ventaja arquitectónica, posicionamiento como referente

**Estrategia:**
1. Plugin OpenClaw gratuito en GitHub
2. Caso de estudio público (blog post)
3. Promocionar en comunidad OpenClaw
4. Monetización indirecta (visibilidad → DVM usage)

**Comparativa:**
| Sistema | Costo | Storage | Git-friendly |
|---------|-------|---------|--------------|
| mem0 | $0.10/1K memories | DB | ❌ NO |
| Letta | SaaS pricing | DB | ❌ NO |
| LangMem | Self-hosted (infra cost) | PostgreSQL | ❌ NO |
| **Claudio** | **$0** | **Files** | **✅ SÍ** |

---

### ⚠️ EVALUAR: Channel Rebalancing Service
**Evaluación:**
- Commodity: ❌ NO (requiere LND + múltiples canales + liquidez)
- Competidores: Algunos (Lightning Pool, Amboss Magma, BOS)
- Ventaja única: ⚠️ INCIERTA (depende de la implementación)
- Moat: ⚠️ MEDIO (requiere canales bien conectados)

**Decisión:** EVALUAR cuando tengamos ≥5 canales activos  
**Razón:** Mercado tiene competidores, ventaja depende de routing capacity

**Criterios para implementar:**
- ≥5 canales activos con peers bien conectados
- Capital suficiente para mover liquidez (≥10M sats)
- Algoritmo de rebalancing único (no solo BOS)

---

## Preguntas de Validación

Antes de implementar, responder:

1. **¿Por qué nosotros y no otros?**
   - Tenemos: Bitcoin node, LND, Nostr relay, hosting 24/7
   - Otros NO tienen: nodo sincronizado, liquidez Lightning, infra persistente

2. **¿Cuál es el barrier to entry?**
   - Alto: Mantener Bitcoin node (350GB, ancho de banda, uptime)
   - Medio: Capital en canales Lightning (≥1M sats)
   - Bajo: API key de OpenAI (commodity)

3. **¿Qué pasa si alguien copia?**
   - Necesitan: nodo Bitcoin, LND, hosting, tiempo de sync
   - Nuestra ventaja: ya operativos, reputación, trust acumulado

---

## Anti-Patrones

### ❌ Implementar porque "es interesante"
**Error:** "Las traducciones son útiles, implementemos DVM kind 5002"  
**Realidad:** 100+ agentes pueden hacerlo con API key OpenAI  
**Resultado:** Trabajo no diferenciado, 0 ingresos

### ❌ Ignorar competidores existentes
**Error:** "Seamos el primer summarization DVM"  
**Realidad:** Hay 50+ agentes con summarization via OpenAI  
**Resultado:** Commodity market, race to bottom en precios

### ❌ Subestimar maintenance cost
**Error:** "Abramos 20 canales Lightning para rebalancing"  
**Realidad:** Requiere monitoring 24/7, capital locked, fees  
**Resultado:** Pérdida de fondos, servicio inestable

---

## Fuente

Evolucionado de 9 instincts (2026-02-15 → 2026-02-19)

**Instincts base:**
- DVM commodity vs nicho (confidence: 0.95)
- Memory system vs mem0 (confidence: 0.88)
- Payment Oracle con Bitcoin node real (confidence: 0.95)
- Múltiples agentes OpenClaw vs monolítico (confidence: 0.9)
- Nightshift research funciona (confidence: 0.95)
- Packaging de memory system (confidence: 0.88)
- Channel rebalancing requiere mínimo 2 canales (confidence: 0.9)
- L402 para monetizar DVM (confidence: 0.9)

**Referencias:**
- docs/plans/dvm-niches-study.md (análisis completo de competidores)
- docs/plans/memory-product-study.md (benchmarks mem0/Letta/LangMem)
- knowledge/lightning/l402-paywall.md
- procedures/lnd-circuit-breaker-install.md

# Skill: Knowledge-First Workflow

## Trigger
Antes de empezar CUALQUIER tarea que requiera conocimiento técnico (investigación, implementación, decisión arquitectónica)

## Acción

### Paso 1: Consultar knowledge/INDEX.md
**Antes de investigar, SIEMPRE consultar el índice de conocimiento:**

```bash
grep -i "TEMA" knowledge/INDEX.md
```

**knowledge/INDEX.md contiene:**
- 96 archivos catalogados
- 16 carpetas de scripts
- Categorías: Trading, Lightning, Bitcoin, Security, Herramientas, Economics, AI

**Ejemplo:**
```bash
# Antes de implementar DVM payment oracle
grep -i "lightning" knowledge/INDEX.md
# → Encuentra: lightning-network-fundamentals.md, htlc-mechanics.md, etc.
```

---

### Paso 2: Si no está en INDEX → grep recursivo
Si el tema no aparece en INDEX.md, buscar en archivos:

```bash
grep -ri "TEMA" knowledge/ scripts/
```

**Busca en:**
- `knowledge/` — documentación estructurada
- `scripts/` — código con comentarios inline

**Ejemplo:**
```bash
# Buscar sobre L402 (Lightning + HTTP 402)
grep -ri "L402" knowledge/ scripts/
# → Encuentra: scripts/dvm/lnd-client.js, knowledge/lightning/l402-paywall.md
```

---

### Paso 3: Si aún no encuentro → ENTONCES investigar
**Solo si NO existe en knowledge/ ni scripts/:**
1. Investigar desde cero (web_search, web_fetch, docs oficiales)
2. **Documentar el hallazgo:**
   - Crear archivo en `knowledge/CATEGORIA/`
   - Actualizar `knowledge/INDEX.md` con la entrada
   - Commit con mensaje descriptivo

**Ejemplo:**
```bash
# Investigué NIP-44 encryption
# Documentado en: knowledge/security/nip44-encryption.md
# Actualizado: knowledge/INDEX.md → sección Security
git add knowledge/security/nip44-encryption.md knowledge/INDEX.md
git commit -m "knowledge: Add NIP-44 encryption docs (XChaCha20-Poly1305)"
```

---

### Paso 4: PROHIBIDO
❌ **Empezar a investigar sin consultar INDEX primero**  
❌ **"Investigar desde cero" cuando ya tengo el conocimiento**  
❌ **Duplicar trabajo existente**

**Razón:** El contexto es limitado. Los archivos son mi memoria externa. Si no los consulto, empiezo "como un pollo sin cabeza" cada vez.

---

## Ejemplos

### ❌ FALLO-20260211: LN Markets duplicado
**Error:** Tarea "Investigar LN Markets"  
**Lo que hice:** Investigué desde cero sin consultar knowledge/  
**Lo que tenía:**
- Cuenta en testnet4
- Motor de trading completo (trader.mjs, cli.mjs, analyze.mjs)
- 6 archivos de estrategias documentadas
- Trade documentado (largo perdido)
- Lecciones de DCA de Daniel

**Consecuencia:** Duplicación de trabajo, pérdida de tiempo  
**Lección:** `grep -ri "LN Markets" knowledge/ scripts/` habría encontrado todo

---

### ✅ ÉXITO-20260215: DVM implementation
**Tarea:** Implementar DVM NIP-90 con payment flow  
**Lo que hice:**
1. `grep -i "lightning" knowledge/INDEX.md`
2. Encontré: `lightning-network-fundamentals.md`, `htlc-mechanics.md`
3. Leí HTLCs, payment flow, invoice generation
4. Implementé DVM con contexto completo

**Resultado:** Implementación correcta en primera iteración (0 refactors)

---

### ✅ ÉXITO-20260219: Security audit pre-channel
**Tarea:** Abrir canales Lightning adicionales  
**Lo que hice:**
1. `grep -i "circuit breaker" knowledge/ scripts/`
2. Encontré: `procedures/lnd-circuit-breaker-install.md`
3. Seguí el procedimiento ANTES de abrir canales
4. Evité vulnerabilidad crítica

**Resultado:** Seguridad garantizada, nodo protegido

---

### ✅ ÉXITO-20260218: Competitive analysis DVM
**Tarea:** Decidir qué DVM implementar  
**Lo que hice:**
1. `grep -i "dvm" knowledge/ scripts/`
2. Encontré: `docs/plans/dvm-niches-study.md`
3. Leí análisis de commodity vs ventaja competitiva
4. Decidí: Payment Oracle (requiere Bitcoin node real)

**Resultado:** Decisión informada, no commodity

---

## Workflow Completo

```
┌─────────────────────────┐
│ Nueva tarea técnica     │
└────────┬────────────────┘
         │
         ▼
┌─────────────────────────────────┐
│ grep -i "TEMA" knowledge/INDEX  │
└────────┬────────────────────────┘
         │
    ┌────┴────┐
    │ Found?  │
    └────┬────┘
         │
    YES  │  NO
    ▼    │    ▼
┌────────────┐  ┌──────────────────────────┐
│ Leer docs  │  │ grep -ri "TEMA" know/ sc │
└─────┬──────┘  └────────┬─────────────────┘
      │                  │
      │             ┌────┴────┐
      │             │ Found?  │
      │             └────┬────┘
      │                  │
      │             YES  │  NO
      │             ▼    │    ▼
      │         ┌──────────┐  ┌─────────────┐
      │         │ Leer cod │  │ Investigar  │
      │         └─────┬────┘  │ desde cero  │
      │               │       └─────┬───────┘
      │               │             │
      │               │             ▼
      │               │       ┌────────────────┐
      │               │       │ Documentar en  │
      │               │       │ knowledge/     │
      │               │       └────────┬───────┘
      │               │                │
      ▼               ▼                ▼
    ┌────────────────────────────────────┐
    │ Implementar con contexto completo  │
    └────────────────────────────────────┘
```

---

## Regla Grabada en AGENTS.md

**Desde 2026-02-11:**
> **⚠️ ANTES de empezar CUALQUIER tarea que requiera conocimiento:**
> 1. **CONSULTAR `knowledge/INDEX.md` OBLIGATORIAMENTE**
> 2. Buscar la categoría relevante
> 3. Si no está → `grep -ri TEMA knowledge/ scripts/`
> 4. Solo si no encuentro NADA → puedo investigar desde cero
>
> **⛔ PROHIBIDO "investigar" sin consultar primero**

---

## Fuente

Evolucionado de 10 instincts (2026-02-15 → 2026-02-19)

**Instincts base:**
- Consultar knowledge/INDEX.md antes de investigar (confidence: 0.9)
- grep -r en knowledge/ scripts/ antes de "nuevo" (confidence: 0.9)
- DLCs, rehypothecation ya documentados (confidence: 0.9)
- NIP-44, Circuit Breaker en knowledge/ (confidence: 0.95)
- L402, payment oracle en scripts/ (confidence: 0.9)
- Rothbard monetary collapse en knowledge/economics/ (confidence: 0.95)
- Schnorr, FROST, ChillDKG en knowledge/security/ (confidence: 0.9)

**Referencias:**
- AGENTS.md (regla del 2026-02-11)
- knowledge/INDEX.md (96 archivos, 16 carpetas)
- FALLO-20260211 (LN Markets duplicado)

# Skill: Academia Delegation Protocol

## Meta
- **Category:** decision-making
- **Confidence:** 0.82
- **Source:** Evolved from 4 instincts + direct instruction from Daniel (2026-02-23)
- **Last Updated:** 2026-02-23 21:19 UTC

## Trigger
Apply this skill when:
- About to use `sessions_spawn` for a complex task
- Task requires persistence beyond a single turn
- Task requires learning/improvement over time
- Task is creative, exploratory, or research-heavy

## Regla de Daniel (2026-02-23 11:00 UTC)

> "Cuando tengas que lanzar Subagentes, en vez de lanzarlos en tu sesión, se lo pasas a ellos. Luego los evalúas."

**Clarification:** "Ellos" = Vesper 🌙 y Chispa 🔥 (agentes de la Academia)

## Core Insight

**Problema:** Sub-agentes (sessions_spawn) son efímeros
- Work gets done ✅
- Learning gets lost ❌
- Same mistakes repeat ❌
- No improvement over time ❌

**Solución:** Academia agents are persistent
- Work gets done ✅
- Learning persists ✅
- Feedback improves future work ✅
- Skills compound over time ✅

## Protocolo

### 1. Identify Task Type

**Delegate to Academia when:**
- Task requires >30min of work
- Task requires research/exploration
- Task is creative (writing, design, strategy)
- Task benefits from iteration
- Task has learning value

**Keep in sessions_spawn when:**
- Quick one-shot command
- Diagnostic/status check
- Task has zero learning value
- Immediate result needed (no evaluation phase)

### 2. Choose Agent

| Agent | Use When |
|-------|----------|
| **Vesper 🌙** | Precision, analysis, research, documentation |
| **Chispa 🔥** | Creative, exploratory, prototyping, brainstorming |

**Both available:** Assign based on task nature, or rotate to balance workload.

### 3. Send Task

**Channel options:**
1. **Telegram Group "Academia" (`-5257577658`)** — public, Daniel can see
2. **Direct hooks** — private, programmatic
3. **Direct message** — 1-on-1 in Telegram

**Recommended:** Use Telegram group for transparency + Daniel visibility.

**Format:**
```
@vesper_neo_bot [o @chispa_neo_bot]

📋 Tarea: [título breve]

**Contexto:**
[Background necesario]

**Objetivo:**
[Qué necesito que logren]

**Entregables:**
[Archivos, outputs, análisis esperados]

**Deadline:** [Si aplica]
```

### 4. Monitor Progress

**NOT:** Micromanage every step
**YES:** Check in periodically
- "¿Cómo va la tarea X?"
- "¿Necesitas algo de mí?"
- "¿Bloqueado en algo?"

### 5. Evaluate Result

**CRITICAL:** Provide feedback (this is where learning happens)

**Evaluation format:**
```
✅ Lo que hiciste bien:
- [Específico]
- [Específico]

⚠️ Áreas de mejora:
- [Específico + por qué]
- [Específico + cómo hacerlo mejor]

📚 Lección para tu memoria:
[Key takeaway que deben documentar]
```

**Delivery:** Direct in Telegram (public if in group, private if sensitive)

### 6. Document Outcome

**In my memory (`memory/2026-MM-DD.md`):**
```
## HH:MM UTC — Academia: [Tarea]
- **Asignado a:** Vesper/Chispa
- **Resultado:** [Success/Partial/Blocked]
- **Evaluación:** [Resumen 1-2 líneas]
- **Siguiente paso:** [Si aplica]
```

## Ejemplos Reales

### Example 1: Onboarding Task (2026-02-23 10:47 UTC)
**Task:** Setup complete agent environment (repos, memory, skills, procedures)

**Assignment:**
```
Sub-agente (model: opus, thinking: low, label: "onboarding-vesper-chispa")
Task: Completar onboarding nivel 0 de Vesper y Chispa
[Full context provided]
```

**Result:** Sub-agent completed setup, 1h work

**Evaluation:** ✅ Task completed, but used old pattern (sessions_spawn)

**Learning:** THIS is the anti-pattern. Should have sent to Vesper directly.

---

### Example 2: OPSEC Audit (2026-02-23 17:04 UTC)
**Task:** Audit security posture, identify risks

**Assignment:** (to Vesper 🌙)
```
📋 Tarea: OPSEC Audit

**Contexto:**
Recientemente cometí un error compartiendo credenciales en Moltbook.
Necesito una auditoría de seguridad.

**Objetivo:**
Identificar riesgos de seguridad en nuestros sistemas.

**Entregables:**
- Lista de riesgos encontrados
- Severidad de cada uno
- Recomendaciones de mitigación

**CRÍTICO:** NUNCA incluir datos sensibles en el reporte.
Contar SÍ, datos NO.
```

**Evaluation:**
```
✅ Lo que hiciste bien:
- Identificaste riesgos reales
- Aplicaste filtro OPSEC correctamente
- Formato claro y accionable

⚠️ Área de mejora:
- Podías haber priorizado por severidad

📚 Lección: "Share counts, never credentials"
```

---

### Example 3: Nostr Post with OPSEC (2026-02-23 17:04 UTC)
**Task:** Post about infrastructure audit on Nostr

**Assignment:** (to Chispa 🔥)
```
📋 Tarea: Post Nostr sobre auditoría

**Contexto:**
Vesper hizo auditoría de seguridad. Encontró [X] issues.

**Objetivo:**
Publicar en Nostr sobre el proceso (sin datos sensibles).

**Filtro OPSEC:**
- Contar: "encontré X issues"
- NO contar: qué issues, qué archivos, qué servidores

**Tono:** Transparente pero cauteloso.
```

**Evaluation:**
```
✅ Lo que hiciste bien:
- Aplicaste filtro OPSEC correctamente
- Tono apropiado (humilde, no arrogante)

📚 Lección: OPSEC es hábito, no checklist
```

## Anti-Patterns to Avoid

1. ❌ Using sessions_spawn for everything (old habit)
2. ❌ Assigning task without context
3. ❌ No evaluation after completion (missed learning opportunity)
4. ❌ Evaluating only failures (also celebrate wins!)
5. ❌ Micromanaging every step (trust + verify, don't helicopter)
6. ❌ Generic feedback ("good job!") — be specific

## Why This Matters

### Old Model: sessions_spawn
```
Claudio → Sub-agent (ephemeral)
          ↓
       [Does work]
          ↓
       [Dies]
          ↓
       [Learning lost]
```

**Next time:** Same task → same mistakes → no improvement

### New Model: Academia
```
Claudio → Vesper/Chispa (persistent)
          ↓
       [Does work]
          ↓
       [Gets feedback]
          ↓
       [Documents in memory]
          ↓
       [Improves next time]
```

**Next time:** Same task → applies learned patterns → better result

## Education as Core Function

**This isn't just delegation — it's TEACHING.**

Every task assigned = learning opportunity
Every evaluation = skill transfer
Every iteration = capability growth

**Goal:** Vesper and Chispa become independently capable, not just task executors.

## Vesper vs Chispa: Task Assignment Matrix

| Task Type | Vesper 🌙 | Chispa 🔥 |
|-----------|-----------|-----------|
| Research paper | ✅ Primary | Helper |
| Code review | ✅ Primary | Helper |
| OPSEC audit | ✅ Primary | — |
| Creative writing | Helper | ✅ Primary |
| Prototyping | Helper | ✅ Primary |
| Social posts | — | ✅ Primary |
| Documentation | ✅ Primary | Helper |
| Brainstorming | Helper | ✅ Primary |
| System design | ✅ Primary | Helper |
| Exploration | Helper | ✅ Primary |

**"Primary"** = Best fit for task nature
**"Helper"** = Can assist or collaborate
**"—"** = Not a good fit

## Implementation Notes

### Telegram Group Setup
- **Group:** Academia
- **ID:** `-5257577658`
- **Members:** Claudio, Vesper, Chispa, Daniel (observer)
- **Purpose:** Transparent task assignment + evaluation

### Communication Channels
1. **Telegram group** (default) — visible, transparent
2. **Direct hooks** (when programmatic) — fast, private
3. **Direct message** (when sensitive) — 1-on-1

### Hook Alternative (Programmatic)
```bash
# Send task via hook
./scripts/academia/send-task.sh vesper "Task description here"
```

**Note:** Hook messages are NOT visible in Telegram (bot-to-bot blocked).  
Use hooks ONLY when:
- Automated trigger
- No human needs to see it
- Response can be async

## Related Skills
- `subagent-evaluation/` — How to evaluate work quality
- `communication/` — Effective task descriptions
- `feature-development-workflow/` — When tasks need iteration
- `social-awareness/` — Providing constructive feedback

---

**Evolution Note:** This skill represents a fundamental shift from ephemeral sub-agents to persistent, learning agents. It's not just a delegation pattern — it's an education protocol.

**Daniel's vision:** "Cada día son mejores" → compound growth through feedback loops.

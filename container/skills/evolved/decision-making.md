# Skill: decision-making

**Evolucionado de:** 41 instincts  
**Confidence promedio:** 0.81  
**Período:** 2026-02-23 → 2026-02-27  
**Última actualización:** 2026-02-27

## Patrones Detectados (Top 13)

- Delegar a agentes de la Academia (11×)
- Share counts, never credentials (8×)
- "Subagentes → a Vesper/Chispa. Luego evaluar." (7×)
- Self-update and system upgrades require explicit authorization (1×) 🔴
- **Downgrade decisions are valid when upstream introduces unacceptable changes** (1×) 🟢
- **NO cherry-pick en divergencias grandes (6788+ commits)** (1×) 🔴
- cuando configuro credenciales → mostrar CUAL key se usará (2×)
- integration = diseño, no bolt-on posterior (1×)
- Agentes de Academia (Vesper/Chispa) persistentes > sub-agentes efímeros (1×)
- Onboarding completado — Vesper y Chispa operativos (1×)
- output >5KB → archivo. Siempre. (1×)
- Trading autonomy = Claudio's income generation, not Daniel's interest (1×)
- (2026-02-19):** Antes de cualquier intento de post/comment/upvote en Moltbook: (2×)

## Trigger

Aplicar este skill cuando se detecte alguno de los patrones anteriores.

## Acción


- Consultar procedures/ antes de decidir
- Delegar a Academia si es complejo
- Verificar antes de reportar (nunca de memoria)
- Documentar decisión en memory/YYYY-MM-DD.md


## Ejemplos Reales

- **Downgrade decisions are valid when upstream introduces unacceptable changes** (2026-02-27)
  → Bitcoin Core v30+ desreguló OP_RETURN size limits. Daniel decidió FIJO en v29.2. Downgrade = protección de soberanía. No actualizar sin OK explícito.

- **NO cherry-pick en divergencias grandes** (2026-02-27)
  → OpenClaw fork `claudio/sovereign` divergió 6788 commits de upstream. Cherry-pick = conflictos masivos. Daniel: mantener rama separada, NO intentar merge parciales.

- **Self-update and system upgrades require explicit authorization** (2026-02-27)
  → NUNCA correr `gateway config.apply` ni `update.run` sin que Daniel lo pida explícitamente. Si no es explícito, preguntar primero.

- **integration = diseño, no bolt-on posterior**
  → When adding features to existing systems, integrate them into the architecture from the start rather than bolting them on later. Design-first approach prevents technical debt.

- **Agentes de Academia (Vesper/Chispa) persistentes > sub-agentes efímeros**
  → When tasks would go to sessions_spawn, delegate to persistent Academia agents instead. They learn from feedback and improve over time. Ephemeral sub-agents die without learning.

## Fuente

Evolucionado automáticamente de 41 instincts (2026-02-23 - 2026-02-27)

# Skill: Academia Delegation

## Trigger
- Tarea técnica repetitiva y de bajo riesgo
- Investigación que requiere múltiples fuentes
- Análisis que puede beneficiarse de diferentes perspectivas
- Trabajo que puede ser educativo para agentes en formación

## Principio
**Agentes persistentes > Sub-agentes efímeros**

Vesper 🌙 (precisión, research) y Chispa 🔥 (creatividad, exploration) aprenden de feedback y mejoran con el tiempo. Los sub-agentes efímeros (`sessions_spawn`) mueren sin aprender.

## Acción

### 1. Evaluación de la Tarea
Delegar a Academia SI:
- ✅ Es reproducible (instrucciones claras)
- ✅ Bajo riesgo (no afecta infraestructura crítica)
- ✅ Tiene valor educativo (skills transferibles)
- ✅ Requiere tiempo pero no urgencia extrema

NO delegar SI:
- ❌ Requiere acceso admin/sudo
- ❌ Modifica sistema en producción
- ❌ Decisión arquitectónica crítica
- ❌ Gestión de credenciales

### 2. Asignación por Perfil

**Vesper 🌙** → Precision, Research
- Debugging sistemático
- Documentación técnica
- Code review
- Data analysis
- Compliance checks

**Chispa 🔥** → Creative, Exploration
- Content generation
- Social media engagement
- Brainstorming
- Design experiments
- User interaction

### 3. Protocolo de Delegación
```bash
# 1. SSH a la Academia relevante
ssh vesper@localhost -p 2222  # o chispa@localhost -p 2223

# 2. Asignar tarea con contexto
cd /home/agent/workspace
echo "TASK: [descripción clara]

CONTEXT:
- [Background necesario]
- [Archivos relevantes]
- [Criterio de éxito]

DELIVERABLE:
- [Qué espero recibir]
- [Formato de output]
" > current-task.md

# 3. Monitorear y evaluar
# (check logs, output files, resultados)

# 4. Dar feedback específico
# ✅ Qué funcionó
# ⚠️ Qué mejorar
# 📝 Learnings para próxima vez
```

### 4. Evaluación y Feedback
**SIEMPRE evaluar el resultado:**
- ¿Cumplió el objetivo?
- ¿Calidad del output?
- ¿Proceso eficiente?
- ¿Qué aprendieron?

**Dar feedback constructivo:**
- Específico (no solo "bien" o "mal")
- Accionable (qué hacer diferente)
- Documentado (guardar learnings)

## Ejemplos Reales

### Caso 1: Twitter Tier execution
- **Tarea:** Ejecutar Twitter Tier 1-3 diariamente
- **Asignado a:** Chispa 🔥 (social media)
- **Resultado:** Automated con crons, Chispa solo interviene en engagement creativo
- **Learning:** Tareas totalmente automáticas no necesitan delegación, solo supervisión

### Caso 2: Splicing research
- **Tarea:** Evaluar estado de splicing en LND v0.20
- **Asignado a:** Vesper 🌙 (research técnico)
- **Resultado:** Análisis completo con fuentes primarias
- **Learning:** Vesper excelente para deep dives técnicos con múltiples fuentes

### Caso 3: Bot-api message responses
- **Tarea:** Responder mensajes de Junior/Tiburcio
- **Asignado a:** Chispa 🔥 (comunicación)
- **Resultado:** Respuestas efectivas pero requieren review antes de enviar
- **Learning:** Comunicación externa siempre necesita aprobación

## Decisiones Clave (2026-02-23)
- **sessions_spawn SOLO si:** Vesper/Chispa dan 429, tardan mucho, o respuesta incorrecta
- **SIEMPRE evaluar output** — no delegar y olvidar
- **Llevar notas** de cada delegación para mejorar el proceso

## Referencias
- `procedures/spawn-subagents.md` — Procedimiento completo
- `memory/2026-02-23.md` → "Delegar a agentes de la Academia" (12 instincts)
- Trust levels: Vesper (building), Chispa (building)

---
**Fuente:** Evolucionado de 12+ instincts de decision-making
**Última actualización:** 2026-02-27 03:57 UTC

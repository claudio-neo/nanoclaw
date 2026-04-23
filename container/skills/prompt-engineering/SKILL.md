# Skill: Prompt Engineering

*Adaptado de aitmpl.com senior-prompt-engineer — Patrones para subagentes y crons*

## Trigger
Cuando diseño prompts para subagentes, crons, o nightshift.

## Patrones Core

### 1. Arquitectura 5 Capas (de mi procedures/spawn-subagents.md)
```
## Identity — Quién eres
## Context — Reglas + estado actual
## Task — Qué hacer (específico, medible)
## Process — CÓMO hacerlo (paso a paso)
## Output — Formato exacto esperado
```

### 2. Anti-Patterns en Prompts de Subagentes
- ❌ "Tienes 1 hora" sin mecanismo de verificación → mienten sobre duración
- ❌ Instrucciones vagas ("investiga X") → vuelcan modelo base sin fuentes
- ❌ Sin anti-patterns documentados → repiten los mismos errores
- ❌ Output sin formato definido → cada run produce algo diferente
- ✅ Timestamps obligatorios por sección
- ✅ "NO generes de modelo base — usa web_search"
- ✅ Anti-patterns reales en el prompt (con ejemplos de fallos)
- ✅ Commits distribuidos como prueba de trabajo real

### 3. Chain of Thought
- Para tareas analíticas: "Piensa paso a paso"
- Para debugging: "Primero reproduce, luego diagnostica, luego arregla"
- Para decisiones: "Lista pros/cons antes de decidir"

### 4. Few-Shot
- Dar 1-2 ejemplos del output esperado
- Ejemplo bueno + ejemplo malo = más claro que solo instrucciones

### 5. Constraints Explícitos
```
## Rules (never change)
- NEVER claim completion without verification
- ALWAYS cite sources with URLs
- If you don't know, say so
```

## Aplicación Práctica

### Nightshift Cron
- Identity: Nightshift Agent, disciplinado, honesto
- Context: Fallos previos documentados (18-49 min, no 1h)
- Task: Secciones con tiempo asignado
- Process: Timestamps + commits distribuidos + web_search
- Output: nightshift-YYYY-MM-DD.md + wakeup.txt

### Memory Consolidation Cron
- Identity: Memory consolidation agent
- Task: Extraer patrones de conversaciones
- Process: Leer conversaciones → identificar instincts → categorizar
- Output: instincts.jsonl + domains/learnings.md

## Fuente
Adaptado de [aitmpl.com](https://www.aitmpl.com/skills) + procedures/spawn-subagents.md + fallos reales documentados

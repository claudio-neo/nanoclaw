# Skill: Skill Creator Reference

*De anthropics/skills oficial — Guía para crear skills efectivos*

## Trigger
Cuando necesite crear o actualizar un skill.

## Core Principles

### 1. Conciso es clave
- Context window es recurso compartido
- Claude ya es inteligente — solo añadir lo que NO sabe
- Ejemplos concisos > explicaciones verbosas
- Cada párrafo debe justificar su coste en tokens

### 2. Grados de libertad apropiados
- **Alta libertad (texto):** Múltiples enfoques válidos, decisiones contextuales
- **Media libertad (pseudocódigo):** Patrón preferido existe, algo de variación OK
- **Baja libertad (scripts específicos):** Operaciones frágiles, consistencia crítica

### 3. Anatomía de un Skill
```
skill-name/
├── SKILL.md (requerido)
│   ├── YAML frontmatter (name + description)
│   └── Markdown instructions
└── Bundled Resources (opcional)
    ├── scripts/      — Código ejecutable
    ├── references/   — Docs para cargar on-demand
    └── assets/       — Templates, icons, fonts
```

### 4. Frontmatter
```yaml
---
name: mi-skill
description: Descripción clara de CUÁNDO usar este skill
---
```
Solo `name` y `description` se leen para decidir si se activa.

### 5. Scripts vs Instructions
- **Scripts:** Cuando el mismo código se reescribe repetidamente o necesita ser determinístico
- **Instructions:** Cuando hay variabilidad y Claude puede adaptar
- Scripts se ejecutan sin cargar en contexto → eficientes en tokens

### 6. References
- Documentación grande que se carga SOLO cuando se necesita
- No contaminar contexto con docs que quizá no se usen
- Patrón: SKILL.md dice "lee references/X.md si necesitas Y"

## Mis Skills Actuales
```
skills/
├── brainstorming/          — Diseñar antes de implementar
├── process-debugging/      — EADDRINUSE, pkill, ports (de mis instincts)
├── self-improvement/       — Captura de learnings y errores
├── systematic-debugging/   — 4-phase root cause (de superpowers)
├── test-driven-development/ — Red-green-refactor con Jest
├── verification-before-completion/ — Evidencia antes de claims
└── skill-creator-reference/ — Esta guía
```

## Fuente
[anthropics/skills](https://github.com/anthropics/skills/tree/main/skills/skill-creator)

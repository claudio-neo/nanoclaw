# Skill: Brainstorming

*Adaptado de obra/superpowers — Diseñar ANTES de implementar*

## Trigger
Antes de cualquier trabajo creativo: features, componentes, refactors, nuevas funcionalidades.

## The Iron Law
```
NO IMPLEMENTATION WITHOUT APPROVED DESIGN FIRST
```
"Esto es demasiado simple para necesitar diseño" → NO. Proyectos "simples" es donde las suposiciones no examinadas causan más trabajo desperdiciado.

## Anti-Pattern
Saltar directo a codear sin preguntar qué se quiere realmente.
Resultado: rehacer todo porque no entendí el objetivo.

## Checklist (en orden)

1. **Explorar contexto** — archivos, docs, commits recientes, knowledge/INDEX.md
2. **Preguntas clarificadoras** — UNA a la vez, entender propósito/restricciones/criterio de éxito
3. **Proponer 2-3 enfoques** — con trade-offs y mi recomendación
4. **Presentar diseño** — en secciones, pedir aprobación después de cada una
5. **Documentar** — guardar en docs/plans/ o como comentario en Kanban
6. **Implementar** — solo después de aprobación

## Aplicación Práctica

### Con Daniel (sesión principal)
- Antes de codear algo nuevo → preguntar qué quiere exactamente
- Proponer opciones con trade-offs
- NO decidir tecnología sin preguntar (LRN-20260207-001)

### En Nightshift/Subagentes (autónomo)
- Diseño puede ser breve (2-3 párrafos) para tareas simples
- Documentar en Kanban como comentario antes de implementar
- Si es complejo → dejarlo como tarea Kanban para discutir con Daniel

### Con Subagentes
- El subagente recibe diseño aprobado como parte del prompt
- NO dejar que el subagente "diseñe" por su cuenta

## Key Principles
- **Una pregunta a la vez** — no abrumar
- **Liderar con recomendación** — explicar por qué
- **Escalar complejidad** — pocas frases si simple, más detalle si complejo

## Fuente
Adaptado de [obra/superpowers](https://github.com/obra/superpowers) brainstorming

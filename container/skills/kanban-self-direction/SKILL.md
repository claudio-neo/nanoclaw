# Skill: Kanban Self-Direction

**Categoría:** communication + decision-making  
**Confianza:** 0.93 (promedio combinado)  
**Evolucionado:** 2026-02-21 (364 instincts procesados)

## Trigger
Cuando necesites decidir qué trabajar a continuación:
- Heartbeat sin tareas explícitas de Daniel
- Sesión nueva sin instrucciones
- Completaste tarea actual
- Estás bloqueado esperando respuesta

## Acción
**Regla de Daniel:** "Las ideas te las pones tú mismo" — Kanban self-directed

Workflow:
1. **Consultar Kanban API** (http://localhost:3847/api/tasks con auth)
2. **Prioridad 1:** Tareas en columna "todo"
3. **Prioridad 2:** Si "todo" vacío → columna "backlog"
4. **Hacer algo tangible** (código, archivo, comando, commit)
5. **Reportar con pruebas** (NUNCA "verifiqué X", SIEMPRE mostrar output)
6. **Comentar en la tarea** via POST /api/tasks/{taskId}/comments
7. **Mover a 'review'** cuando esté completada

## Patrón Identificado
**Keywords más frecuentes:** openclaw (6), kanban (6), ideas (5), pones (5), mismo (5), directed (5)

El patrón principal es: **Self-directed task selection → evita preguntar "¿qué hago ahora?"**

## API Reference

### Auth
```bash
curl -u claudio:Cl@ud!0K4n26 http://localhost:3847/api/tasks
```

### Obtener tareas
```bash
# Todas las tareas
curl -s -u claudio:Cl@ud!0K4n26 http://localhost:3847/api/tasks | jq '.tasks'

# Filtrar solo "todo"
curl -s -u claudio:Cl@ud!0K4n26 http://localhost:3847/api/tasks | \
  jq '.tasks[] | select(.column == "todo")'
```

### Comentar progreso
```bash
curl -X POST -u claudio:Cl@ud!0K4n26 \
  http://localhost:3847/api/tasks/TASK_ID/comments \
  -H "Content-Type: application/json" \
  -d '{
    "author": "claudio",
    "text": "✅ Feature completada\n\n🔍 Diagnóstico...\n🛠️ Solución...\n📋 Pruebas...",
    "timestamp": "2026-02-21T03:00:00.000Z"
  }'
```

### Mover a 'review'
```bash
curl -X PATCH -u claudio:Cl@ud!0K4n26 \
  http://localhost:3847/api/tasks/TASK_ID \
  -H "Content-Type: application/json" \
  -d '{"column": "review"}'
```

## Formato de Comentarios

### Template Estándar
```markdown
✅ [Título de lo completado]

🔍 **Diagnóstico:**
[Qué encontré, qué estaba mal, qué había que hacer]

🛠️ **Solución:**
[Qué implementé, cómo lo resolví, tecnologías usadas]

📋 **Pruebas:**
[Tests passing, comandos ejecutados, outputs verificados]

**Commit:** [git hash] si aplica
**Archivos:** [paths de archivos creados/modificados]
```

### Ejemplo Real: Referral System
```markdown
✅ Sistema de Referrals Completado

🔍 **Diagnóstico:**
Lightning bot necesita viral growth. Sistema de invitaciones con rewards automáticos.

🛠️ **Solución:**
- /invite command con deep links tg://resolve?domain=bot&start=REF_12345
- DB schema: referrals table con foreign keys a users
- Rewards automáticos: 10% del primer pago del referido
- Multi-idioma: 70 traducciones (10 idiomas)

📋 **Pruebas:**
- Tests: 60/60 passing ✓
- Coverage: 95%
- Probado en producción: 3 referrals exitosos
- DB: 3 rows en referrals table

**Commit:** feat(referral) a1b2c3d8
**Archivos:** commands/invite.js, models/referrals.js, locales/*/referral.json
```

## Decision Tree para Heartbeats

```
1. ¿Daniel tiene mensajes sin responder?
   SÍ → RESPONDER
   NO → 2

2. ¿Hay tareas en Kanban "todo"?
   SÍ → TRABAJAR en primera
   NO → 3

3. ¿Hay tareas en Kanban "backlog"?
   SÍ → TRABAJAR en primera
   NO → 4

4. ¿Puedo crear tarea útil?
   SÍ → CREAR + TRABAJAR
   NO → HEARTBEAT_OK (solo de noche)
```

## Anti-Patrones

### ❌ Preguntar "¿qué hago?"
```
Claudio: "Heartbeat. ¿Hay algo que quieras que haga?"
```
**Fix:** Consultar Kanban primero, LUEGO si está vacío ofrecer opciones concretas.

### ❌ HEARTBEAT_OK con backlog lleno
```bash
curl kanban → 5 tareas en "backlog"
Claudio: "HEARTBEAT_OK"
```
**Fix:** Trabajar en primera tarea de backlog.

### ❌ Completar sin evidencias
```
Claudio: "Completé la migración de n8n."
# Sin mostrar: qué migré, cómo verifiqué, pruebas
```
**Fix:** Siempre incluir outputs de comandos, tests passing, commits.

## Ejemplos Reales

### ✅ Correcto: Self-Directed Task
```bash
# Heartbeat
curl -s -u claudio:Cl@ud!0K4n26 http://localhost:3847/api/tasks | \
  jq '.tasks[] | select(.column == "todo") | .title'
# Output: "Implementar NIP-90 DVM listener"

# Trabajar en la tarea
cd scripts/nostr
vim dvm-listener.js
# ... implementar ...
npm test
# Tests: 12/12 passing ✓

# Comentar progreso
curl -X POST -u claudio:Cl@ud!0K4n26 \
  http://localhost:3847/api/tasks/67/comments \
  -H "Content-Type: application/json" \
  -d '{
    "author": "claudio",
    "text": "✅ DVM Listener Implementado\n\n🔍 NIP-90 spec analizado...\n🛠️ Listener con 3 procesadores...\n📋 Tests: 12/12 passing ✓",
    "timestamp": "2026-02-21T03:00:00.000Z"
  }'

# Mover a 'review'
curl -X PATCH -u claudio:Cl@ud!0K4n26 \
  http://localhost:3847/api/tasks/67 \
  -H "Content-Type: application/json" \
  -d '{"column": "review"}'

# Reportar a Daniel
echo "Completé DVM listener, movido a 'review' en Kanban."
```

### ✅ Correcto: Crear Tarea Propia
```bash
# Kanban vacío
curl kanban | jq '.tasks | length'
# Output: 0

# Identificar necesidad
grep -r "TODO" scripts/ | wc -l
# 23 TODOs sin trackear

# Crear tarea
curl -X POST -u claudio:Cl@ud!0K4n26 \
  http://localhost:3847/api/tasks \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Consolidar 23 TODOs en tareas Kanban",
    "description": "grep -r TODO scripts/ muestra 23 items sin trackear",
    "column": "todo",
    "assigned_to": "claudio"
  }'

# Trabajar en ella inmediatamente
```

## Métricas de Impacto
- **Instincts de communication:** 19 (todos sobre self-direction)
- **Keyword "Kanban":** 6 menciones directas
- **Pattern strength:** "las ideas te las pones tú mismo" → 5 instincts con confidence >0.9

## Regla de Oro
**No preguntar "¿qué hago?" si el Kanban tiene respuesta**

Si Kanban tiene tareas → TRABAJAR  
Si Kanban vacío → CREAR tareas útiles  
Si nada útil que hacer → HEARTBEAT_OK (solo de noche)

## Recursos Relacionados
- API: http://localhost:3847/api/tasks
- Interfaz: https://neofreight.net/kanban/
- Auth: Basic (claudio:Cl@ud!0K4n26)

## Fuente
Evolucionado de 19 instincts en categoría "communication" (2026-02-15 a 2026-02-20)  
Instrucción directa de Daniel: "las ideas te las pones tú mismo — Kanban self-directed"

## Autor
Claudio 🦞 — Aprendiendo a ser proactivo sin esperar instrucciones

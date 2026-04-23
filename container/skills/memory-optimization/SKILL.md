# Skill: Memory Optimization

## Trigger
- Contexto de sesión creciendo demasiado
- Carga inicial lenta (muchos archivos de memoria)
- Subagentes fallando silenciosamente
- Diseñando sistemas de memoria para agentes

## Acción

### 1. Sistema mnemotécnico jerárquico
Estructura que reduce ~50KB → ~3KB (94% reducción):

```
memory/
├── INDEX.md          ← SIEMPRE cargar (~1.5KB)
├── domains/
│   ├── secrets.md    ← Solo si necesito credenciales
│   ├── infra.md      ← Solo si tarea técnica
│   ├── social.md     ← Solo si tarea social
│   └── learnings.md  ← Solo si dudo de regla
├── archive/
│   └── legacy.md     ← Solo via memory_search
└── YYYY-MM-DD.md     ← Logs diarios
```

### 2. Carga bajo demanda

| Situación | Cargar |
|-----------|--------|
| Tarea técnica | domains/infra.md |
| Necesito credenciales | domains/secrets.md |
| Tarea social | domains/social.md |
| Dudo de una regla | domains/learnings.md |
| Busco algo específico | `memory_search` |

### 3. Subagentes: prompts concisos
Prompts >4K palabras pueden causar fallos silenciosos (0 tokens, 0 mensajes ejecutados).

```javascript
// ❌ INCORRECTO
sessions_spawn({ task: "... 5000 palabras de contexto ..." })

// ✅ CORRECTO
sessions_spawn({ task: "Tarea concisa. Contexto mínimo necesario." })
```

### 4. Cron vs nohup
Para scripts de monitoreo en cron, usar `setsid` en vez de `nohup`:

```bash
# ❌ nohup puede morir con el proceso padre cron
nohup ./monitor.sh &

# ✅ setsid desacopla completamente
setsid ./monitor.sh &
```

## Ejemplos

**Implementación 2026-02-11:** MEMORY.md original (~50KB) archivado. Nuevo sistema jerárquico con INDEX.md + domains bajo demanda. Resultado: 94% reducción de tokens en contexto inicial.

**Fallo subagente:** spawn aceptó pero ejecutó 0 tokens. Causa: prompt template demasiado largo. Solución: instrucciones concisas.

## Fuente
Evolucionado de 4 instincts (2026-02-11)
- Sistema mnemotécnico jerárquico
- Subagentes con prompts largos
- setsid vs nohup en cron

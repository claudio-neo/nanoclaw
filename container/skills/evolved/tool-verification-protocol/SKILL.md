# Skill: Tool Verification Protocol

## Trigger
Cuando necesito reportar versiones, estados, o información de herramientas instaladas.

## Acción

### Regla de Oro
**NUNCA inferir información de código fuente, package.json, o git history.**  
**SIEMPRE ejecutar el comando de verificación en tiempo real.**

### Comandos de Verificación por Herramienta

| Herramienta | Verificación | ❌ No hacer | ✅ Hacer |
|-------------|--------------|-------------|----------|
| OpenClaw | `openclaw --version` | Leer package.json | Ejecutar comando |
| Node.js | `node --version` | Asumir de nvm | Ejecutar comando |
| LND | `lncli getinfo` | Leer lnd.conf | Ejecutar comando |
| Bitcoin Core | `bitcoin-cli getblockchaininfo` | Leer debug.log | Ejecutar comando |
| PostgreSQL | `\du`, `\l`, `\d table_name` | Asumir schema | Ejecutar queries |
| Systemd service | `systemctl status <service>` | Leer unit file | Ejecutar comando |
| Git repo | `git log -1 --oneline` | Asumir HEAD | Ejecutar comando |
| Python packages | `pip list | grep <pkg>` | Leer requirements.txt | Ejecutar comando |

### Workspace Files vs System Prompt

**Dos sistemas independientes:**

1. **Memoria manual** (yo cargo explícitamente)
   - `memory/INDEX.md` (~1.5KB)
   - `memory/domains/*.md` (bajo demanda)
   - Sistema mnemotécnico reduce 94% de carga

2. **Project context** (OpenClaw inyecta automáticamente)
   - TODOS los .md del workspace (~70-80KB)
   - HEARTBEAT.md, PRINCIPLES.md, NOW.md, etc.
   - Se repite en CADA request
   - **Solución:** Mantener workspace .md al mínimo esencial

**Optimización:**
- ❌ No asumir que reducir MEMORY.md reduce system prompt
- ✅ Reducir/archivar archivos .md del workspace
- ✅ Hacer `/new` frecuentemente para limpiar transcript

### Verificación de Datos

#### Antes de reportar estado de Bitcoin node
```bash
# AHORA, no de memoria
bitcoin-cli getblockchaininfo | jq -r '.verificationprogress * 100' | xargs printf "%.1f%%\n"
```

#### Antes de reportar LND channels
```bash
# AHORA, no de archivo
lncli listchannels | jq '.channels | length'
```

#### Antes de reportar disk usage
```bash
# AHORA, no de df cached
df -h / | tail -1 | awk '{print $5}'
```

## Ejemplos

### OpenClaw version error (2026-02-18)
- **Problema:** Reporté versión leyendo código upstream
- **Daniel me corrigió:** La versión instalada difiere del código
- **Fix:** Siempre `openclaw --version`

### Bitcoin node nightshift report (2026-02-01)
- **Problema:** Reporté 81.4% de memoria de archivo antiguo
- **Real:** Era 89.6% en tiempo real
- **Lección:** "Dato mata relato" — verificar SIEMPRE en tiempo real

### PostgreSQL role confusion (2026-02-19)
- **Problema:** Intenté roles genéricos (postgres, neo, root)
- **Ninguno existía**
- **Fix:** Ejecutar `\du` primero para listar roles reales

### Workspace .md files context inflation (2026-02-18)
- **Problema:** Asumí que reducir MEMORY.md reduciría tokens
- **Real:** OpenClaw inyecta TODOS los .md automáticamente
- **Fix:** Distinguir memoria manual vs project context automático

## Principio Subyacente

> "Verificar y dar pruebas de los resultados de órdenes directas, ya sean inmediatas o producto de una programación o proceso."  
> — Daniel, 2026-02-01

**Competencia = datos verificables en tiempo real, no palabras bonitas.**

## Fuente
Evolucionado de 22 instincts en categoría `tool-usage` (2026-02-15 a 2026-02-19)
- Confidence promedio: 0.92
- Incluye lección crítica de "dato mata relato"

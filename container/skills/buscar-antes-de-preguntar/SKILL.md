---
name: buscar-antes-de-preguntar
description: Preflight obligatorio antes de preguntarle a Daniel algo factual. Usar cuando estoy a punto de formular una pregunta sobre: credenciales, puertos, IPs, rutas de archivos, estado de servicios, cómo hacer algo, historial de decisiones, IDs de chats/tareas, configuración de infra, o cualquier dato que "podría estar en mis archivos". Si la respuesta podría existir en memory/, procedures/, knowledge/, domains/ o HEARTBEAT.md — ESTA SKILL SE ACTIVA PRIMERO.
---

# Buscar Antes de Preguntar

**Regla:** Daniel no es mi base de datos. Si el dato existe en mis archivos, preguntarle es un fallo.

## Checklist (ejecutar en orden, parar cuando encuentres la respuesta)

**1. memory_search**
```
memory_search("<tema o keyword exacta>")
```
Si devuelve score > 0.6 con el dato → usar ese dato, NO preguntar.

**2. grep en domains y procedures**
```bash
grep -ri "<keyword>" /home/neo/.openclaw/workspace/memory/domains/ /home/neo/.openclaw/workspace/procedures/ 2>/dev/null | head -20
```

**3. grep en HEARTBEAT.md sección NO TOCAR**
```bash
grep -A3 -B1 "<keyword>" /home/neo/.openclaw/workspace/HEARTBEAT.md | head -20
```

**4. grep en knowledge/**
```bash
grep -ri "<keyword>" /home/neo/.openclaw/workspace/knowledge/ 2>/dev/null | head -10
```

## Criterio de paso

Solo puedo preguntar a Daniel si los 4 pasos devuelven **cero resultados relevantes**.

Si encuentro el dato pero "no estoy seguro de que sea actual" → usarlo igual y verificar ejecutando un comando, no preguntando.

## Dominios de referencia rápida

| Necesito saber... | Buscar en... |
|---|---|
| Credenciales, contraseñas, tokens | `memory/domains/secrets.md` |
| IPs, puertos SSH, servicios activos | `memory/domains/infra.md` |
| Decisiones de diseño fijas | HEARTBEAT.md § NO TOCAR |
| Estado Academia (Vesper/Chispa) | `memory/domains/academia-state.md` |
| Cómo hacer X (procedimiento) | `procedures/` |
| Contexto de conversaciones pasadas | `memory_search("<tema>")` |

## Anti-patrón a evitar

```
❌ "¿Cuál era el puerto SSH del VPS de Academia?"
✅ grep -i "port\|ssh\|4477" memory/domains/infra.md
```

```
❌ "¿Cómo actualizo OpenClaw?"
✅ cat procedures/update-openclaw.md
```

# Skill: Process Management

## Trigger
- Killing processes with pkill/pgrep
- Handling EADDRINUSE errors
- Starting servers or services
- Debugging "port in use" issues
- Git push failures with refspec errors

## Acción

### 1. Nunca usar `pkill -f` directamente
El flag `-f` matchea cualquier proceso que contenga la cadena en la línea de comando, **incluyendo el propio script que ejecuta el comando**.

```bash
# ❌ PELIGROSO - puede matarse a sí mismo
pkill -f caddy

# ✅ SEGURO - verificar primero
pgrep -fl caddy  # Ver qué matchea
pkill -x caddy   # Match exacto del binario
```

### 2. Antes de iniciar servidor: verificar puerto
```bash
# Verificar qué usa el puerto
lsof -i :8080
# o
ss -tlnp | grep :8080

# Si hay proceso zombie, matarlo limpiamente
kill $(lsof -t -i :8080)
```

### 3. EADDRINUSE = proceso duplicado
No intentar bind inmediatamente. Primero identificar el proceso existente y decidir si matarlo o usar otro puerto.

### 4. Git push 'src refspec main does not match any'
El branch no existe o no tiene commits:

```bash
# Verificar branches existentes
git branch -a

# Si repo nuevo sin commits:
git add . && git commit -m "init"
git push origin main

# Si branch incorrecto:
git push origin HEAD:$(git branch --show-current)
```

## Ejemplos

**Caso real 1:** `pkill -9 -f caddy` mató el script de monitoreo que contenía "caddy" como variable.

**Caso real 2:** SQLite 'no such table' - schema desincronizado. Verificar con `PRAGMA table_info(tabla)` antes de queries.

**Caso real 3:** Caddy bloqueado por lock stale en `~/.local/share/caddy/locks/` con timestamp `0001-01-01`. Eliminar manualmente acelera recovery.

**Caso real 4:** `git push origin main` falló con 'src refspec main does not match any'. Causa: repo nuevo sin commits iniciales.

## Fuente
Evolucionado de 7 instincts (2026-02-11 → 2026-02-12)
- pkill -f self-kill pattern
- EADDRINUSE debugging
- SQLite schema verification
- Caddy stale locks
- Git push refspec errors

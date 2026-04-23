# Skill: Cron Job Debugging

**Evolved from:** 35 automation instincts (avg confidence: 0.82)  
**Last updated:** 2026-02-25 03:41 UTC  
**Source:** Instinct Evolution System

## Trigger

Cuando un cron job falla silenciosamente o reporta errores inesperados (python not found, PATH issues, missing dependencies).

## Problema

Los cron jobs corren en un environment minimalista:
- `PATH=/usr/bin:/bin` (no `/usr/local`, no paths de usuario)
- No shell environment variables (`.bashrc`, `.profile` no se cargan)
- Dependencias que funcionan en shell pueden fallar en cron

## Solución

### Paso 1: Encontrar el comando exacto ejecutado

```bash
grep CMD /var/log/syslog | grep "nombre_job_o_script" | tail -5
```

Esto muestra el CMD real que cron ejecutó (con PATH limitado).

### Paso 2: Verificar dependencias

```bash
# Verificar que el ejecutable esté en PATH de cron
which python3  # /usr/bin/python3 ✓
which node     # /usr/bin/node ✓
which tailscale # /usr/local/bin/tailscale ✗ (fuera de PATH cron)
```

### Paso 3: Soluciones

**Opción A: Full path en crontab**
```bash
*/5 * * * * /usr/local/bin/tailscale status && echo OK
```

**Opción B: Definir PATH en crontab**
```bash
PATH=/usr/local/bin:/usr/bin:/bin
*/5 * * * * tailscale status && echo OK
```

**Opción C: Source environment antes de ejecutar**
```bash
*/5 * * * * source ~/.bashrc && /path/to/script.sh
```

### Paso 4: Test fuera de cron

```bash
# Simular environment de cron
env -i PATH=/usr/bin:/bin bash -c "tu_comando_aqui"
```

Si falla aquí, fallará en cron.

## Ejemplos Reales

### Caso 1: Hook job failing (python not found)
```
ERROR: python: command not found
```
**Causa:** `python` → symlink en `/usr/local/bin`, fuera de PATH cron  
**Fix:** Usar `python3` (en `/usr/bin`) o full path `/usr/bin/python3`

### Caso 2: Webhook script con dependencias
```bash
# ANTES (falla)
*/10 * * * * /home/neo/scripts/hook.sh

# DESPUÉS (funciona)
PATH=/usr/local/bin:/usr/bin:/bin
*/10 * * * * /home/neo/scripts/hook.sh
```

### Caso 3: Job con node modules
```bash
# El script usa `node` pero cron no lo encuentra
# FIX: usar full path en shebang
#!/usr/bin/node

# O definir PATH antes del job
PATH=/usr/bin:/bin
*/5 * * * * cd /app && node script.js
```

## Regla General

**Nunca asumir que cron tiene las mismas variables que tu shell.**

1. **Test con `env -i`** antes de confiar en cron
2. **Usar full paths** o definir PATH explícito
3. **Revisar `/var/log/syslog`** para ver qué ejecutó realmente
4. **Evitar dependencias implícitas** (source .env, etc.)

---

---

## Matriz de Diagnóstico PATH (Added 2026-02-25)

| Síntoma | Causa Probable | Diagnóstico | Fix |
|---------|----------------|-------------|-----|
| `python: command not found` | `/usr/local/bin/python` (fuera de PATH cron) | `which python` → check path | Usar `python3` o full path |
| `tailscale: command not found` | Tailscale en `/usr/local/bin` | `which tailscale` | Full path: `/usr/local/bin/tailscale` |
| `node: command not found` | Node.js instalado via nvm (no global) | `which node` | Usar `/usr/bin/node` o definir PATH |
| Script funciona en shell, falla en cron | Environment variables no cargadas | `env -i PATH=/usr/bin:/bin bash -c "script"` | Definir PATH en crontab |
| Dependencies fail (`import X not found`) | Virtual env no activado | N/A | Activar venv DENTRO del script o usar full python path |

### Debugging Checklist (Orden de Ejecución)

1. **Reproducir el fallo fuera de cron:**
   ```bash
   env -i PATH=/usr/bin:/bin bash -c "/path/to/command"
   ```

2. **Ver comando exacto ejecutado:**
   ```bash
   grep CMD /var/log/syslog | grep -i "keyword_del_job" | tail -10
   ```

3. **Verificar ubicación de ejecutables:**
   ```bash
   which python3   # ✓ /usr/bin/python3 (dentro de cron PATH)
   which tailscale # ✗ /usr/local/bin/tailscale (fuera)
   ```

4. **Fix con una de estas opciones:**
   - Full path: `/usr/local/bin/tailscale status`
   - PATH override en crontab: `PATH=/usr/local/bin:/usr/bin:/bin`
   - Wrapper script que define environment

5. **Test manual del job:**
   ```bash
   # Simular cron environment EXACTO
   env -i PATH=/usr/bin:/bin HOME=$HOME USER=$USER SHELL=/bin/sh bash -c "comando"
   ```

---

**Instincts procesados:** 35 (2026-02-23 → 2026-02-25)  
**Patrón clave:** `PATH limitado, dependencias faltantes, environment ≠ shell environment`  
**New patterns:** `syslog CMD grep` (herramienta diagnóstico #1), `env -i` test method

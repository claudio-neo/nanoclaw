# Skill: Cron Job Debugging

## Trigger
- Cron job falla con "command not found" / "python not found"
- Tarea programada no ejecuta correctamente
- Comportamiento diferente entre shell interactivo y cron

## Problema Raíz
Los cron jobs NO tienen el mismo PATH ni environment que tu shell. Usan `PATH=/usr/bin:/bin` sin `/usr/local`, user paths, ni variables de entorno del usuario.

## Acción

### 1. Diagnóstico
```bash
# Ver qué comando exacto ejecutó cron
sudo grep "CMD" /var/log/syslog | tail -20

# Ver el PATH que usa cron
env -i PATH=/usr/bin:/bin bash -c "echo \$PATH"
```

### 2. Soluciones

**Opción A: Usar rutas absolutas**
```bash
# ❌ Mal
python3 script.py

# ✅ Bien
/usr/bin/python3 /home/neo/.openclaw/workspace/script.py
```

**Opción B: Definir PATH en el cron job**
```bash
# En el cron payload
PATH=/usr/local/bin:/usr/bin:/bin node script.js
```

**Opción C: Usar which para encontrar binarios**
```bash
which python3  # /usr/bin/python3
which node     # /usr/local/bin/node
```

### 3. Testing
Simular environment de cron antes de programar:
```bash
env -i PATH=/usr/bin:/bin bash -c "tu-comando-aquí"
```

## Ejemplos Reales

### Caso 1: Hook job failing (2026-02-23)
- **Error:** `python not found`
- **Diagnóstico:** `grep CMD /var/log/syslog` → cron usaba `python` sin ruta absoluta
- **Solución:** Cambiar a `/usr/bin/python3` o agregar PATH en el payload

### Caso 2: Twitter Tier jobs (recurrente)
- **Síntoma:** Scripts node funcionan en shell, fallan en cron
- **Causa:** `node` está en `/usr/local/bin`, fuera del PATH de cron
- **Fix:** Usar `/usr/local/bin/node` o agregar PATH al job

### Caso 3: Tailscale not found
- **Error:** `tailscale: command not found` en cron
- **Diagnóstico:** Binary en `/usr/sbin`, no en PATH mínimo de cron
- **Solución:** `/usr/sbin/tailscale` o `PATH=/usr/sbin:/usr/bin:/bin`

## Red Flags
- ✅ Funciona en shell interactivo → ❌ Falla en cron = **problema de PATH**
- Error dice "not found" pero el comando existe = **PATH issue**
- Dependencias faltantes (python modules, npm packages) = **environment diferente**

## Referencias
- `memory/2026-02-23.md` → "Hook job falla", "PATH limitado"
- `memory/domains/learnings.md` → Section "Cron Debugging"
- 19 instincts procesados (2026-02-23 a 2026-02-26)

---
**Fuente:** Evolucionado de 30+ instincts de automation/error-handling
**Última actualización:** 2026-02-27 03:57 UTC

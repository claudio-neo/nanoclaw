# Skill: Comandos Explícitos

## Trigger
Cuando escribas scripts, automatizaciones, o comandos que correrán sin supervisión humana.

## Acción
**No confíes en defaults implícitos. Especifica EXACTAMENTE lo que quieres.**

### Principios

1. **Git:** Especifica branch completo
   ```bash
   ❌ git push
   ✅ git push origin HEAD:$(git branch --show-current)
   ```

2. **Timestamps:** Especifica qué significa "hoy"
   ```javascript
   ❌ const now = Date.now()  // Can be 23:59:59
   ✅ const startOfDay = new Date().setHours(0,0,0,0)
   ```

3. **Procesos:** Especifica supervisión
   ```bash
   ❌ node server.js &
   ✅ systemctl start server  # Con Restart=always
   ```

4. **Paths:** Absolutos > Relativos
   ```bash
   ❌ cd scripts && node bot.js
   ✅ node /home/user/scripts/bot.js
   ```

5. **Environment:** Especifica variables
   ```bash
   ❌ node app.js  # Espera .env mágicamente
   ✅ NODE_ENV=production API_KEY=$KEY node app.js
   ```

### Regla de Oro
> "Si tu script puede fallar por un default incorrecto, fallará. Murphy no perdona."

## Ejemplos

### Ejemplo 1: Git Push en Branch Incorrecto
**Problema:** `git push` falla con "branch incorrecto"

**Por qué falla:**
```bash
git checkout -b feature/new-thing
git commit -m "work"
git push  # ❌ No sabe a dónde pushear
# Error: "The current branch has no upstream"
```

**Solución explícita:**
```bash
git push origin HEAD:$(git branch --show-current)
# Siempre funciona, siempre crea remote branch si no existe
```

### Ejemplo 2: Filtro de Timestamp Diario
**Problema:** Filtrar logs "de hoy" pierde últimos entries

**Por qué falla:**
```javascript
// Son las 23:59:59, now = 1708041599000
const now = Date.now()
const todayLogs = logs.filter(l => l.timestamp > now - 86400000)
// ❌ Pierde logs de hoy porque now está al final del día
```

**Solución explícita:**
```javascript
const startOfToday = new Date().setHours(0, 0, 0, 0)
const todayLogs = logs.filter(l => l.timestamp >= startOfToday)
// ✅ Todos los logs desde 00:00:00
```

### Ejemplo 3: Proceso Sin Supervisión
**Problema:** Bot funciona 2 horas, luego se cae silenciosamente

**Por qué falla:**
```bash
node telegram-bot.js &
# ❌ Si crashea (uncaught exception, OOM, etc.) → muere silenciosamente
```

**Solución explícita:**
```systemd
# /etc/systemd/system/telegram-bot.service
[Unit]
Description=Telegram Bot
After=network.target

[Service]
Type=simple
User=neo
WorkingDirectory=/home/neo/bots
ExecStart=/usr/bin/node telegram-bot.js
Restart=always
RestartSec=10

[Install]
WantedBy=multi-user.target
```

```bash
systemctl enable telegram-bot
systemctl start telegram-bot
# ✅ Si crashea → systemd lo reinicia automáticamente
```

### Ejemplo 4: Environment Variables
**Problema:** Script funciona en dev, falla en producción

**Por qué falla:**
```bash
# Dev: .env file loaded by IDE
node app.js  # ✅ Works

# Production: no .env
node app.js  # ❌ API_KEY undefined
```

**Solución explícita:**
```bash
# systemd service
Environment="API_KEY=actual-key-here"
Environment="NODE_ENV=production"
ExecStart=/usr/bin/node app.js

# O en script
NODE_ENV=production API_KEY=$(cat /secrets/api-key) node app.js
```

## Anti-Patrones

### ❌ Confiar en Working Directory
```bash
cd /home/user/scripts
node bot.js  # Asume cwd correcto
```

### ✅ Path Absoluto
```bash
node /home/user/scripts/bot.js
# O mejor: WorkingDirectory en systemd service
```

### ❌ Confiar en git config
```bash
git push  # Asume upstream configurado
```

### ✅ Especificar Destino
```bash
git push origin HEAD:main
```

### ❌ Confiar en Timezone del Sistema
```javascript
new Date()  // Puede ser UTC, Europe/Madrid, etc.
```

### ✅ Especificar Timezone
```javascript
new Date().toLocaleString('en-US', { timeZone: 'UTC' })
```

## Cuándo NO Aplicar

- **REPL/consola interactiva:** Defaults están bien para exploración
- **Scripts one-off con supervisión humana:** Puedes iterar si falla
- **Cuando el default ES lo correcto:** No sobre-especificar

**Aplica en:**
- Cron jobs
- Systemd services  
- CI/CD pipelines
- Scripts de deployment
- Automatizaciones sin supervisión

## Patrones Relacionados

- **Automation:** Infrastructure as Code
- **Error handling:** Fail-fast with clear errors
- **DevOps:** Configuration management

## Fuente
Evolucionado de 3 instincts (2026-02-14 → 2026-02-15):
1. Git push fails with branch incorrecto (confidence 0.90)
2. Timestamp filtering misses same-day entries (confidence 0.80)
3. Background processes without systemd supervision (confidence 0.90)

**Confidence promedio:** 0.87

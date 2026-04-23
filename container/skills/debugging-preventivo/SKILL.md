# Skill: Debugging Preventivo

## Trigger
Cuando algo falla (API call, servicio, comando, bot behavior), ANTES de debuggear código o logs.

## Acción
**Verificar el estado del sistema primero, debuggear código después.**

### Checklist de Verificación Preventiva:

1. **Servicio funcionando?**
   ```bash
   systemctl status service-name
   ps aux | grep process-name
   ```

2. **Red/DNS resuelve?**
   ```bash
   curl -I https://domain.com
   ping domain.com
   ```

3. **Solo una instancia corriendo?**
   ```bash
   ps aux | grep bot
   systemctl status telegram-bot
   ```

4. **Configuración correcta?**
   - Telegram: `allowed_updates` excluye `edited_message`?
   - Bot: Handlers duplicados? `grep -rn 'bot.command.*COMMAND' .`

5. **Proceso supervisado?**
   - Tiene systemd service con `Restart=always`?
   - O corre como bare `node process` que se cae sin aviso?

### Regla de Oro
> "El 80% de los bugs no son bugs de código — son estado del sistema."

## Ejemplos

### Ejemplo 1: Telegram Bot Duplicate Messages
**Síntoma:** Bot responde 2 veces a cada comando

**Debugging tradicional (❌):**
- Revisar código de handlers
- Buscar loops
- Añadir console.log por todas partes

**Debugging preventivo (✅):**
1. `ps aux | grep telegram` → 2 instancias corriendo
2. `systemctl status telegram-bot` → Una por systemd, otra manual
3. `systemctl restart telegram-bot` → Problema resuelto

### Ejemplo 2: API Call Timeout
**Síntoma:** `fetch('https://api.example.com')` falla con timeout

**Debugging tradicional (❌):**
- Revisar código de fetch
- Añadir try/catch
- Buscar errores en app logs

**Debugging preventivo (✅):**
1. `curl -I https://api.example.com` → DNS fails
2. `ping api.example.com` → NXDOMAIN
3. Problema = DNS, no código

### Ejemplo 3: Duplicate Command Handlers
**Síntoma:** Bot ejecuta comando 2 veces

**Debugging tradicional (❌):**
- Revisar lógica del handler
- Buscar race conditions

**Debugging preventivo (✅):**
1. `grep -rn 'bot.command.*withdraw' .` → 2 handlers encontrados
2. Eliminar duplicado
3. Problema resuelto

### Ejemplo 4: Background Worker Crashes
**Síntoma:** Servicio funciona, luego se cae silenciosamente

**Debugging tradicional (❌):**
- Añadir logs
- Buscar memory leaks
- Revisar error handling

**Debugging preventivo (✅):**
1. `systemctl status worker` → "not found"
2. Corre como `node worker.js &` → Sin supervisión
3. Crear systemd service con `Restart=always`
4. Problema futuro prevenido

## Patrones Relacionados

- **Error handling:** Fallos sistémicos vs bugs de código
- **Automation:** Supervisión de servicios
- **DevOps:** Infrastructure as Code

## Fuente
Evolucionado de 4 instincts (2026-02-14 → 2026-02-15):
1. Telegram duplicate messages (confidence 0.95)
2. DNS resolution failures (confidence 0.85)
3. Duplicate handlers (confidence 0.95)
4. Background processes crash (confidence 0.90)

**Confidence promedio:** 0.89

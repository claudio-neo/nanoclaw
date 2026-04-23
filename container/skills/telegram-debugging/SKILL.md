# Skill: Telegram Bot Debugging

## Trigger
- Bot sending duplicate messages
- Commands not responding
- Multiple responses to single command
- Bot appears to be running but not working

## Acción
**Checklist sistemático (en orden):**

1. **Verificar instancias duplicadas:**
   ```bash
   systemctl status telegram-bot
   ps aux | grep -E 'bot|telegram' | grep -v grep
   ```
   - Si hay múltiples procesos → kill extras, restart service

2. **Verificar configuración de updates:**
   - Check `allowed_updates` en config
   - DEBE excluir `edited_message` para evitar duplicados
   - Ejemplo correcto: `['message', 'callback_query']`

3. **Verificar modo de operación:**
   - Webhook vs Polling
   - Si webhook → DEBE ser HTTPS público (no localhost)
   - Si polling → verificar solo una instancia activa

4. **Verificar handlers duplicados:**
   ```bash
   grep -n 'bot.command.*COMMAND_NAME' *.js
   ```
   - Si aparece >1 vez → consolidar en single location

## Ejemplos

### Caso 1: Duplicate Messages (2026-02-14)
- **Síntoma:** Bot respondía 2× a cada comando
- **Causa:** `edited_message` en allowed_updates + multiple instances
- **Solución:** Excluir edited_message, systemctl restart, ps aux verify

### Caso 2: Duplicate Handlers (2026-02-15)
- **Síntoma:** `/start` ejecutaba 2 funciones diferentes
- **Causa:** Handler definido en main.js Y en handlers/commands.js
- **Solución:** Consolidar en handlers/, remove from main.js

### Caso 3: Webhook No Funciona (2026-02-15)
- **Síntoma:** Bot no recibe updates en webhook mode
- **Causa:** Telegram requires public HTTPS, localhost no funciona
- **Solución:** Use Caddy reverse proxy o switch a polling mode

## Patrón Común
Los bots Telegram tienen 3 puntos de fallo críticos:
1. **Multiple instances** → duplicación
2. **Update configuration** → mensajes inesperados
3. **Network access** → webhooks requieren HTTPS público

**SIEMPRE verificar los 3 antes de tocar código.**

## Fuente
Evolucionado de 4 instincts (2026-02-14, 2026-02-15)
- Confidence promedio: 0.9
- Categoría: error-handling

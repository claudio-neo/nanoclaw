# Skill: Email Send Pattern

## Trigger
- Implementar cualquier función de envío de email
- Crear módulos que usen la API de email
- Detectar que emails se enviaron sin copia en Sent
- Code review de código que envía emails

## Acción

### 1. 🔒 SIEMPRE usar sendAndSave()
**Nunca llamar a la API de email directamente.** Usar siempre el módulo compartido:

```javascript
// ❌ NUNCA hacer esto directamente
await emailApi.send({ to, subject, body });

// ✅ SIEMPRE usar el módulo compartido
const { sendAndSave } = require('./lib-send');
await sendAndSave({ to, subject, body });
```

### 2. 📁 Módulo lib-send.js Estándar
```javascript
// lib/email/lib-send.js
const emailApi = require('./email-api');
const imapClient = require('./imap-client');

async function sendAndSave({ to, subject, body, attachments = [] }) {
  // 1. Guardar en Sent ANTES de enviar
  const savedId = await imapClient.appendToSent({
    to, subject, body,
    timestamp: new Date().toISOString(),
    status: 'pending'
  });
  
  try {
    // 2. Enviar
    const result = await emailApi.send({ to, subject, body, attachments });
    
    // 3. Actualizar estado en Sent
    await imapClient.updateStatus(savedId, 'sent', result.messageId);
    
    return result;
  } catch (err) {
    // 4. Marcar como fallido en Sent
    await imapClient.updateStatus(savedId, 'failed', null, err.message);
    throw err;
  }
}

module.exports = { sendAndSave };
```

### 3. 📝 Logging Persistente Mínimo
Si no tienes IMAP, al menos loggear en archivo:
```javascript
async function sendAndSave(options) {
  const logEntry = {
    timestamp: new Date().toISOString(),
    to: options.to,
    subject: options.subject,
    status: 'pending'
  };
  
  // Log antes de enviar
  fs.appendFileSync('logs/emails-sent.jsonl', JSON.stringify(logEntry) + '\n');
  
  const result = await emailApi.send(options);
  
  // Actualizar log con éxito
  logEntry.status = 'sent';
  logEntry.messageId = result.messageId;
  fs.appendFileSync('logs/emails-sent.jsonl', JSON.stringify(logEntry) + '\n');
  
  return result;
}
```

## Ejemplos

### Problema Real (2026-02-18)
- 9 emails enviados **sin guardar copia en Sent**
- Sin traza, sin auditabilidad
- Fix retroactivo: crear módulo sendAndSave()
- Lección: la API directa no guarda copia automáticamente

## Reglas Críticas
- ❌ NUNCA `emailApi.send()` directamente
- ✅ SIEMPRE `sendAndSave()` del módulo compartido
- ✅ Logging persistente antes Y después de enviar
- ✅ Marcar status 'failed' si el envío falla (no eliminar el log)

## Fuente
Evolucionado de 1 instinct crítico (2026-02-18)
- Email sin Sent copy (confidence: 0.90)
*Creado: 2026-02-18*

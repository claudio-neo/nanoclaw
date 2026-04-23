# Skill: Browser Automation Debugging

## Trigger
- `browser` tool call falla
- Error: "Chrome extension relay is running, but no tab is connected"
- AbortError en operaciones browser
- Timeouts en click/type/snapshot

## Problemas Comunes

### 1. Chrome Extension Relay — No Tab Connected
**Error completo:**
```
Error: Chrome extension relay is running, but no tab is connected. 
Click the OpenClaw Chrome extension icon on a tab to attach it (profile "chrome")
```

**Causa:** El browser relay está activo pero ningún tab tiene el extension badge ON.

**Solución:**
1. Abrir Chrome
2. Ir al tab que quieres controlar
3. Click en el toolbar icon de "OpenClaw Browser Relay"
4. Verificar que badge dice "ON"

**Nota:** Esto es DIFERENTE de `profile="openclaw"` (isolated browser). Si el user menciona "Chrome extension" / "Browser Relay" / "attach tab" → SIEMPRE usar `profile="chrome"`.

### 2. AbortError: This operation was aborted
**Causas comunes:**
- Timeout excedido (default 30s)
- User navegó away del tab
- Tab fue cerrado durante la operación
- Network issue interrumpió la conexión

**Diagnóstico:**
```javascript
// Aumentar timeout si operación es lenta
browser.action("act", {
  targetId: "...",
  request: { kind: "click", ref: "..." },
  timeoutMs: 60000  // 60s en vez de 30s default
})
```

**Fix:**
- Verificar que el tab sigue activo antes de cada action
- Usar `browser.action("tabs")` para listar tabs disponibles
- Aumentar timeout para operaciones lentas (e.g., page loads)

### 3. Element Not Visible / Timeout on Click
**Error completo:**
```
elementHandle.click: Timeout 30000ms exceeded.
Call log:
  - attempting click action
  - waiting for element to be visible, enabled and stable
    - element is not visible
  - retrying click action...
```

**Causas:**
- Elemento está fuera del viewport
- Elemento tiene `display: none` o `visibility: hidden`
- Elemento está detrás de otro (z-index issue)
- Página aún cargando

**Fixes:**
1. **Esperar a que elemento sea visible:**
```javascript
// Tomar snapshot primero para verificar estado
browser.action("snapshot", { targetId: "...", refs: "aria" })
// Revisar si elemento aparece en el snapshot
```

2. **Scroll al elemento antes de click:**
```javascript
// Usar hover para forzar scroll
browser.action("act", {
  request: { kind: "hover", ref: "button-id" }
})
// Luego click
browser.action("act", {
  request: { kind: "click", ref: "button-id" }
})
```

3. **Verificar selector con snapshot:**
```javascript
// refs="aria" da IDs estables tipo "button-submit-123"
browser.action("snapshot", { 
  targetId: "...", 
  refs: "aria",
  snapshotFormat: "aria"
})
```

### 4. Playwright Module Not Found
**Error:**
```
Cannot find module 'playwright'
Require stack: /tmp/navkonzept-kmz.js
```

**Causa:** Script externo intenta `require('playwright')` pero no está en NODE_PATH.

**Solución:**
- Usar `browser` tool en vez de scripts custom con Playwright
- Si NECESITAS Playwright directo: instalar en workspace
  ```bash
  cd /home/neo/.openclaw/workspace
  npm install playwright
  ```
- Referenciar con ruta absoluta:
  ```javascript
  const playwright = require('/home/neo/.openclaw/openclaw-source/node_modules/playwright');
  ```

## Best Practices

### 1. Profile Selection
```javascript
// ✅ User Chrome con extensions, cookies, etc
browser.action("...", { profile: "chrome" })

// ✅ Isolated/headless para automation
browser.action("...", { profile: "openclaw" })
```

### 2. Stable Selectors
```javascript
// ❌ Evitar refs="role" (cambian con estructura DOM)
browser.action("snapshot", { refs: "role" })

// ✅ Usar refs="aria" (stable IDs tipo aria-label)
browser.action("snapshot", { refs: "aria" })
```

### 3. Error Handling
```javascript
// Siempre verificar status del tab primero
const tabs = await browser.action("tabs");
if (!tabs.tabs || tabs.tabs.length === 0) {
  // No hay tabs disponibles → pedir al user que attach uno
}
```

### 4. Keeping Context
```javascript
// Pasar targetId entre calls para mantener mismo tab
const snapshot = await browser.action("snapshot", { 
  targetId: "existing-tab-id",
  refs: "aria" 
});

// Usar targetId del snapshot en actions subsecuentes
await browser.action("act", {
  targetId: snapshot.targetId,  // Mismo tab
  request: { kind: "click", ref: "e12" }
});
```

## Ejemplos Reales

### Caso 1: NavKonzept KMZ extraction (2026-02-23)
**Problema:** Script externo intentaba `require('playwright')`
**Error:** Module not found
**Fix:** Usar `browser` tool nativo de OpenClaw en vez de script custom

### Caso 2: Chrome relay tab disconnected (recurrente)
**Síntoma:** Error "no tab connected" aunque Chrome está abierto
**Diagnóstico:** User no había clickeado el extension icon para attach tab
**Solución:** Instrucciones claras: "Click el OpenClaw icon en el tab → badge ON"

### Caso 3: Element not visible timeout
**Problema:** Click en button fallaba con timeout
**Diagnóstico:** `snapshot` mostró que elemento estaba fuera del viewport
**Fix:** Primero `hover` (scroll), luego `click`

## Referencias
- OpenClaw docs: `browser` tool reference
- `conversations/2026-02-23_59aaffa2.md` → Playwright module not found
- `conversations/2026-02-23_214564a0.md` → Chrome relay tab issue (13 instincts)
- `conversations/2026-02-23_82cf0c34.md` → AbortError debugging

---
**Fuente:** Evolucionado de 15+ instincts de error-handling (browser-specific)
**Última actualización:** 2026-02-27 03:57 UTC

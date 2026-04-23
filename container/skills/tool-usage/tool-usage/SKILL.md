# Skill: Tool Usage

## Trigger
Cuando uses herramientas del sistema: git, browser, BOS, OpenClaw hooks, knowledge base, scripts.

## Acción
1. **SIEMPRE consultar knowledge/INDEX.md antes** de investigar un tema
2. Si ya tengo documentación → usarla, no reinvestigar desde cero
3. Verificar versión instalada con `--version`, no asumir por código fuente

## Por Herramienta

### knowledge/INDEX.md
- Consultar OBLIGATORIAMENTE antes de cualquier tarea con conocimiento
- Si no está → `grep -ri TEMA knowledge/ scripts/`
- Solo si no encuentro NADA → investigar desde cero

### Git
- Output masivo (filter-branch sobre 1259 commits) → SIEMPRE redirigir a archivo
- `git filter-branch ... > /tmp/output.txt 2>&1` antes de ejecutar
- Esto evitó el 57% de tokens consumidos en 30 min el 2026-02-17

### Browser tool
- Si no disponible → documentar bloqueo, hacer análisis alternativo (web_search + web_fetch)
- No bloquear tarea por herramienta faltante

### BOS (Balance-of-Satoshis)
- v20.0.2 instalado y funcional
- Rebalancing requiere MÍNIMO 2 canales — con 1 canal es imposible
- No evaluar BOS prematuramente si no hay canales

### OpenClaw Hooks
- before_agent_start, on_send, on_save interceptan todo el ciclo
- Oportunidad: inyectar knowledge relevante antes de respuesta según tema detectado

### Workspace .md files
- OpenClaw inyecta TODOS en system prompt automáticamente (~70-80KB fijos)
- Reducir archivos .md en workspace = reducir coste por request
- Sistema mnemotécnico (INDEX.md) reduce carga manual, no el system prompt

### context-guardian plugin
- Inyecta memory briefing (~4KB) al inicio de cada agentTurn
- Elimina amnesia post-/new sin inflar system prompt
- Briefing incluye INDEX.md + extracto memoria del día

### Caddy
- `header_down Cache-Control no-cache` → sobreescribir headers en respuestas
- Assets JS/CSS: `immutable, max-age=31536000`
- HTML: `no-cache, no-store`

### NextJS/FastAPI URLs
- URLs hardcodeadas a localhost:8000 en build → browser cliente intenta conectar a SU localhost
- Fix: runtime URL detection desde window.location
- FastAPI trailing slash: usar redirect_slashes=False + alias explícitos

### Versión de Software
- **openclaw --version ≠ source code/package.json**
- Versión instalada puede diferir del repo
- NUNCA inferir de código/git. SIEMPRE ejecutar `openclaw --version`

### Express.js Middleware Order
- `express.static()` ANTES de auth middleware = archivos protegidos expuestos
- SIEMPRE registrar auth middleware ANTES de static()
- Order matters en Express

### L402 (Lightning Agent Tools)
- Packages npm disponibles: lightning-toll, lightning-agent, ai-wot
- Monetizar DVMs con L402 paywall (kind 5910)
- Lightning Labs release Feb 11, Jeletor ya lo usa

## Ejemplos
- Rothbard: 55KB documentados, 9 fases de colapso monetario, aplicable a Bitcoin
- O(n²) complexity en transformers documentado → knowledge base
- Neotracktor URL fix: window.location + Caddy cache headers
- openclaw version fail: reporté código upstream, Daniel corrigió — era v2.1.9 no latest
- Express auth bypass: static() registrado antes de auth = bug de seguridad

## Fuente
Evolucionado de 23 instincts (2026-01-31 → 2026-02-20)

### Nostr NIP-57 Zaps
1. Fetch LNURL desde profile metadata
2. Create zap request (NIP-57 format)
3. Get invoice from LNURL endpoint
4. Pay via `lncli payinvoice`

### Trading Limit Orders
- Limit = precio MÁXIMO para compra, NO trigger para venta
- BUY limit ejecuta cuando precio <= limit
- Lógica invertida de comprensión común

### Telegram Webhooks
- ❌ NO usar localhost — requiere HTTPS público
- ✅ Usar polling O dominio público con SSL
- ❌ NO incluir `edited_message` en `allowed_updates` → causa doble trigger

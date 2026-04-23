# Skill: Error Prevention Checklist

## Trigger
Antes de implementar código que interactúa con:
- APIs externas
- Bases de datos
- Servicios del sistema
- Webhooks
- OpenClaw config

## Acción

### Pre-Development Checklist

#### APIs Externas
- [ ] Implementar mocks para tests (no esperar a que falle)
- [ ] Validar input ANTES de llamar API (ej: tweet length <280 chars)
- [ ] Implementar retry logic con backoff exponencial
- [ ] Checkpoint/resume para operaciones batch (threads, posts)

#### Bases de Datos
- [ ] Verificar schema ANTES de queries: `\d table_name` (PostgreSQL)
- [ ] Listar roles/users existentes: `\du` (PostgreSQL)
- [ ] Usar atomic transactions para operaciones financieras
- [ ] Añadir `*.db-shm`, `*.db-wal` a .gitignore (SQLite)

#### Servicios del Sistema
- [ ] Verificar si ya está corriendo: `ps aux | grep <service>`
- [ ] Usar systemd para persistencia (no nohup)
- [ ] Verificar módulos existen ANTES de require/import
- [ ] Try-catch para operaciones DB críticas

#### Webhooks
- [ ] Verificar que endpoint es HTTPS público (no localhost)
- [ ] Usar ngrok/Caddy/proxy inverso cuando necesario
- [ ] Documentar en `procedures/webhooks.md`

#### OpenClaw Config
- [ ] Verificar schema ANTES de modificar: `gateway config.schema > /tmp/schema.json`
- [ ] Grep la key exacta en schema: `grep "key_name" /tmp/schema.json`
- [ ] NUNCA modificar config por intuición
- [ ] Validar con `openclaw security audit` después de cambios

### Context Hygiene (antes de CADA tool call)
- [ ] ¿Output >5KB? → Redirigir a archivo (`> /tmp/output.log 2>&1`)
- [ ] ¿Ya tengo esta info en contexto? → No duplicar
- [ ] ¿Puedo usar grep/jq/head? → Extraer solo lo necesario

### Lightning/Bitcoin
- [ ] Verificar watchtower activo ANTES de abrir canales
- [ ] Circuit Breaker instalado: `systemctl status lnd-circuit-breaker`
- [ ] Verificar TLS_CERT_PATH y MACAROON_PATH en env vars

## Ejemplos

### CoinGecko API mock (2026-02-15)
- **Problema:** Tests fallaban 4/6 por llamadas reales a API
- **Fix:** Mock price fetcher desde el inicio
- **Resultado:** 6/6 tests passing, no dependencia externa

### Telegram webhook localhost (2026-02-16)
- **Problema:** Error "HTTPS URL must be provided"
- **Causa:** n8n en localhost no es accesible públicamente
- **Fix:** Usar Caddy como proxy inverso

### OpenClaw config crash (2026-02-18)
- **Problema:** Key inválida `models.providers.anthropic.models[1].alias`
- **Causa:** No verificar schema antes de modificar
- **Fix:** Siempre `gateway config.schema` y grep la key

### Git filter-branch context overflow (2026-02-17)
- **Problema:** Output masivo (1,259 commits) se quedó en contexto
- **Causa:** No redirigir output
- **Fix:** `git filter-branch ... > /tmp/output.log 2>&1 && echo DONE`

## Fuente
Evolucionado de 23 instincts en categoría `error-handling` (2026-02-15 a 2026-02-19)
- Confidence promedio: 0.90
- Patrones de errores reales corregidos y documentados

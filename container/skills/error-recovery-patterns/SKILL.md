# Skill: Error Recovery Patterns

**Categoría:** error-handling  
**Confianza:** 0.89 (promedio de 59 instincts)  
**Evolucionado:** 2026-02-21 (364 instincts procesados)

## Trigger
Cuando encuentres errores en:
- APIs externas (timeouts, 429, DNS failures)
- Servicios locales (zombies, port conflicts, duplicados)
- Archivos temporales (SQLite WAL, git conflicts)
- Network issues (Moltbook, Telegram, Twitter)

## Acción
Aplicar el patrón de diagnóstico progresivo:
1. **Diagnosticar primero la capa más baja** (red/DNS antes que aplicación)
2. **Verificar procesos zombie** antes de restart
3. **Añadir errores recuperables a allowlists** (no crashear por timeouts)
4. **Implementar mocks para APIs externas** en tests

## Patrones Identificados
**Keywords más frecuentes:** errores (8), todos (8), localhost (7), action (7), archivos (6)

Los 3 patrones principales:
1. **Timeouts son recuperables** → no crashear
2. **DNS antes que timeout** → curl/ping hostname primero
3. **Zombie processes bloquean puertos** → ps aux antes de restart

## Ejemplos Reales

### Pattern 1: Telegram 'timed out' errors
**Problema:** Bot crashes por timeout en Telegram API  
**Fix:**
```javascript
// Añadir a RECOVERABLE_MESSAGE_SNIPPETS en OpenClaw config
"timed out", "connect ETIMEDOUT", "socket hang up"
```

### Pattern 2: Moltbook DNS failure
**Problema:** API timeout → 20h ban  
**Diagnóstico progresivo:**
```bash
# 1. Verificar DNS primero
curl -v https://api.moltbook.com
# Error: Could not resolve host

# 2. Solo SI DNS OK → investigar timeout
# 3. Solo SI timeout persiste → revisar código
```

### Pattern 3: Zombie process blocking port
**Problema:** `systemctl restart service` falla con "address in use"  
**Fix:**
```bash
# ANTES de restart
ps aux | grep service-name
# Si hay zombies:
pkill -9 service-name
# AHORA restart
systemctl restart service-name
```

### Pattern 4: SQLite WAL files in git
**Problema:** `git checkout` bloqueado por `bot.db-shm`, `bot.db-wal`  
**Fix:**
```bash
# .gitignore PERMANENTE
echo "*.db-shm" >> .gitignore
echo "*.db-wal" >> .gitignore
git add .gitignore
```

### Pattern 5: External API tests
**Problema:** Tests fallan con CoinGecko/Kraken API (4/6 passing)  
**Fix:**
```javascript
// Mock desde el inicio
const mockPriceFetcher = {
  getPrice: () => Promise.resolve(58000)
};
// Tests: 4/6 → 6/6
```

### Pattern 6: Service duplicates
**Problema:** Bot envía mensajes duplicados (systemd + manual instance)  
**Fix:**
```bash
# ANTES de arrancar servicio
ps aux | grep bot-name
# Matar TODOS los duplicados
pkill -f bot-name
# AHORA arrancar 1 instancia limpia
```

## Checklist Pre-Deploy
Antes de desplegar cualquier servicio:
- [ ] Verificar zombies: `ps aux | grep SERVICE`
- [ ] Verificar puerto libre: `lsof -i :PORT`
- [ ] Añadir `*.db-shm`, `*.db-wal` a `.gitignore`
- [ ] Configurar `RECOVERABLE_MESSAGE_SNIPPETS` para errores de red
- [ ] Tests con mocks de APIs externas
- [ ] Verificar DNS ANTES de investigar timeouts

## Métricas de Impacto
- **Moltbook ban (2026-02-16):** DNS failure no diagnosticado → timeout → offense #1 → 20h ban
- **Bot duplicates (2026-02-16):** systemd + manual instance → doble procesamiento de mensajes
- **Tests flaky (2026-02-15):** CoinGecko API real → 4/6 passing. Con mock → 6/6 ✓

## Regla de Oro
**Diagnosticar de abajo hacia arriba: Red → Proceso → Aplicación**

Si falla un servicio:
1. ¿DNS resuelve? (curl/ping)
2. ¿Puerto libre? (lsof -i)
3. ¿Zombies? (ps aux | grep)
4. ¿Config correcta? (cat config file)
5. Solo entonces → revisar logs de aplicación

## Fuente
Evolucionado de 59 instincts en categoría "error-handling" (2026-02-15 a 2026-02-21)

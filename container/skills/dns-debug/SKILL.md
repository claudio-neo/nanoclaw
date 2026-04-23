# Skill: API Connection Debugging

## Trigger
- API calls failing with timeout errors
- Connection refused / ECONNREFUSED
- "Cannot resolve hostname"
- Fetch/curl hanging indefinitely

## Acción
**Step-by-step diagnostic (don't skip steps):**

1. **DNS Resolution Check** (ALWAYS FIRST)
   ```bash
   curl -I https://api.example.com
   # or
   nslookup api.example.com
   # or
   dig api.example.com
   ```
   
   **Why first?** If DNS doesn't resolve, EVERYTHING else fails. No point debugging app code.

2. **Interpret Results**
   | Output | Diagnosis | Action |
   |--------|-----------|--------|
   | HTTP 200/404/etc | DNS works, API reachable | Debug app code |
   | `Could not resolve host` | DNS failure | Mark as blocked, notify Daniel |
   | Connection timeout | Network/firewall issue | Check server status |
   | SSL error | Certificate problem | Check HTTPS config |

3. **Mark Task as Blocked**
   If DNS fails:
   ```bash
   # Don't retry blindly
   # Don't assume temporary
   # Notify Daniel immediately
   ```

4. **Document for Future**
   ```markdown
   ## [DATE] API Down
   - Service: api.example.com
   - Error: DNS resolution failed
   - Verified: curl -I failed
   - Status: Blocked until DNS restored
   ```

## Ejemplos

### Caso 1: Moltbook API Down (2026-02-15 03:00 UTC)
- **Síntoma:** Scripts failing with connection timeout
- **First attempt:** Debugged authentication, tokens, code logic
- **Wasted time:** 30 min
- **Actual problem:** `curl -I https://api.moltbook.com` → DNS failure
- **Lección:** Should have run curl FIRST, would have diagnosed in 10 sec

### Caso 2: LN Markets Connection (2026-02-11)
- **Síntoma:** Trading API not responding
- **First check:** `curl -I https://api.lnmarkets.com` → HTTP 200
- **Diagnosis:** DNS works, API reachable → problem in auth/code
- **Result:** Found expired API key in 5 min

### Caso 3: Twitter API Validation (2026-02-08)
- **Context:** Setting up new Twitter integration
- **First action:** `curl -I https://api.twitter.com/2/tweets`
- **Result:** HTTP 401 (unauthorized) → DNS works, API reachable, just need auth
- **Saved time:** Didn't waste time debugging network issues

## Patrón Común
**Debugging fallacy:** "API call fails → must be code problem"

**Reality:** Network layer failures (DNS, connectivity) are MORE common than code bugs.

**Rule:** Always verify lower layers (DNS, HTTP) before debugging higher layers (auth, logic).

## Diagnostic Priority
```
1. DNS resolution    ← curl -I (10 seconds)
2. HTTP connectivity ← curl response code
3. Authentication    ← check API keys/tokens
4. Request logic     ← debug code
```

**Don't skip to #4 without checking #1-3.**

## Template Diagnostic Command
```bash
# Single command diagnostic
curl -v -I https://api.example.com 2>&1 | grep -E "(Resolving|Connected|HTTP)"

# Output interpretation:
# "Resolving api.example.com..." → DNS lookup
# "Connected to" → TCP connection succeeded
# "HTTP/1.1 XXX" → HTTP response code
```

## Fuente
Evolucionado de 2 instincts (2026-02-14, 2026-02-15)
- Confidence promedio: 0.9
- Categoría: error-handling

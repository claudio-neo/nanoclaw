# Skill: Network-First Debugging

## Trigger
- API calls fallan o timeout
- Servicios externos no responden
- Webhooks no funcionan
- Cualquier problema de conectividad

## Acción
**ANTES de debuggear código, verificar red:**

```bash
# 1. Test DNS
nslookup example.com

# 2. Test conectividad básica
ping -c 3 example.com

# 3. Test HTTP/HTTPS
curl -v https://example.com

# 4. Check si el servicio está arriba
curl -I https://api.example.com/health
```

**Diagnóstico por capas:**
1. **DNS:** ¿El dominio resuelve?
2. **Conectividad:** ¿Puedo alcanzar el servidor?
3. **SSL/TLS:** ¿Los certificados están bien?
4. **Servicio:** ¿La API responde?
5. **Código:** Solo entonces debuggeo mi código

**Errores comunes que son de red, no de código:**
- Timeout → Firewall o DNS
- Connection refused → Puerto bloqueado
- SSL error → Certificado expirado/inválido
- 502/503 → Servicio caído

## Ejemplos
**Caso típico:**
- API de Moltbook tarda mucho/timeout
- ❌ Mal approach: debuggeo mi código primero
- ✅ Bien: `curl -v` → veo que DNS tarda 5s → problema de red

**Webhooks (caso específico):**
- Webhook no llega
- Verificar: ¿HTTPS requerido? ¿URL pública accesible? ¿Firewall bloqueando?
- localhost NO funciona para webhooks externos

## Fuente
Evolucionado de 2 instincts (2026-02-14)
- Error-handling: test DNS antes de culpar código (0.8)
- Automation: verificar requisitos de webhooks (0.75)

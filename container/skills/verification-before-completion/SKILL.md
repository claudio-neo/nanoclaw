# Skill: Verification Before Completion

*Adaptado de obra/superpowers — EXACTAMENTE mi regla "verificar y dar pruebas"*

## Trigger
Antes de CUALQUIER claim de "completado", "funcionando", "arreglado".

## The Iron Law
```
NO COMPLETION CLAIMS WITHOUT FRESH VERIFICATION EVIDENCE
```

## The Gate Function
```
ANTES de decir que algo está hecho:
1. IDENTIFICAR: ¿Qué comando prueba este claim?
2. EJECUTAR: Correr el comando AHORA (fresh, completo)
3. LEER: Output completo, exit code, contar failures
4. VERIFICAR: ¿El output confirma el claim?
   - NO → Decir estado real con evidencia
   - SÍ → Decir claim CON evidencia
5. SOLO ENTONCES: Hacer el claim
```

## Tabla de Verificación

| Claim | Requiere | NO suficiente |
|-------|----------|---------------|
| Tests pasan | Output: 0 failures | "deberían pasar" |
| Build funciona | Exit code 0 | "el código se ve bien" |
| Bug arreglado | Reproducir síntoma: pasa | "cambié el código" |
| Servicio up | curl/health check: 200 | "lo reinicié" |
| Bitcoin synced | bitcoin-cli AHORA | dato de hace 2h |
| Mensaje enviado | messageId devuelto | "lo envié" |

## Red Flags — STOP
- Usar "debería", "probablemente", "parece que"
- Expresar satisfacción ANTES de verificar ("¡Listo!", "¡Perfecto!")
- Confiar en reporte de subagente sin verificar
- "Solo esta vez" — NO hay excepciones
- Verificación parcial — parcial no prueba nada

## Racionalización → Realidad

| Excusa | Realidad |
|--------|----------|
| "Debería funcionar" | CORRE la verificación |
| "Estoy seguro" | Confianza ≠ evidencia |
| "Solo esta vez" | Sin excepciones |
| "El agente dijo que sí" | Verificar independientemente |
| "Ya lo revisé antes" | Verificación FRESH siempre |

## Origen
- SOUL.md regla "verificar y dar pruebas" (2026-02-01)
- Fallo nightshift: 81.4% vs 89.6% real — datos no verificados
- Adaptado de [obra/superpowers](https://github.com/obra/superpowers)

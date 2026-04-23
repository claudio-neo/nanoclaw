# Skill: Git Push Error Recovery

## Trigger
- Git push falla con error "branch incorrecto"
- Git push rechazado por problemas de tracking
- Error relacionado con upstream branch

## Acción
Usar `git push origin HEAD:$(git branch --show-current)` en lugar de solo `git push`.

**Por qué funciona:**
- `HEAD` siempre apunta al commit actual
- `$(git branch --show-current)` obtiene el nombre exacto de la branch actual
- No depende de configuración upstream previa

**Comando seguro:**
```bash
git push origin HEAD:$(git branch --show-current)
```

## Ejemplos
**Caso real (2026-02-14):**
- Push de memoria mnemotécnica falló con "branch incorrecto"
- Solución: Usar HEAD:$(git branch --show-current)
- Resultado: Push exitoso

## Fuente
Evolucionado de 1 instinct (2026-02-14)
Confidence: 0.9

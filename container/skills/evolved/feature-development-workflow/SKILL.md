# Skill: Feature Development Workflow

## Trigger
Cuando implemento una nueva feature (comando, funcionalidad, servicio) en cualquier proyecto.

## Acción
Seguir el workflow estándar completo:

1. **Implementación**
   - Código modular (separar lógica, DB, utils)
   - DB schema si aplica
   - i18n para textos user-facing
   - Atomic transactions para operaciones financieras

2. **Tests**
   - Implementar tests PRIMERO cuando sea posible (TDD)
   - Mock para APIs externas desde el inicio
   - Coverage completo (happy path + edge cases)
   - Objetivo: 100% tests passing

3. **Commit**
   - Commits pequeños y frecuentes
   - Mensajes descriptivos (qué + por qué)
   - Formato: `feat: add <feature> with <key_aspect>`

4. **Documentación**
   - Comentar en Kanban con:
     - ✅ Descripción de lo hecho
     - 🔍 Diagnóstico (si aplica)
     - 🛠️ Solución implementada
     - 📋 Evidencias (tests passing, output, screenshots)

## Ejemplos

### Lightning bot referral system (2026-02-16)
- **Implementación:** /invite command, deep links, rewards automáticos, DB schema
- **Tests:** 60/60 passing
- **i18n:** 70 traducciones en 10 idiomas
- **Resultado:** Feature completa en primera iteración

### Slots, parimutuel, multiplayer (2026-02-16)
- **Tests:** 90/90, 9/9, 17/17 respectivamente
- **Workflow:** módulo → DB → tests → commit → Kanban comment
- **Resultado:** Alto ritmo sostenible (10+ features/día)

### DVM NIP-90 (2026-02-16)
- **Arquitectura completa:** listener + procesadores + payment flow + announcements
- **Tests:** Implementados desde el inicio
- **Resultado:** Sistema completo en primera iteración

## Beneficios
- **Velocidad:** Ritmo alto sostenible (10+ features/día con este workflow)
- **Calidad:** Tests evitan regresiones
- **Trazabilidad:** Kanban + git history documentan todo
- **Colaboración:** Otros agentes pueden seguir el progreso

## Fuente
Evolucionado de 25 instincts en categoría `automation` (2026-02-15 a 2026-02-19)
- Confidence promedio: 0.89
- Patrón validado en: Lightning bot, DVM, NeoTracktor, trading engine

# Skill: Lightning Bot Development Workflow

## Trigger
Cuando implemento features para Lightning bot (@Lightningeasybot) o cualquier proyecto de desarrollo de producto.

## Acción

### Fase 1: Investigación
**ANTES de investigar algo "nuevo":**
1. Consultar `knowledge/INDEX.md` primero
2. `grep -r TEMA knowledge/ scripts/`
3. Solo si no encuentro NADA → investigar desde cero

### Fase 2: Implementación
Seguir este patrón (demostrado en sistema de referral):
1. **Comando** — Handler del comando Telegram
2. **Lógica** — Business logic + validaciones
3. **Tests** — Coverage completo (target: 100%)
4. **i18n** — Traducciones multiidioma
5. **DB Schema** — Migrations si aplica
6. **Atomic Transactions** — Garantizar consistencia

### Fase 3: Testing
- Implementar **mocks** para APIs externas desde el inicio
- Ejemplo: CoinGecko API → mock price fetcher (4/6 tests → 6/6)
- Tests deben correr offline sin dependencias externas

### Fase 4: Error Handling
- Verificar que módulos existen ANTES de `require/import`
- Usar `try-catch` para db operations
- SQLite WAL mode genera `.db-shm` y `.db-wal` → añadir a `.gitignore`

### Fase 5: Commit
- Mensaje descriptivo del cambio
- Comentar en Kanban con:
  - ✅ Feature implementado
  - 🔍 Diagnóstico (si hubo problemas)
  - 🛠️ Solución aplicada
  - 📋 Tests (N/N pasando)

## Ejemplos Reales

**Sistema de Referral (2026-02-15):**
- Feature completo: `/invite`, deep links, rewards automáticos
- 60/60 tests pasando
- 70 traducciones (10 idiomas)
- Atomic transactions para rewards
- Comentado en Kanban con evidencias

**Slots + Parimutuel + Multiplayer (2026-02-15):**
- 90/90 tests + 17/17 tests
- Workflow completo aplicado
- Alto engagement (2.2 key moments/conversación)

**CoinGecko Mock (2026-02-15):**
- Tests fallaban con API externa
- Implementé mock price fetcher
- 4/6 → 6/6 tests pasando

## Métricas de Éxito
- Tests: 100% coverage target
- i18n: 10 idiomas soportados
- Engagement: ~2.2 key moments/conversación
- Zero dependency en APIs externas para tests

## Fuente
Evolucionado de 6 instincts (2026-02-15):
- tool-usage: Consultar knowledge/INDEX.md primero (confidence: 0.90)
- decision-making: Patrón de implementación completa (confidence: 0.90)
- error-handling: Mocks para APIs externas (confidence: 0.95)
- automation: Workflow Kanban + tests (confidence: 0.90)
- automation: Verificar módulos antes de require (confidence: 0.85)
- error-handling: SQLite WAL files en .gitignore (confidence: 0.80)

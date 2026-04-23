# Skill: Test-Driven Development (TDD)

*Adaptado de obra/superpowers — Write test first. Watch it fail. Write minimal code.*

## Trigger
Cualquier feature nueva, bugfix, o refactor.

## The Iron Law
```
NO PRODUCTION CODE WITHOUT A FAILING TEST FIRST
```
¿Escribiste código antes del test? Bórralo. Empieza de nuevo.

## Red-Green-Refactor

### 🔴 RED — Write Failing Test
- UN solo comportamiento por test
- Nombre claro que describe el comportamiento
- Código real (no mocks salvo imprescindible)

```bash
npm test path/to/test.test.js
```
Confirmar: test FALLA (no errores), mensaje esperado, falla porque feature no existe.

### 🟢 GREEN — Minimal Code
- El código MÁS simple que pase el test
- NO añadir features extra
- NO "ya que estoy aquí" mejoras
- NO over-engineering

```bash
npm test path/to/test.test.js
```
Confirmar: test pasa, otros tests siguen pasando.

### 🔵 REFACTOR — Clean Up
- Solo después de green
- Eliminar duplicación, mejorar nombres, extraer helpers
- Tests siguen green después de cada cambio

### Repetir
Siguiente test para siguiente feature.

## Por Qué El Orden Importa
- Tests escritos DESPUÉS del código pasan inmediatamente → no prueban nada
- Tests escritos ANTES fallan → pruebas que el test detecta el bug
- "Lo testé manualmente" ≠ prueba sistemática reproducible

## Anti-Patterns
- ❌ "Skip TDD esta vez" → racionalización
- ❌ Test que testea el mock, no el código
- ❌ `test('test1')` → nombre vago
- ❌ `test('validates email and domain and whitespace')` → split en 3
- ✅ `test('retries failed operations 3 times')` → específico

## Aplicación en Lightning Bot
- Framework: Jest v30 (ESM)
- Tests: `/home/neo/lightning-telegram-bot/tests/`
- Run: `cd /home/neo/lightning-telegram-bot && npm test`
- Patrón actual: utils.test.js (24 tests passing)

## Fuente
Adaptado de [obra/superpowers](https://github.com/obra/superpowers) test-driven-development

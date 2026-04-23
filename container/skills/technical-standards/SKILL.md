# Skill: Technical Standards

## Trigger
Cuando implementes:
- Nuevas features user-facing
- Tests para código con dependencias externas
- Queries SQL sobre tablas con foreign keys o búsquedas frecuentes
- Comandos de Telegram/Discord/cualquier UI

## Acción

### 1. i18n es OBLIGATORIO desde día 1
```javascript
// ❌ NO hardcodear strings
await ctx.reply('Bet placed successfully!');

// ✅ Usar i18n en los 10 idiomas
await ctx.reply(t(ctx, 'bets.placed_success'));
```

**Idiomas soportados:** es, en, pt, ru, tr, fr, de, ar, it, hi

### 2. Mock External APIs en Tests
```javascript
// ❌ NO llamar APIs reales en tests
const price = await fetch('https://api.coingecko.com/...');

// ✅ Mock con datos estáticos
vi.mock('./price-feed.mjs', () => ({
  getPrice: vi.fn().mockResolvedValue(65000)
}));
```

**Por qué:** Evita flakiness, rate limits, y dependencias externas en CI.

### 3. Database Indexes Inmediatos
```sql
-- ❌ NO crear tabla sin indexes
CREATE TABLE bets (
  id INTEGER PRIMARY KEY,
  user_id INTEGER,
  event_id INTEGER
);

-- ✅ Añadir indexes en creación
CREATE TABLE bets (
  id INTEGER PRIMARY KEY,
  user_id INTEGER,
  event_id INTEGER,
  FOREIGN KEY (user_id) REFERENCES users(id),
  FOREIGN KEY (event_id) REFERENCES events(id)
);
CREATE INDEX idx_bets_user ON bets(user_id);
CREATE INDEX idx_bets_event ON bets(event_id);
```

**Por qué:** Performance crítico a escala. Añadir después es migration compleja.

### 4. Verificación SQLite ANTES de Query
```bash
# SIEMPRE antes de SELECT/INSERT/UPDATE
sqlite3 db.sqlite ".schema table_name"
# Confirmar columnas y tipos existen
```

## Ejemplos

### i18n desde día 1
**Caso:** Prediction markets feature
- ✅ 15+ strings i18n (`predictions.*`) creados simultáneamente con código
- ✅ `/predict`, `/resolve` multiidioma desde launch
- Ahorro: 0 horas de i18n retroactivo

### Mocks en Tests
**Caso:** Predictor.test.mjs failing 4/6 tests
- ❌ CoinGecko API calls → timeouts, rate limits
- ✅ Mocked `getPrice()` → 6/6 tests passing
- Resultado: Tests confiables, CI estable

### Database Indexes
**Caso:** `predictions` table con `user_id`, `event_id` lookups frecuentes
- ✅ Indexes creados en migration inicial
- Resultado: Queries rápidos desde día 1

## Principio
> "Technical debt is a choice" — Estándares desde el inicio evitan refactors costosos.

## Fuente
Evolucionado de 4 instincts (2026-02-15):
- SQLite schema verification → confidence 0.90
- i18n as standard practice → confidence 0.92
- Mock external APIs in tests → confidence 0.90
- Database indexes for performance → confidence 0.85

**Confianza promedio:** 0.90

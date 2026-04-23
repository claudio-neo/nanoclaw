# Skill: Feature Completion Workflow

## Trigger
Cuando implementes una feature nueva (comando, módulo, integración).

## Acción

### Template de 4 Capas

```
1. Core Logic (módulo .mjs)
   ↓
2. Database Schema + Migrations
   ↓
3. Full Test Coverage (vitest)
   ↓
4. UI Layer (Telegram/Discord handlers + i18n)
   ↓
5. Kanban Report con Evidencia
   ↓
6. Git Commit Descriptivo
```

### Checklist Completo

#### Layer 1: Core Logic
```javascript
// src/modules/feature.mjs
export class Feature {
  constructor(db) { this.db = db; }
  
  async doThing(params) {
    // Business logic aquí
    return result;
  }
}
```

#### Layer 2: Database
```sql
-- migrations/YYYYMMDD_feature.sql
CREATE TABLE feature_data (
  id INTEGER PRIMARY KEY,
  user_id INTEGER,
  created_at INTEGER DEFAULT (strftime('%s', 'now')),
  FOREIGN KEY (user_id) REFERENCES users(id)
);
CREATE INDEX idx_feature_user ON feature_data(user_id);
```

#### Layer 3: Tests
```javascript
// tests/feature.test.mjs
import { describe, it, expect, beforeEach } from 'vitest';

describe('Feature', () => {
  beforeEach(() => {
    // Setup test DB, mocks
  });
  
  it('should do thing correctly', async () => {
    const result = await feature.doThing(params);
    expect(result).toBeDefined();
  });
  
  // Mínimo: happy path + error cases
});
```

**Target:** 100% coverage en módulo core.

#### Layer 4: UI + i18n
```javascript
// bot/commands/feature.mjs
bot.command('feature', async (ctx) => {
  const result = await feature.doThing(params);
  await ctx.reply(t(ctx, 'feature.success'));
});

// i18n/en.json, es.json, pt.json, ru.json, ... (10 idiomas)
{
  "feature": {
    "success": "Feature completed!",
    "error": "Something went wrong"
  }
}
```

#### Layer 5: Kanban Report
```markdown
✅ Feature X implemented

🔍 Diagnosis:
- Needed Y functionality for Z use case

🛠️ Solution:
- Core module: src/modules/feature.mjs (250 lines)
- Schema: migrations/20260215_feature.sql
- Tests: 6/6 passing (100% coverage)
- UI: /feature command in 10 languages

📋 Proof:
- Tests: npm test feature.test.mjs → 6/6 ✓
- Commits: abc123d, def456e
- i18n keys: feature.* in all locales
```

#### Layer 6: Git Commit
```bash
git add src/modules/feature.mjs migrations/ tests/ bot/commands/ i18n/
git commit -m "feat: Implement feature X with full test coverage

- Core module with business logic
- Database schema with indexes
- 6 tests covering happy path + errors
- Telegram command in 10 languages
- 100% test coverage

Closes #123"
```

## Ejemplos

### ✅ CORRECTO: Prediction Markets
**4-layer implementation:**
1. ✅ Core: `predictor.mjs` (300 lines, business logic)
2. ✅ Schema: `predictions`, `bets`, `resolutions` tables + indexes
3. ✅ Tests: 6/6 passing, mocked external APIs
4. ✅ UI: `/predict`, `/resolve`, `/mybets` en 10 idiomas
5. ✅ Kanban: Commented con evidencia (test output, commit hashes)
6. ✅ Commit: "feat: Implement prediction markets with atomic betting"

**Resultado:** Feature production-ready en single iteration.

---

### ❌ INCORRECTO: Partial implementation
**Anti-pattern:**
1. ✅ Core logic written
2. ❌ No schema/migrations (hardcoded data)
3. ❌ No tests (manual testing only)
4. ❌ UI works but no i18n
5. ❌ No Kanban report
6. ❌ Commit: "wip"

**Resultado:** Feature "works" pero incomplete, no production-ready, tech debt acumulado.

## Principio Rector
> "Done means DONE" — Una feature no está completa hasta que tenga las 4 capas + evidencia documentada.

## Phase-Based Approach (Features Complejas)
Para features grandes (multiplayer, markets, integraciones complejas):

```
Phase 1: Core + Tests
  → Merge cuando core logic esté 100% testeado
  
Phase 2: Database + Migrations
  → Merge cuando schema esté stable
  
Phase 3: UI + i18n
  → Merge cuando UX esté pulida
  
Phase 4: Polish + Edge Cases
  → Final tweaks, error handling exhaustivo
```

**Por qué:** Previene scope creep. Cada phase es deployable incrementally.

## Anti-Pattern: Scope Creep
```
❌ "While implementing X, I'll also add Y and refactor Z"
✅ "Implement X completely (4 layers). Y y Z serán separate tasks"
```

## Fuente
Evolucionado de 2 instincts (2026-02-15):
- Complete feature workflow (implement → test → Kanban → commit) → confidence 0.88
- 4-layer feature completion template → confidence 0.95

**Confianza promedio:** 0.92

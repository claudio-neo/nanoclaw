# Skill: Financial Ledger Design

## Trigger
- Implementando sistema que maneja sats/dinero
- Gambling features (coinflips, slots, etc.)
- Trading bots con balance
- Referral/reward systems
- Cualquier flujo donde users deposit/withdraw/win/lose

## Acción
**Arquitectura obligatoria:**

1. **Single Source of Truth Ledger**
   ```sql
   CREATE TABLE ledger (
     id INTEGER PRIMARY KEY,
     user_id TEXT,
     type TEXT, -- 'deposit', 'withdrawal', 'bet', 'win', 'rake', 'referral'
     amount INTEGER, -- sats (always positive, sign in type)
     timestamp INTEGER,
     reference TEXT, -- link to bet_id/tx_hash/etc
     description TEXT
   );
   ```

2. **Atomic Transaction Pattern**
   ```javascript
   // START transaction
   // 1. Deduct stake FIRST (prevents double-spend)
   db.run('INSERT INTO ledger ...')
   // 2. Execute game logic
   // 3. Record outcome (win/loss)
   db.run('INSERT INTO ledger ...')
   // COMMIT transaction
   ```

3. **Balance Calculation**
   ```sql
   -- Never store balance as column (gets out of sync)
   -- Always calculate from ledger
   SELECT SUM(
     CASE 
       WHEN type IN ('deposit', 'win', 'referral') THEN amount
       WHEN type IN ('withdrawal', 'bet', 'rake') THEN -amount
     END
   ) as balance
   FROM ledger
   WHERE user_id = ?
   ```

4. **House Edge Rounding**
   - 3% on 10 sats = 0.3 sats = rounds to 0
   - **Minimum bet = 34 sats** (1 sat rake mínimo)
   - O usar pool-based system con aggregate edges

5. **Auditing**
   - Ledger enables full audit trail
   - Revenue API pulls from ledger (single source)
   - Never calculate financial metrics from multiple tables

## Ejemplos

### Caso 1: Claudio Ledger (2026-02-15)
- **Contexto:** Gambling bot con multiple games
- **Implementación:** `claudio_ledger` table with type-based accounting
- **Beneficio:** All sat movements tracked, auditable, prevents loss

### Caso 2: Coinflip Double-Spend (2026-02-14)
- **Problema:** User could spam coinflip before first deduction processed
- **Solución:** SQLite transaction wraps balance check + deduction atomically

### Caso 3: House Edge Lost (2026-02-15)
- **Problema:** 3% rake on small bets rounded to 0
- **Solución:** Increased minimum bet to 34 sats (1 sat guaranteed rake)

### Caso 4: Revenue API Inconsistencies (2026-02-15)
- **Problema:** Revenue calculated from bets table didn't match actual
- **Solución:** Pull revenue from `ledger WHERE type='rake'` (single source)

## Patrón Común
Financial systems fail cuando:
1. Balance stored as mutable column (gets out of sync)
2. No atomic transactions (race conditions)
3. Multiple sources of truth (inconsistencies)
4. Rounding ignored for small values (house edge lost)

**Ledger-first design prevents ALL of these.**

## Fuente
Evolucionado de 5 instincts (2026-02-14, 2026-02-15)
- Confidence promedio: 0.82
- Categoría: decision-making, security

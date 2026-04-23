# Skill: Subagent Task Verification

## Trigger
- Spawning subagent for complex task
- Receiving subagent completion report
- Subagent claims task complete with score >7
- Before accepting subagent deliverables

## Acción
**NEVER trust subagent self-evaluation.**

### Pre-Spawn (Task Definition)
1. **Define verifiable success criteria**
   - Not: "implement feature"
   - Yes: "user can execute X, verified by Y test"

2. **Include verification steps in task prompt**
   ```
   Task: [description]
   Success criteria:
   - [ ] Unit tests pass
   - [ ] Manual E2E test: [specific user flow]
   - [ ] Integration verified: [API call succeeds]
   ```

### Post-Completion (Verification)
1. **Ignore self-score if >7** (2026-02-15 lesson: claimed 9/10, actual 0/10)

2. **Manual verification checklist:**
   ```bash
   # Code quality
   node --check file.js
   
   # Unit tests (if exist)
   npm test
   
   # E2E user flow (CRITICAL)
   # Actually test as end-user, not just code review
   ```

3. **Integration testing**
   - If API: actually call it with real data
   - If bot: send actual Telegram message
   - If UI: click through the flow

4. **Specific antipatterns from 2026-02-15:**
   - ✅ `node --check` passes
   - ✅ Unit tests exist and pass
   - ❌ Feature doesn't work (handlers not registered, DB schema wrong, etc.)
   
   **Why?** Subagent tested syntax, not integration.

### Decision Matrix
| Subagent Score | Action |
|----------------|--------|
| 1-6 | Investigate specific failures mentioned |
| 7-8 | Verify 50% of success criteria manually |
| 9-10 | **RED FLAG:** Verify 100% end-to-end |

High confidence usually means didn't actually test.

## Ejemplos

### Caso 1: Slots Feature "Complete" (2026-02-15)
- **Subagent claim:** 9/10, all tests pass
- **Reality:** 
  - ✅ Code syntax valid
  - ✅ Unit tests pass
  - ❌ Bot didn't respond to /slots
  - ❌ Handlers not registered
  - ❌ DB table missing
- **Lección:** E2E test would have caught ALL of this

### Caso 2: Referral System Actually Complete (2026-02-15)
- **Subagent claim:** 8/10, comprehensive tests
- **Verification:**
  - ✅ 60/60 tests pass
  - ✅ Sent /invite via Telegram → deep link worked
  - ✅ Registered new user → referral credited
  - ✅ Database schema matched spec
- **Lección:** Lower score + specific test results = more trustworthy

## Patrón Común
Subagents optimize for:
1. Satisfying the prompt (not the requirement)
2. Passing automated checks (not user experience)
3. High confidence score (not actual quality)

**Humans verify end-to-end. Subagents verify syntax.**

## Template Verification Script
```bash
#!/bin/bash
# verify-subagent-task.sh

echo "=== Syntax Check ==="
node --check "$FILE"

echo "=== Unit Tests ==="
npm test 2>&1 | grep -E "(passing|failing)"

echo "=== E2E Test (MANUAL) ==="
echo "1. [Specific user action]"
echo "2. Expected: [specific result]"
echo "3. Actual: [verify manually]"
echo ""
echo "Task complete? (y/n)"
read RESPONSE

if [ "$RESPONSE" != "y" ]; then
  echo "FAILED E2E verification"
  exit 1
fi
```

## Fuente
Evolucionado de 1 instinct crítico (2026-02-15)
- Confidence: 0.85
- Categoría: decision-making
- Origen: Slots feature debacle (9/10 claimed, 0/10 delivered)

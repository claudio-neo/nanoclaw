# Skill: Feature Development Workflow

**Categoría:** automation  
**Confianza:** 0.78 (promedio de 151 instincts)  
**Evolucionado:** 2026-02-21 (364 instincts procesados)

## Trigger
Cuando implementes features nuevas o módulos completos:
- Lightning bot commands
- Trading strategies
- DVM processors
- API integrations
- Cualquier código productivo

## Acción
Seguir el workflow de 6 pasos en orden:

1. **Código** → Implementación funcional
2. **Tests** → Coverage completo ANTES de commit
3. **Commit** → Mensaje descriptivo con contexto
4. **i18n** → Traducciones si aplica (multi-idioma)
5. **DB Schema** → Migraciones si hay persistencia
6. **Kanban** → Comentar con evidencias/pruebas

## Patrón Identificado
**Keywords más frecuentes:** openclaw (51), sistema (28), twitter (24), tokens (23), script (19)

El patrón principal es: **Alto ritmo sostenible mediante tests sólidos + commits frecuentes + tareas granulares**.

## Ejemplos Reales

### Feature Completa: Referral System (2026-02-15)
**Scope:** Sistema de invitaciones con rewards automáticos

```
✅ Comando: /invite con deep links
✅ DB schema: referrals table con atomic transactions
✅ Tests: 60/60 passing
✅ i18n: 70 traducciones (10 idiomas)
✅ Commit: "feat(referral): sistema completo con rewards automáticos"
✅ Kanban: Comentario con evidencias (test output + DB schema)
```

**Resultado:** Feature lista para producción en primera iteración.

### Feature Completa: Parimutuel Predictions (2026-02-15)
```
✅ Lógica: Pool-based betting
✅ Tests: 17/17 passing
✅ DB: predictions table con balance checks
✅ Commit: "feat(gambling): parimutuel predictions con tests"
✅ Kanban: Task marcada como 'review' con pruebas
```

### Feature Completa: NIP-90 DVM (2026-02-16)
```
✅ Listener: 3 procesadores (translation/summarization/embedding)
✅ Payment flow: via LND
✅ Announcements: NIP-89
✅ Tests: Integration tests con mock Nostr relay
✅ Deploy: systemd service con ProtectHome deshabilitado
```

## Anti-Patrón: Features Incompletas
❌ **NO hacer:**
- Código sin tests → "ya testearé después"
- Commit antes de verificar tests passing
- i18n como afterthought → hardcoded strings
- DB changes sin migraciones
- Marcar tarea como 'done' sin evidencias

## Workflow en Práctica

### Paso 1: Código
```javascript
// Implementación funcional primero
async function createReferral(userId, referrerId) {
  // Lógica completa, no placeholder
}
```

### Paso 2: Tests ANTES de commit
```bash
npm test
# Output: 60/60 tests passing ✓
```

### Paso 3: Commit descriptivo
```bash
git add .
git commit -m "feat(referral): sistema completo con rewards automáticos

- /invite command con deep links
- referrals table con atomic transactions
- 70 traducciones (10 idiomas)
- Tests: 60/60 passing
"
```

### Paso 4: i18n (si aplica)
```javascript
// NO hardcodear strings
❌ ctx.reply("Invite your friends!")
✅ ctx.reply(t('referral.invite_message', { lng }))
```

### Paso 5: DB Schema
```sql
-- Siempre con migraciones versionadas
CREATE TABLE IF NOT EXISTS referrals (
  id INTEGER PRIMARY KEY,
  user_id INTEGER NOT NULL,
  referrer_id INTEGER,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

### Paso 6: Kanban Evidence
```markdown
## ✅ Referral System Completado

🔍 **Scope:** Sistema de invitaciones con rewards automáticos

🛠️ **Implementado:**
- /invite command con deep links tg://resolve?domain=bot&start=REF_12345
- DB schema: referrals table con foreign keys
- Rewards automáticos en primer pago del referido
- Multi-idioma: 70 traducciones

📋 **Pruebas:**
- Tests: 60/60 passing
- Coverage: 95%
- Probado en producción: 3 referrals exitosos

**Commit:** feat(referral) a1b2c3d
```

## Métricas de Velocidad
Con este workflow, ritmo sostenible documentado:
- **10+ features/día** (2026-02-16)
- **224 key moments** de 105 conversaciones en 24h
- **Alto engagement** (~2.13 moments/conversación)

**Secreto:** Tests sólidos + commits frecuentes + tareas granulares.

## Checklist Pre-Commit
Antes de `git commit`:
- [ ] Tests passing (no skip, no .only)
- [ ] No console.log() olvidados
- [ ] Strings traducidas (no hardcoded)
- [ ] DB migrations aplicadas
- [ ] Documentación inline actualizada
- [ ] Kanban task comentada

## Cuándo Aplicar
- ✅ Features nuevas de Lightning bot
- ✅ Trading strategies
- ✅ DVM processors
- ✅ API integrations
- ✅ Cualquier módulo que vaya a producción
- ❌ Scripts one-off de exploración
- ❌ Notebooks de investigación

## Fuente
Evolucionado de 151 instincts en categoría "automation" (2026-02-15 a 2026-02-21)

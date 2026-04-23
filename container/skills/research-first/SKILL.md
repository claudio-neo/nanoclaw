# Skill: Research-First Approach

## Trigger
Antes de:
- Empezar una investigación o implementación nueva
- Diseñar arquitectura para feature compleja
- Implementar lógica financiera (wallets, bets, pagos)

## Acción

### 1. Consultar Knowledge Index OBLIGATORIAMENTE
```bash
# ANTES de Google/web_search/cualquier investigación
cat knowledge/INDEX.md | grep -i TEMA

# Si no encuentro nada
grep -ri TEMA knowledge/ scripts/
```

**⛔ PROHIBIDO investigar desde cero sin consultar primero**

**Por qué:** Ya puede existir documentación, código, o lecciones previas.

### 2. Estructurar Conocimiento Complejo
Cuando aprendas temas complejos (economía, historia, protocolos):

```markdown
knowledge/
├── tema/
│   ├── INDEX.md           # Navegación y resumen
│   ├── conceptos.md       # Fundamentos
│   ├── casos-estudio.md   # Ejemplos reales
│   └── fuentes.md         # Referencias primarias
```

**Beneficio:** Conocimiento navegable, reutilizable, citeable.

### 3. Atomic Transactions en Lógica Financiera
```javascript
// ❌ NO modificar balance sin transacción
user.balance -= amount;
db.update('users', user);
// Si falla después → balance inconsistente

// ✅ SÍ usar transacciones atómicas
db.transaction(() => {
  db.prepare('UPDATE users SET balance = balance - ? WHERE id = ?')
    .run(amount, userId);
  db.prepare('INSERT INTO bets (...) VALUES (...)').run(...);
});
// Todo-o-nada: previene race conditions
```

**Por qué:** Financial logic MUST be atomic. Deduct on start, credit on completion.

## Ejemplos

### Knowledge Index Consultation
**Caso:** "Investigar LN Markets"
- ❌ Empecé web_search desde cero
- ✅ Debí leer `knowledge/INDEX.md` primero
- **Ya tenía:** Cuenta testnet4, motor de trading, 6 archivos de estrategias
- **Resultado:** Trabajo duplicado evitable

**Lección:** El índice es la biblioteca. Si no lo consulto, es como no tener conocimiento.

---

### Structured Knowledge Files
**Caso:** Rothbard Monetary Collapse Study
- ✅ 55KB de conocimiento estructurado en archivos navegables
- ✅ INDEX.md + conceptos + cronología + fuentes
- **Resultado:** Referenciable en futuras conversaciones sobre inflación/moneda

---

### Atomic Transactions
**Caso:** Prediction markets betting logic
- ❌ Versión inicial: balance check → deduct → create bet (3 queries separadas)
- ⚠️ Riesgo: Usuario apuesta 2x simultáneamente con mismo balance
- ✅ Refactored: Single transaction con BEGIN/COMMIT
- **Resultado:** Race conditions imposibles, balance siempre consistente

## Principio
> "Research beats assumption" — Investigar antes de actuar previene trabajo duplicado y errores costosos.

## Fuente
Evolucionado de 3 instincts (2026-02-15):
- Knowledge index consultation → confidence 0.95
- Structured knowledge files → confidence 0.83
- Atomic transactions in financial logic → confidence 0.92

**Confianza promedio:** 0.90

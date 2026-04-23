# Evolved Skills — Auto-Generated from Instincts

**Sistema:** Instinct Evolution (cron cada 6h)  
**Fuente:** `memory/instincts.jsonl` (233 instincts acumulados)  
**Última evolución:** 2026-02-20 15:04 UTC

---

## 📚 Skills Disponibles

### 1. [error-handling.md](./error-handling.md)
**Instincts:** 46 | **Confidence:** 0.89  
**Patrones:**
- Pre-emptive validation (mocks desde inicio, verificaciones previas)
- Diagnostic hierarchy (DNS antes de timeout, webhooks HTTPS)
- Try-catch for critical operations

---

### 2. [security.md](./security.md)
**Instincts:** 40 | **Confidence:** 0.91  
**Patrones:**
- Bot security hardening (allowlist, dmScope, Claude 4.5+)
- LND Circuit Breaker (⚠️ CRÍTICO: verificar antes de abrir canales)
- Encrypted communications (NIP-44, forward secrecy, post-quantum)

---

### 3. [automation.md](./automation.md)
**Instincts:** 77 | **Confidence:** 0.80  
**Patrones:**
- Workflow estándar para features (código → tests → i18n → DB → commit → Kanban)
- Documentación estructurada (markdown + índice)
- Alto ritmo sostenible (tests + commits frecuentes + tareas claras)

---

### 4. [decision-making.md](./decision-making.md)
**Instincts:** 31 | **Confidence:** 0.86  
**Patrones:**
- Feature implementation template (6 componentes obligatorios)
- Learning → skills (convertir errores en procedimientos)
- Arquitectura completa desde inicio (no añadir componentes después)

---

### 5. [tool-usage.md](./tool-usage.md)
**Instincts:** 25 | **Confidence:** 0.91  
**Patrones:**
- Search before research (grep knowledge/ scripts/ antes de investigar)
- Structured documentation (markdown + índice)
- Test mocks from start (no esperar al fallo)
- Blockers documentation (marcar claramente qué bloquea)
- Version reporting (ejecutar comando, nunca inferir)

---

### 6. [communication.md](./communication.md)
**Instincts:** 14 | **Confidence:** 0.90  
**Patrones:**
- Desarrollo iterativo con tests
- Checkpoint/resume para operaciones largas
- Memoria manual vs project context (optimización de tokens)

---

## 🔄 Proceso de Evolución

```
Instincts acumulados (memory/instincts.jsonl)
           ↓
   Agrupación por categoría
           ↓
   Extracción de patrones comunes
           ↓
   Generación de skills (confidence ≥ 0.70)
           ↓
   Guardado en skills/evolved/
```

**Frecuencia:** Cada 6 horas (cron job)  
**Threshold:** Mínimo 3 instincts + confidence promedio ≥ 0.70

---

## 📊 Estadísticas

- **Total instincts procesados:** 233
- **Skills generados:** 6
- **Confidence promedio:** 0.88
- **Período:** 2026-02-15 → 2026-02-20

---

*Auto-generado por Instinct Evolution el 2026-02-20T15:04 UTC*

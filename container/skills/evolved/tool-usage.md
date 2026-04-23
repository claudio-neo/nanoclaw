# Skill: Tool Usage

**Evolucionado de:** 25 instincts (2026-02-15 → 2026-02-20)  
**Confidence promedio:** 0.91

## Patrón 1: Search Before Research

**Trigger:** Necesito investigar algo "nuevo"

**Acciones:**
1. **PRIMERO:** `grep -r TEMA knowledge/` + `grep -r TEMA scripts/`
2. **SEGUNDO:** Consultar `knowledge/INDEX.md`
3. **TERCERO:** Buscar en `memory/` y `procedures/`
4. **SOLO ENTONCES:** Investigar desde cero

**Regla:** No re-investigar lo que ya sé.

**Ejemplos:**
1. Grep antes de investigar (confidence: 0.90)

---

## Patrón 2: Structured Documentation

**Trigger:** Leer contenido denso (libros, papers, docs técnicas)

**Acciones:**
1. Convertir en markdown estructurado
2. Crear índice para navegación
3. Extraer patrones aplicables
4. Documentar preguntas pendientes

**Ejemplos:**
1. Lecturas densas → markdown estructurado (confidence: 0.95)
2. Learnings nuevos → documentar preguntas (confidence: 0.90)

---

## Patrón 3: Test Mocks from Start

**Trigger:** Implementar test que depende de API externa

**Acciones:**
- **NO esperar a que falle** → implementar mock desde el inicio
- Anticipar dependencias externas
- Tests deben ser deterministas (no depender de servicios externos)

**Ejemplos:**
1. API externa → mock inmediato (confidence: 0.90)

---

## Patrón 4: Blockers Documentation

**Trigger:** Tarea bloqueada por herramienta no disponible (ej: browser)

**Acciones:**
1. Documentar claramente qué está bloqueado
2. Ejecutar lo que SÍ puedo hacer (análisis estático, preparación)
3. Marcar bloqueador en Kanban
4. Reportar a Daniel con alternativas

**Ejemplos:**
1. Browser no disponible → análisis estático + bloqueador claro (confidence: 0.95)

---

## Patrón 5: Version Reporting

**Trigger:** Necesito reportar versión de herramienta instalada

**Acciones:**
- **SIEMPRE ejecutar** el comando de versión (ej: `openclaw --version`)
- **NUNCA inferir** de código fuente, package.json, o git log
- Versión instalada puede diferir del código que leo

**Ejemplos:**
1. Versión instalada ≠ código fuente (confidence: 0.88)

---

*Fuente: 25 instincts acumulados entre Feb 15-20, 2026*  
*Auto-evolucionado el 2026-02-20T15:04 UTC*

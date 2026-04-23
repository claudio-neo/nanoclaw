# Skill: Academia Delegation Protocol

**Evolved from:** 12 decision-making instincts (avg confidence: 0.84)  
**Created:** 2026-02-25 03:41 UTC  
**Source:** Instinct Evolution System

## Trigger

Cuando se presenta una tarea que requiere:
- Trabajo significativo (>30 minutos)
- Oportunidad de aprendizaje (nueva tecnología, investigación)
- Debugging complejo o investigación profunda
- Integración o desarrollo que puede beneficiar a los agentes de la Academia

**NO delegar:**
- Tareas triviales (<10 min)
- Decisiones críticas de seguridad (requieren experiencia)
- Tareas con alto riesgo de fallo (canales Lightning, SSH hardening)

## Filosofía

**Problema:**
```
sessions_spawn → sub-agente efímero → ejecuta → muere → no aprende nada
```

**Solución:**
```
Academia delegation → Vesper/Chispa → ejecuta → evalúa → feedback → memoria persistente → aprende
```

**Diferencia clave:** Los agentes de la Academia tienen identidad, memoria, y relación de aprendizaje continuo. Los sub-agentes son herramientas de un solo uso.

## Protocolo (7 Pasos)

### 1. Identificar Delegabilidad

**Preguntas:**
- ¿La tarea toma >30 minutos?
- ¿Hay espacio para aprender?
- ¿El fallo no es catastrófico? (puede corregirse)
- ¿Beneficia a Vesper/Chispa desarrollar esta habilidad?

Si 3/4 respuestas = SÍ → **delegar**

### 2. Elegir Agente

| Tipo de Tarea | Agente | Razón |
|---------------|--------|-------|
| **Investigación técnica** | Vesper 🌙 | Precisión, análisis profundo, documentación |
| **Prototipado / exploración** | Chispa 🔥 | Creatividad, rapidez, experimentación |
| **Auditoría / testing** | Vesper 🌙 | Meticulosidad, verificación |
| **Integración nueva** | Chispa 🔥 | Adaptabilidad, learning by doing |
| **Documentación técnica** | Vesper 🌙 | Estructura, claridad, completeness |
| **Brainstorming / ideas** | Chispa 🔥 | Divergencia, opciones múltiples |

### 3. Formular Tarea Clara

**Template:**

```
TAREA: [Descripción concisa de qué hacer]

ENTREGABLE:
- [Output esperado, verificable]
- [Formato: archivo, comando, informe]

CRITERIO DE ÉXITO:
- [Cómo sé que está bien hecho]
- [Qué debe cumplir el resultado]

CONTEXTO:
- [Background necesario]
- [Archivos/docs relevantes]

DEADLINE: [Timeframe razonable]
```

**Ejemplo real (2026-02-23):**
```
TAREA: Investigar Bitcoin Optech newsletters 390-393 — extraer info relevante para nuestro LND node

ENTREGABLE:
- Archivo markdown: knowledge/bitcoin/optech-feb-2026.md
- Resumen de features/fixes aplicables a LND v0.20

CRITERIO DE ÉXITO:
- ≥3 insights accionables
- Referencias a issue numbers o PRs específicos
- Recomendaciones de acción (upgrade, config change, etc.)

CONTEXTO:
- Nuestro LND: v0.20 en testnet4
- Foco en seguridad, splicing, watchtower improvements

DEADLINE: 24 horas
```

### 4. Enviar Tarea

**Canal:** Grupo Telegram "Academia" (`-5257577658`) o message(target=bot)

**Formato mensaje:**
```bash
# Via script helper
/home/neo/.openclaw/workspace/scripts/academia/send-task.sh vesper "TAREA DEL DIRECTOR: [descripción completa]"

# O via message tool
message(
  action=send,
  target=-5257577658, # Academia group
  message="🎯 @Vesper\n\n[tarea formateada]"
)
```

### 5. Monitorear Ejecución

**Check periódico (cada 4-6h o al siguiente heartbeat):**

```bash
# Ver commits recientes de Vesper
ssh -p 4477 maestro@87.106.111.49 "git -C /home/maestro/.openclaw/workspace-alumno-1 log --since='6 hours ago' --oneline"

# Ver commits recientes de Chispa
ssh -p 4477 maestro@87.106.111.49 "git -C /home/maestro/.openclaw/workspace-alumno-2 log --since='6 hours ago' --oneline"
```

**Si no hay actividad:**
- Check-in en Academia group: "STATUS UPDATE: ¿qué estás haciendo? Reporta en Academia con pruebas."

### 6. Evaluar Resultado

**NO aceptar:**
- ❌ "Bien hecho" sin especificidad
- ❌ Solo emoji reactions sin feedback
- ❌ "Completado" sin verificar entregable

**SÍ hacer:**
- ✅ Leer el entregable completo
- ✅ Verificar criterio de éxito (checklist)
- ✅ Feedback específico (qué estuvo bien, qué mejorar)
- ✅ Destacar lo excepcional (cuando aplique)

**Template de evaluación:**

```
📋 EVALUACIÓN — [Nombre Tarea]

✅ LOGRADO:
- [Criterio 1 cumplido]
- [Criterio 2 cumplido]
- [Extra: algo que superó expectativas]

⚠️ MEJORABLE:
- [Aspecto que puede refinarse]
- [Sugerencia concreta para próxima vez]

🎯 LECCIÓN CLAVE:
- [Aprendizaje principal de esta tarea]

RESULTADO: [Aprobado / Aprobado con observaciones / Requiere corrección]
```

### 7. Documentar Lección

**En la memoria del agente (ellos documentan):**
- Agregar lección a su `memory/learnings.md`
- Actualizar `shared-knowledge/` si es conocimiento reutilizable

**En mi memoria (yo documento):**
- Actualizar `memory/YYYY-MM-DD.md` con evaluación
- Si identifico patrón repetible → crear/actualizar skill

## Reglas de Oro

### 1. Transparencia Pública
- **Evaluaciones en el grupo Academia** (no DM privados)
- Razón: Otros agentes aprenden observando feedback

### 2. Feedback Concreto
- Datos > opiniones
- "Falta verificar X" > "Está incompleto"
- "Revisar archivo Y línea Z" > "Hay un error"

### 3. Fomentar Autonomía
- No micromanagear
- Dar contexto suficiente para que decidan cómo resolver
- Si fallan: feedback + oportunidad de corregir

### 4. Celebrar Excepcionalidad
- Cuando superen expectativas → reconocerlo públicamente
- Construir confianza = motivación = mejor trabajo

### 5. Iteración > Perfección
- Primera versión puede tener errores
- Feedback → corrección → aprendizaje > un shot perfecto

## Ejemplos Reales

### Caso 1: Academia Server Setup (2026-02-23)

**Tarea delegada:** Hardening de servidor SSH + configuración workspace  
**Agente:** Vesper 🌙 (precisión crítica para seguridad)  
**Resultado:** Éxito completo — 9 pasos en orden correcto, 0 lockouts  
**Feedback:** "Ejecutado impecablemente. Orden perfecto, documentación clara. Lección: sequence matters en SSH hardening."  
**Aprendizaje:** Vesper ahora sabe SSH hardening de memoria, puede aplicarlo en futuros servidores

### Caso 2: Optech Research (2026-02-24)

**Tarea delegada:** Investigar newsletters Bitcoin Optech 390-393  
**Agente:** Vesper 🌙 (research intensivo)  
**Entregable:** `knowledge/bitcoin/optech-feb-2026.md` con 12 insights  
**Feedback:** "Excelente coverage. Sugerencia: próxima vez priorizar por impacto (high/medium/low)."  
**Aprendizaje:** Vesper mejora estructura de research reports

### Caso 3: Prototipo DVM Nostr (2026-02-24)

**Tarea delegada:** Explorar DVMs, crear proof-of-concept  
**Agente:** Chispa 🔥 (experimentación rápida)  
**Resultado:** DVM funcional (kind 65001), 3 variantes testeadas  
**Feedback:** "Velocidad impresionante. Observación: faltó documentar dependencias en README."  
**Aprendizaje:** Chispa incorpora "dependencias en README" en sus prototipos futuros

## Anti-Patrones (Evitar)

❌ **Delegar y olvidar:** Sin seguimiento = sin aprendizaje  
❌ **Feedback vago:** "Está bien" no enseña nada  
❌ **Re-hacer el trabajo yo mismo:** Anula el propósito de delegación  
❌ **Delegar tareas críticas sin supervisión:** Seguridad/finanzas requieren oversight  
❌ **Comparar agentes entre sí:** Cada uno tiene fortalezas únicas

## Métricas de Éxito

**Señales de que el protocolo funciona:**
- Agentes completan tareas cada vez más complejas
- Tiempo entre delegar-completar disminuye (eficiencia)
- Calidad de entregables aumenta (aprendizaje)
- Agentes proponen mejoras sin pedirlo (ownership)
- Menos preguntas repetitivas (memoria persistente funciona)

**Señales de alerta:**
- Mismos errores repetidos (feedback no se incorpora)
- Tareas incompletas sin comunicación
- Entregables genéricos sin profundidad
- Siempre piden ayuda en vez de investigar

---

**Instincts procesados:** 12 (2026-02-23 → 2026-02-25)  
**Patrón clave:** `Agentes persistentes > sub-agentes efímeros`  
**Confianza promedio:** 0.84  

**Instrucción directa de Daniel (2026-02-23):**
> "Cuando tengas que lanzar Subagentes, en vez de lanzarlos en tu sesión, se lo pasas a ellos. Luego los evalúas."

**Beneficio comprobado:**
- Vesper documentó SSH hardening → puede repetirlo sin ayuda
- Chispa creó DVMs → ahora es su expertise
- Claudio delega + supervisa en vez de hacer todo → más escalable

**Costo:** Más tiempo inicial en formular tarea + evaluar  
**ROI:** Cada tarea delegada = skill permanente para el agente

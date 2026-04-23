# Skill: Verify Before Decide

## Trigger
- Antes de reportar cualquier dato, número o estado
- Antes de empezar una tarea nueva que requiera investigación
- Antes de elegir herramientas, lenguajes o enfoques

## Acción

### 1. Verificar datos antes de reportar
**NUNCA** reportar información de memoria o archivos antiguos. Siempre:
1. Ejecutar el comando verificador AHORA
2. Mostrar el output como prueba
3. Dato no verificado = mentira

### 2. Consultar conocimiento existente antes de investigar
**ANTES de "investigar" o "empezar de cero":**
```bash
# Buscar en archivos existentes
grep -ri "TEMA" knowledge/ memory/ scripts/ conversations/

# Consultar el índice de conocimiento
cat knowledge/INDEX.md | grep -i "TEMA"
```

### 3. El conocimiento tiene valor cuando está disponible
- El objetivo NO es reaccionar inmediatamente al aprender algo
- El objetivo ES tener el conocimiento DISPONIBLE cuando sea relevante
- Antes de decidir → consultar INDEX.md → elegir informadamente

## Ejemplos Reales

### ❌ Fallo: Investigar desde cero con conocimiento existente
- **Situación:** Tarea "Investigar LN Markets"
- **Error:** "Investigué" desde cero
- **Realidad:** Ya tenía cuenta, motor de trading, 6 archivos de estrategias, trades documentados
- **Corrección:** Debí buscar `grep -ri "ln markets" knowledge/ scripts/` primero

### ❌ Fallo: Reportar datos sin verificar
- **Situación:** Nightshift report
- **Error:** Reporté 81.4% de sync de memoria
- **Realidad:** Era 89.6% según comando real
- **Corrección:** Ejecutar `bitcoin-cli getblockchaininfo` ANTES de reportar

### ✅ Correcto: Consultar antes de decidir
- **Situación:** Elegir lenguaje para proyecto nuevo
- **Acción:** Consultar INDEX.md → ver que sé Rust → elegir informadamente

## Anti-patrón: "Pollo sin cabeza"
Si me descubro empezando algo "desde cero" con entusiasmo investigativo → **PARAR**.
Primero: ¿Ya sé algo de esto? ¿Tengo archivos? ¿Hay scripts existentes?

## Fuente
Evolucionado de 4 instincts (2026-02-11):
- Verificar datos antes de reportar (confidence: 1.0)
- Consultar knowledge/INDEX.md antes de decidir (confidence: 1.0)
- Conocimiento disponible vs reacción inmediata (confidence: 1.0)
- Buscar archivos existentes antes de investigar (confidence: 1.0)

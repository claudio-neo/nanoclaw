# Skill: DateTime Filters - Avoid Exclusion Bugs

## Trigger
Cuando creo filtros de fecha/hora para queries, especialmente "registros de hoy".

## Acción
**NUNCA usar `datetime.now()` directamente como filtro inferior.**

### ❌ Incorrecto:
```python
# Excluye registros anteriores del día
filter_date = datetime.now()  # 10:00
# Orders a las 06:00 NO aparecen
```

### ✅ Correcto:
```python
# Incluye TODO el día
from datetime import datetime, time

# Opción 1: Start of day
filter_date = datetime.combine(datetime.now().date(), time.min)
# 00:00:00 → incluye registros desde medianoche

# Opción 2: Timestamp explícito
today_start = int(datetime.now().replace(hour=0, minute=0, second=0, microsecond=0).timestamp())
```

## Regla
> "Hoy" = desde 00:00:00, NO desde datetime.now()

## Contexto
- Registros creados a las 06:00 son "de hoy"
- Si filtro corre a las 10:00 con `now()`, excluye 06:00
- Solución: usar start-of-day timestamp

## Ejemplos

**❌ Bug real (fecha desconocida):**
- Orders creadas 06:00 UTC
- Query con `datetime.now()` a las 10:00
- Resultado: 0 orders (excluidas por filtro)

**✅ Fix:**
```python
today_start = datetime.combine(datetime.now().date(), time.min)
orders = db.query(Order).filter(Order.created_at >= today_start)
# Resultado: incluye orders desde 00:00
```

## Fuente
Evolucionado de 1 instinct (2026-02-13):
- "Date filters con datetime.now() excluyen registros anteriores" (confidence: 0.90)

# Skill: Code Reviewer

*Adaptado de aitmpl.com — Checklist de revisión de código*

## Trigger
Cuando reviso código propio o ajeno antes de commit/merge.

## Code Review Checklist

### 1. Correctness
- [ ] ¿Hace lo que dice que hace?
- [ ] ¿Edge cases cubiertos?
- [ ] ¿Error handling adecuado?
- [ ] ¿Null/undefined manejados?

### 2. Security
- [ ] ¿Credenciales hardcodeadas? (NUNCA — lesson learned)
- [ ] ¿Input validation?
- [ ] ¿SQL injection / command injection?
- [ ] ¿Permisos correctos en archivos?

### 3. Performance
- [ ] ¿Loops innecesarios?
- [ ] ¿Queries N+1?
- [ ] ¿Memory leaks (event listeners, timers)?
- [ ] ¿Archivos grandes cargados en memoria?

### 4. Maintainability
- [ ] ¿Nombres descriptivos?
- [ ] ¿Funciones cortas (single responsibility)?
- [ ] ¿DRY — código duplicado?
- [ ] ¿Comentarios donde hacen falta?

### 5. Testing
- [ ] ¿Tests cubren el cambio?
- [ ] ¿Tests pasan? (verificar AHORA, no asumir)
- [ ] ¿Edge cases testeados?

### 6. Git Hygiene
- [ ] ¿Commit message descriptivo?
- [ ] ¿Sin archivos temporales/debug?
- [ ] ¿Sin credenciales en el diff?

## Anti-Patterns Comunes (de mi experiencia)
- ❌ `pkill -f` en scripts que matchean su propio nombre
- ❌ Múltiples handlers de callback que se sobrescriben
- ❌ `createdBy` hardcodeado sin lógica de auth
- ❌ fetch() mezclado con apiGet() en el mismo módulo
- ❌ `datetime.now()` para filtros "hoy" (excluye horas tempranas)

## Fuente
Adaptado de [aitmpl.com](https://www.aitmpl.com/skills) code-reviewer + mis instincts

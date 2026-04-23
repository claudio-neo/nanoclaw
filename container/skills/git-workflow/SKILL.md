# Skill: Git Workflow

*Prácticas de git extraídas de aitmpl.com hooks + mi experiencia*

## Trigger
Después de cualquier edición de archivo.

## Reglas

### 1. Stage Inmediato (de auto-git-add hook)
Después de editar/crear archivos → `git add` inmediatamente.
No dejar cambios sin stagear — se olvidan.

### 2. Commits Frecuentes
- Commit después de cada unidad lógica de trabajo
- NO acumular 10 cambios en un mega-commit
- Mensaje descriptivo: qué + por qué

### 3. Change Tracking
Mantener log de cambios significativos en memory/YYYY-MM-DD.md:
```
## HH:MM UTC - [descripción breve]
- Archivo: path/to/file
- Cambio: qué hice
- Razón: por qué
```

### 4. Tests After Changes (de run-tests hook)
Después de editar código con tests:
```bash
# Lightning bot
cd /home/neo/lightning-telegram-bot && npm test

# Cualquier proyecto con package.json
npm test 2>/dev/null || echo "No tests configured"
```
Si tests fallan → arreglar ANTES de commit.

### 5. No Commitear
- ❌ Credenciales (secrets.md ya no tracked)
- ❌ Archivos temporales (/tmp/*)
- ❌ Node_modules
- ❌ Logs de conversaciones con datos sensibles
- ❌ .env files

### 6. Push Regular
- Push después de cada sesión significativa de trabajo
- Push antes de nightshift/sleep
- Push en pre-compaction checkpoints

## Anti-Patterns
- ❌ "src refspec main does not match any" → verificar branch con `git branch`
- ❌ Commit all at once al final → commits distribuidos
- ❌ Message "update" → describir el cambio real

## Fuente
Hooks de [aitmpl.com](https://www.aitmpl.com/hooks) adaptados a prácticas manuales (OpenClaw no tiene PostToolUse hooks)
